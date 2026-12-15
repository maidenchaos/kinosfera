"use client";
import { useEffect, useRef, useState } from "react";
import { voiceKeys } from "./relay";
import { language } from "./locale";
export const castId = (v: string) =>
  /^https:\/\/screen\.invalid\/[a-f0-9]{24}$/.test(v);
export function Cast({ a, host, stream, video, stop }: any) {
  const ref = useRef<HTMLVideoElement>(null);
  const [frame, show] = useState("");
  const [status, set] = useState(host ? "" : "Connecting");
  const en = language() === "en";
  useEffect(() => {
    let closed = false,
      timer: any,
      errors = 0;
    const keys = voiceKeys();
    const started = Date.now(),
      canvas = document.createElement("canvas");
    let relay = false,
      lastFrame = 0;
    async function sendFrames(peers: any[]) {
      const v = ref.current;
      if (!v?.videoWidth || !v.videoHeight || v.readyState < 2 || closed)
        return;
      const ratio = Math.min(1, 576 / Math.max(v.videoWidth, v.videoHeight));
      canvas.width = Math.round(v.videoWidth * ratio);
      canvas.height = Math.round(v.videoHeight * ratio);
      canvas.getContext("2d")!.drawImage(v, 0, 0, canvas.width, canvas.height);
      let jpeg = canvas.toDataURL("image/jpeg", 0.52).split(",")[1];
      if (jpeg.length > 64500)
        jpeg = canvas.toDataURL("image/jpeg", 0.22).split(",")[1];
      if (jpeg.length > 64500) return;
      const raw = Uint8Array.from(atob(jpeg), (c) => c.charCodeAt(0)),
        key = await keys;
      const packets = await Promise.all(
        peers.map(async (p) => {
          try {
            return { id: p.peer, data: await key.seal(p.viewer_key, raw) };
          } catch {
            return null;
          }
        }),
      );
      if (!closed && packets.some(Boolean))
        await signal(id, undefined, {
          publicKey: key.pub,
          packets: packets.filter(Boolean),
        });
    }
    const links = new Map<string, RTCPeerConnection>();
    const id = crypto.randomUUID();
    const deadline = host
      ? undefined
      : setTimeout(() => {
          if (!closed && !lastFrame && !ref.current?.videoWidth) set("Offline");
        }, 20000);
    const track = stream?.getVideoTracks()[0];
    function close() {
      closed = true;
      clearTimeout(deadline);
      clearTimeout(timer);
      links.forEach((p) => p.close());
      links.clear();
      track?.stop();
    }
    if (host && !track) {
      set("Offline");
      return;
    }
    if (host) {
      ref.current!.srcObject = stream;
      track.onended = () => {
        if (!closed) stop();
      };
    }
    async function signal(peer: string, body?: string, extra: any = {}) {
      const res = await fetch("/api", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          action: "screen",
          room: a.room,
          pass: a.pass,
          presence: a.presence,
          owner: a.owner,
          uid: a.uid,
          name: a.name,
          video,
          target: peer,
          body,
          ...extra,
        }),
        signal: AbortSignal.timeout(6000),
      });
      if (!res.ok) {
        if (res.status === 403) {
          close();
          show("");
          set("Offline");
        }
        throw Error();
      }
      return (await res.json()) as any;
    }
    async function make(peer: string, offer?: string) {
      const pc = new RTCPeerConnection({
        iceServers: [{ urls: "stun:stun.l.google.com:19302" }],
      });
      links.set(peer, pc);
      pc.onconnectionstatechange = () => {
        if (
          !host &&
          !closed &&
          !lastFrame &&
          ["failed", "disconnected"].includes(pc.connectionState)
        )
          set("Offline");
      };
      if (offer) {
        await pc.setRemoteDescription({ type: "offer", sdp: offer });
        const sender = pc.addTrack(track, stream);
        const params = sender.getParameters();
        if (params.encodings?.length) {
          params.encodings[0].maxBitrate = links.size > 2 ? 850000 : 1800000;
          params.encodings[0].maxFramerate = 24;
          sender.setParameters(params).catch(() => {});
        }
      } else {
        pc.addTransceiver("video", { direction: "recvonly" });
        pc.ontrack = (e) => {
          if (ref.current) {
            try {
              (pc.getReceivers()[0] as any).playoutDelayHint = 0;
            } catch {}
            ref.current.srcObject = new MediaStream([e.track]);
            e.track.onmute = () => set("Offline");
            e.track.onunmute = () => set("");
          }
        };
      }
      await pc.setLocalDescription(
        offer ? await pc.createAnswer() : await pc.createOffer(),
      );
      if (pc.iceGatheringState !== "complete")
        await new Promise<void>((resolve) => {
          pc.onicegatheringstatechange = () => {
            if (pc.iceGatheringState === "complete") resolve();
          };
          setTimeout(resolve, 2400);
        });
      if (!closed) await signal(peer, pc.localDescription!.sdp);
    }
    async function tick() {
      try {
        if (host) {
          const { peers } = await signal(id);
          if (closed) return;
          for (const [key, pc] of links)
            if (!peers.some((p: any) => p.peer === key)) {
              pc.close();
              links.delete(key);
            }
          for (const p of peers)
            if (!links.has(p.peer) && !closed)
              make(p.peer, p.offer).catch(() => {
                links.get(p.peer)?.close();
                links.delete(p.peer);
              });
          const needs = peers.filter((p: any) => p.viewer_key);
          relay = needs.length > 0;
          if (relay) await sendFrames(needs);
        } else {
          if (!links.has(id)) await make(id);
          if (closed) return;
          const pc = links.get(id)!;
          const direct =
            pc.connectionState === "connected" &&
            !!ref.current?.videoWidth &&
            !pc.getReceivers()[0]?.track?.muted;
          relay = !direct && Date.now() - started > 3500;
          const key = await keys;
          const { answer, sender_key, frame } = await signal(id, undefined, {
            publicKey: relay ? key.pub : null,
          });
          if (closed) return;
          if (direct) {
            show("");
            set("");
            lastFrame = 0;
          } else if (relay && frame && sender_key) {
            const data = await key.open(sender_key, frame);
            if (!closed) {
              lastFrame = Date.now();
              show(
                "data:image/jpeg;base64," + btoa(String.fromCharCode(...data)),
              );
              set("");
            }
          } else if (lastFrame && Date.now() - lastFrame > 6000) {
            show("");
            set("Offline");
          }

          if (answer && !pc.remoteDescription)
            await pc.setRemoteDescription({ type: "answer", sdp: answer });
        }
        errors = 0;
      } catch {
        if (++errors >= 3 || closed) {
          show("");
          set("Offline");
          close();
        }
      }
      if (!closed)
        timer = setTimeout(
          tick,
          relay
            ? 95
            : host
              ? 850
              : links.get(id)?.remoteDescription
                ? 3500
                : 1100,
        );
    }
    tick();
    window.addEventListener("pagehide", close);
    return () => {
      close();
      window.removeEventListener("pagehide", close);
    };
  }, [video, host]);
  return (
    <div className="screen cast">
      <video autoPlay playsInline muted ref={ref} onPlaying={() => set("")} />
      {frame && (
        <img
          className="relayFrame"
          alt={en ? "Shared screen" : "Экран участника"}
          src={frame}
        />
      )}
      {status && (
        <span>
          {status === "Connecting"
            ? en
              ? "Connecting to screen…"
              : "Подключение к экрану…"
            : en
              ? "Screen unavailable"
              : "Экран недоступен"}
        </span>
      )}
      {host && (
        <button
          onClick={() => {
            stream?.getTracks().forEach((t: MediaStreamTrack) => t.stop());
            set("Offline");
            stop();
          }}
        >
          {en ? "Stop sharing" : "Остановить показ"}
        </button>
      )}
    </div>
  );
}
