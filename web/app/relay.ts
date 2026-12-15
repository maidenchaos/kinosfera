// The server forwards only encrypted audio. Key pairs live for one voice session.
const encode = (a: Uint8Array) => btoa(String.fromCharCode(...a));
const decode = (s: string) => Uint8Array.from(atob(s), (c) => c.charCodeAt(0));
const curve = { name: "ECDH", namedCurve: "P-256" };
export async function voiceKeys() {
  const keys = await crypto.subtle.generateKey(curve, false, ["deriveKey"]);
  const pub = encode(
    new Uint8Array(await crypto.subtle.exportKey("raw", keys.publicKey)),
  );
  const cache = new Map<string, Promise<CryptoKey>>();
  function key(remote: string) {
    if (!cache.has(remote))
      cache.set(
        remote,
        crypto.subtle
          .importKey("raw", decode(remote), curve, false, [])
          .then((publicKey) =>
            crypto.subtle.deriveKey(
              { name: "ECDH", public: publicKey },
              keys.privateKey,
              { name: "AES-GCM", length: 256 },
              false,
              ["encrypt", "decrypt"],
            ),
          ),
      );
    return cache.get(remote)!;
  }
  return {
    pub,
    async seal(remote: string, bytes: Uint8Array) {
      const iv = crypto.getRandomValues(new Uint8Array(12));
      const data = await crypto.subtle.encrypt(
        { name: "AES-GCM", iv },
        await key(remote),
        new Uint8Array(bytes),
      );
      return encode(iv) + encode(new Uint8Array(data));
    },
    async open(remote: string, data: string) {
      return new Uint8Array(
        await crypto.subtle.decrypt(
          { name: "AES-GCM", iv: decode(data.slice(0, 16)) },
          await key(remote),
          decode(data.slice(16)),
        ),
      );
    },
  };
}
export async function audioRelay(
  v: any,
  exchange: (data: any) => Promise<any>,
  warning: (msg: string) => void,
) {
  const ctx: AudioContext = v.ctx;
  await ctx.audioWorklet.addModule("/voice-capture.js?v=18");
  if (v.closed || !v.relay) return;
  const node = new AudioWorkletNode(ctx, "voice-capture");
  let source: MediaStreamAudioSourceNode,
    timer: any,
    cursor = 0,
    ended = false;
  const queue: Uint8Array[] = [],
    next = new Map<string, number>();
  const connect = () => {
    source?.disconnect();
    source = ctx.createMediaStreamSource(v.stream);
    source.connect(node);
  };
  node.port.onmessage = (e) => {
    if (v.muted) {
      queue.length = 0;
      return;
    }
    queue.push(e.data);
    while (queue.length > 1 && queue.length * queue[0].length > 2880)
      queue.shift();
  };
  connect();
  // Silent worklet output keeps capture scheduled without microphone monitoring.
  node.connect(ctx.destination);
  const scheduled = new Map<string, Set<AudioBufferSourceNode>>();
  function discard(id: string) {
    for (const source of scheduled.get(id) || []) {
      source.disconnect?.();
      source.stop?.();
    }
    scheduled.delete(id);
    next.delete(id);
  }
  v.bridge = {
    connect,
    discard,
    clear() {
      queue.length = 0;
    },
    close() {
      ended = true;
      for (const id of scheduled.keys()) discard(id);
      clearTimeout(timer);
      source.disconnect();
      node.disconnect();
      node.port.close();
    },
  };
  async function run() {
    if (ended || v.closed || !v.relay) return;
    const start = performance.now();
    try {
      const chunks = queue.splice(0);
      const bytes = new Uint8Array(chunks.reduce((n, c) => n + c.length, 0));
      let offset = 0;
      for (const c of chunks) {
        bytes.set(c, offset);
        offset += c.length;
      }
      const peers = v.others.filter((p: any) => p.publicKey).slice(0, 16);
      const packets =
        !v.muted && bytes.length
          ? await Promise.all(
              peers.map(async (p: any) => ({
                target: p.peer,
                data: await v.keys.seal(p.publicKey, bytes),
              })),
            )
          : [];
      if (ended) return;
      const result = await exchange({ packets, cursor });
      for (const packet of result.packets) {
        cursor = Math.max(cursor, packet.id);
        if (result.now - packet.sent > 340 || performance.now() - start > 1000)
          continue;
        const peer = peers.find((p: any) => p.peer === packet.sender);
        if (!peer || peer.muted || peer.forced || v.ignored?.has(peer.member))
          continue;
        try {
          const pcm: Uint8Array = await v.keys.open(
            peer.publicKey,
            packet.payload,
          );
          if (ended || v.closed || !v.relay) return;
          if (
            v.ignored?.has(peer.member) ||
            v.others.find((p: any) => p.peer === peer.peer)?.forced
          )
            continue;
          const buffer = ctx.createBuffer(1, pcm.length, 12000);
          const out = buffer.getChannelData(0);
          for (let i = 0; i < pcm.length; i++) {
            const y = (pcm[i] - 128) / 127;
            out[i] =
              (Math.sign(y) * Math.expm1(Math.abs(y) * Math.log(256))) / 255;
          }
          const play = ctx.createBufferSource();
          play.buffer = buffer;
          play.connect(v.bus || ctx.destination);
          if ((next.get(peer.peer) || 0) - ctx.currentTime > 0.24)
            discard(peer.peer);
          const when = Math.max(
            ctx.currentTime + 0.018,
            next.get(peer.peer) || 0,
          );
          if (!scheduled.has(peer.peer)) scheduled.set(peer.peer, new Set());
          const group = scheduled.get(peer.peer)!;
          group.add(play);
          play.onended = () => group.delete(play);
          play.start(when);
          next.set(peer.peer, when + buffer.duration);
        } catch {}
      }
      if (ctx.state === "suspended") warning("Нажмите, чтобы включить звук");
    } catch {
      if (!ended) warning("Восстанавливаем голосовую связь…");
    }
    if (!ended)
      timer = setTimeout(run, Math.max(8, 85 - (performance.now() - start)));
  }
  run();
}
