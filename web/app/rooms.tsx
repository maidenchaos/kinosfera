"use client";

import { tr } from "./locale";
import { invitation } from "./domain";
import { useLevel } from "./levels";
import { audible, updateListening } from "./listening";
import { Hold } from "./hold";
import { OwnerBadge } from "./ownerBadge";
import { useEffect, useRef, useState } from "react";
import {
  VolumeX,
  Mic,
  MicOff,
  PhoneOff,
  Globe,
  LockKeyhole,
  X,
  Mail,
} from "lucide-react";
import { voiceKeys, audioRelay } from "./relay";
import { account } from "./social";
async function call(a: any, action: string, extra: any = {}) {
  const r = await fetch("/api", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      room: a.room,
      pass: a.pass,
      presence: a.presence,
      uid: a.uid,
      owner: a.owner,
      name: a.name,
      action,
      ...extra,
    }),
    keepalive: action === "leaveVoice",
    signal: AbortSignal.timeout(9000),
  });
  const d: any = await r.json();
  if (!r.ok)
    throw Object.assign(Error(d.error || "Нет доступа к комнате"), {
      status: r.status,
    });
  return d;
}
export function Inbox() {
  const [rooms, set] = useState<any[]>([]);
  useEffect(() => {
    const poll = () =>
      account("inbox")
        .then((d) => set(d.rooms))
        .catch(() => {});
    poll();
    const t = setInterval(poll, 7500);
    return () => clearInterval(t);
  }, []);
  useEffect(() => {
    if (!rooms.length) return;
    const t = setTimeout(
      () => set((old) => old.filter((r) => r.expires > Date.now())),
      Math.max(0, Math.min(...rooms.map((r) => r.expires)) - Date.now()),
    );
    return () => clearTimeout(t);
  }, [rooms]);
  return rooms.length ? (
    <div className="inbox">
      <h3>
        {tr("Приглашения · ")}
        {rooms.length}
      </h3>
      {rooms.map((r) => (
        <div key={r.id}>
          <a href={"/?room=" + r.id}>
            <Mail size={18} />
            <span>
              @{r.sender} · {r.title}
            </span>
            <b>{tr("Войти")}</b>
          </a>
          <button
            aria-label={tr("Отклонить приглашение")}
            onClick={async () => {
              if (confirm(tr("Отказаться от доступа к комнате?"))) {
                await account("decline", { username: r.id });
                set(rooms.filter((x) => x.id !== r.id));
              }
            }}
          >
            <X size={18} />
          </button>
        </div>
      ))}
    </div>
  ) : null;
}
export function Invites({ a, host, listed, request, me, open }: any) {
  const [friends, set] = useState<any[]>([]),
    [sent, update] = useState<string[]>([]),
    [err, warn] = useState(""),
    [busy, wait] = useState(false);
  const [deadlines, dates] = useState<Record<string, number>>({});
  useEffect(() => {
    if (host && me)
      Promise.all([account("me"), call(a, "invited")])
        .then(([d, i]) => {
          set(d.ties.filter((t: any) => t.accepted));
          update(i.invited);
          dates(
            Object.fromEntries(
              i.deadlines.map((r: any) => [r.recipient, r.expires]),
            ),
          );
        })
        .catch(() => warn("Не удалось загрузить друзей"));
  }, [host, me]);
  const [link, setLink] = useState<any>(null);
  useEffect(() => {
    const t = setInterval(() => {
      const now = Date.now();
      if (link?.token && link.expires <= now) setLink({ token: null });
      if (sent.some((u) => deadlines[u] <= now))
        update(sent.filter((u) => deadlines[u] > now));
    }, 500);
    return () => clearInterval(t);
  }, [link, sent, deadlines]);
  const url = link?.token
    ? location.origin + "/?room=" + a.room + "#invite=" + link.token
    : "";
  useEffect(() => {
    let active = true;
    if (host && !listed)
      call(a, "readLink")
        .then((v) => {
          if (active) setLink(v);
        })
        .catch(() => warn("Не удалось проверить ссылку"));
    return () => {
      active = false;
    };
  }, [host, listed, a.room]);
  async function editLink(remove: boolean) {
    if (
      remove &&
      !confirm(tr("Закрыть доступ по ссылке для всех, кто её получил?"))
    )
      return;
    wait(true);
    try {
      const v = await call(a, remove ? "dropLink" : "makeLink");
      setLink(v);
      warn(remove ? "Ссылка отозвана" : "");
    } catch {
      warn("Не удалось изменить ссылку");
    } finally {
      wait(false);
    }
  }
  async function copyLink() {
    try {
      await navigator.clipboard.writeText(url);
      warn("Ссылка скопирована");
    } catch {
      prompt(tr("Скопируйте приглашение"), url);
    }
  }
  async function change(recipient: string, remove: boolean) {
    wait(true);
    warn("");
    try {
      const res = await call(a, remove ? "revoke" : "invite", { recipient });
      dates((old) => ({ ...old, [recipient]: res.expires }));
      update(
        remove ? sent.filter((x) => x !== recipient) : [...sent, recipient],
      );
    } catch (e: any) {
      warn(e.message);
    } finally {
      wait(false);
    }
  }
  return (
    <div className="social">
      <h3>{listed ? tr("Публичная комната") : tr("Приватная комната")}</h3>
      <p>
        {listed
          ? tr("Видна в лобби. Войти может любой пользователь.")
          : tr(
              "Комната скрыта из лобби. Вход по приглашению или действующей ссылке.",
            )}
      </p>
      {host && (
        <button
          className="new"
          onClick={() => {
            if (listed || confirm(tr("Открыть всем доступ к видео?")))
              request(listed ? "unlist" : "publish");
          }}
        >
          {listed ? tr("Сделать приватной") : tr("Сделать публичной")}
        </button>
      )}
      {host && !listed && (
        <>
          <h3>{tr("Вход по ссылке")}</h3>
          <p>
            {tr(
              "Ссылка действует 10 минут. Гости видят только новые сообщения после входа.",
            )}
          </p>
          {url && link.expires > Date.now() ? (
            <>
              <p>
                {tr("Действует до ")}
                {new Date(link.expires).toLocaleString(
                  document.documentElement.lang,
                )}
              </p>
              <button className="new" disabled={busy} onClick={copyLink}>
                {tr("Скопировать ссылку")}
              </button>
              <button
                className="new"
                disabled={busy}
                onClick={async () => {
                  try {
                    await navigator.share({
                      title: "Maidensoul",
                      text: "Смотрим вместе в Maidensoul",
                      url,
                    });
                  } catch (e: any) {
                    if (e.name !== "AbortError")
                      prompt(tr("Отправьте ссылку друзьям"), url);
                  }
                }}
              >
                {tr("Поделиться ссылкой")}
              </button>
              <button
                className="new"
                disabled={busy}
                onClick={() => editLink(true)}
              >
                {tr("Отозвать ссылку")}
              </button>
            </>
          ) : (
            <button
              className="new"
              disabled={busy || !link}
              onClick={() => editLink(false)}
            >
              {tr("Создать ссылку на 10 минут")}
            </button>
          )}
        </>
      )}
      {listed && (
        <button
          className="new"
          onClick={async () => {
            try {
              await navigator.clipboard.writeText(invitation(a.room));
              warn("Ссылка скопирована");
            } catch {
              prompt(tr("Ссылка на комнату"), invitation(a.room));
            }
          }}
        >
          {tr("Скопировать ссылку")}
        </button>
      )}
      {host && (
        <>
          <h3>{tr("Пригласить друзей")}</h3>
          <p>{tr("Приглашение появится в лобби друга на 10 минут.")}</p>
          {Array.from(
            new Set([...friends.map((f) => f.username), ...sent]),
          ).map((u) => (
            <div className="friendRow" key={u}>
              <b>
                {friends.find((f) => f.username === u)?.name}
                <small>@{u}</small>
              </b>
              <button
                disabled={busy}
                onClick={() => change(u, sent.includes(u))}
              >
                {sent.includes(u) ? tr("Отозвать") : tr("Пригласить")}
              </button>
            </div>
          ))}
          <button className="new" onClick={() => open("Аккаунт и друзья")}>
            {me ? tr("Найти друзей") : tr("Войти, чтобы пригласить друзей")}
          </button>
        </>
      )}
      {!host && !listed && <p>{tr("Приглашения отправляет владелец.")}</p>}
      {err && <p role="status">{tr(err)}</p>}
      <a className="new" href="/">
        {tr("Вернуться в лобби")}
      </a>
    </div>
  );
}
function VoiceFace({ a, p, local, photo, session, manage, quiet }: any) {
  const [pic, display] = useState("");
  const ring = useRef<HTMLSpanElement>(null);
  useEffect(() => {
    let current = true;
    display("");
    if (!local && p.revision)
      call(a, "portrait", { target: p.peer })
        .then((d) => {
          if (current) display(d.photo);
        })
        .catch(() => {});
    return () => {
      current = false;
    };
  }, [local, p.revision, p.peer, a]);
  useEffect(() => {
    const node = ring.current!;
    let frame = 0,
      last = 0,
      level = 0;
    function paint(now: number) {
      const meter = local ? session?.meter : session?.links.get(p.peer)?.meter;
      if (
        (now - last >= 40 || !last) &&
        !document.hidden &&
        !document.documentElement.classList.contains("mini")
      ) {
        const raw = p.muted ? 0 : meter ? meter.read() : p.volume || 0;
        level = Math.max(raw, level * 0.8);
        node.classList.toggle("speaking", level > 3);
        node.style.setProperty("--swell", String(1.22 + level * 0.004));
        if (local && session) session.peak = Math.max(session.peak || 0, raw);
        last = now;
      }
      if (session && !p.muted) frame = requestAnimationFrame(paint);
    }
    paint(0);
    return () => cancelAnimationFrame(frame);
  }, [session, local, p.peer, p.muted, p.volume]);
  const label = local ? "Вы" : p.name,
    src = local ? photo : pic;
  return (
    <div
      className="voiceFace"
      title={p.name + (p.muted ? tr(" · микрофон выключен") : "")}
    >
      <Hold member={p.member} name={p.name} manage={!local && manage}>
        <span className="voiceRing" ref={ring}>
          {!!p.isHost && <OwnerBadge />}
          <span className="portrait">
            {src ? <img alt="" src={src} /> : p.name.slice(0, 1).toUpperCase()}
          </span>
          {quiet ? (
            <i className="localQuiet" aria-label={tr("Личный мут")}>
              <VolumeX size={12} />
            </i>
          ) : (
            !!p.muted && (
              <i aria-label={tr("Микрофон выключен")}>
                <MicOff size={12} />
              </i>
            )
          )}
        </span>
      </Hold>
      <b>{local ? tr(label) : label}</b>
    </div>
  );
}
function meterFor(ctx: AudioContext, stream: MediaStream) {
  try {
    const source = ctx.createMediaStreamSource(stream),
      meter = ctx.createAnalyser();
    meter.fftSize = 1024;
    source.connect(meter);
    const samples = new Float32Array(meter.fftSize);
    return {
      close() {
        source.disconnect();
        meter.disconnect();
      },
      read() {
        meter.getFloatTimeDomainData(samples);
        let sum = 0;
        for (const value of samples) sum += value * value;
        return Math.min(
          100,
          Math.max(0, (Math.sqrt(sum / samples.length) - 0.009) * 1000),
        );
      },
    };
  } catch {
    return null;
  }
}
import { Settings as Gear } from "lucide-react";
export function Voice({
  tools,
  videoLevel,
  setVideoLevel,
  adjustable,
  a,
  listed,
  invite,
  request,
  speakers,
  photo,
  onActive,
  playing,
  manage,
  silenced,
  ignored = new Set(),
}: any) {
  const [active, set] = useState(false),
    [busy, wait] = useState(false),
    [muted, mute] = useState(false),
    [msg, say] = useState(""),
    [peers, show] = useState<any[]>([]);
  const live = useRef<any>(null),
    lastPeer = useRef("");
  const [inputs, devices] = useState<MediaDeviceInfo[]>([]),
    [selected, select] = useState(""),
    [switching, changing] = useState(false),
    [relay, route] = useState(false);
  const [savedGain, setGain] = useLevel("kino-voice-level", 200);
  const gain = savedGain ?? 100;
  const gainRef = useRef(gain);
  gainRef.current = gain;
  useEffect(() => {
    onActive?.(active);
    return () => onActive?.(false);
  }, [active, onActive]);
  useEffect(() => {
    if (!active) return;
    const v = live.current;
    function revive() {
      if (!v || v.closed || live.current !== v) return;
      resumeSound();
    }
    revive();
    const timer = setTimeout(revive, 550);
    window.addEventListener("kino-video-playing", revive);
    document.addEventListener("pointerdown", revive);
    return () => {
      clearTimeout(timer);
      window.removeEventListener("kino-video-playing", revive);
      document.removeEventListener("pointerdown", revive);
    };
  }, [active, playing]);
  useEffect(() => {
    const value = gain;
    const v = live.current;
    if (v?.bus)
      v.bus.gain.setTargetAtTime(value / 100, v.ctx.currentTime, 0.015);
    v?.links.forEach((l: any) => {
      if (!l.source) l.audio.volume = Math.min(1, value / 100);
    });
  }, [gain]);
  function enforceMute(v: any) {
    if (!v?.stream) return;
    v.muted = true;
    v.peak = 0;
    v.bridge?.clear();
    v.stream.getAudioTracks().forEach((t: any) => (t.enabled = false));
    mute(true);
  }
  useEffect(() => {
    if (silenced) enforceMute(live.current);
  }, [silenced]);
  useEffect(() => {
    if (live.current) updateListening(live.current, ignored);
  }, [ignored]);
  const native = (on: boolean) =>
    (window as any).kinoPort?.postMessage(on ? "mic-on" : "mic-off");
  async function scan() {
    try {
      devices(
        (await navigator.mediaDevices.enumerateDevices()).filter(
          (d) =>
            d.kind === "audioinput" && d.deviceId && d.deviceId !== "default",
        ),
      );
    } catch {}
  }
  function listen(id: string) {
    return navigator.mediaDevices.getUserMedia({
      video: false,
      audio: {
        ...(id ? { deviceId: { exact: id } } : {}),
        echoCancellation: true,
        noiseSuppression: true,
        autoGainControl: true,
      },
    });
  }
  function remember(id: string) {
    select(id);
    localStorage.setItem("voice-device", id);
  }
  async function switchMic(id: string) {
    const v = live.current;
    if (!v?.stream) {
      remember(id);
      return;
    }
    changing(true);
    let stream: MediaStream | undefined;
    try {
      stream = await listen(id);
      if (live.current !== v) {
        stream.getTracks().forEach((t) => t.stop());
        return;
      }
      const track = stream.getAudioTracks()[0],
        old = v.stream.getAudioTracks()[0];
      track.enabled = !v.muted;
      const senders: RTCRtpSender[] = [];
      v.links.forEach((l: any) => {
        if (l.sender) senders.push(l.sender);
      });
      try {
        await Promise.all(senders.map((sender) => sender.replaceTrack(track)));
      } catch (e) {
        await Promise.allSettled(
          senders.map((sender) => sender.replaceTrack(old)),
        );
        throw e;
      }
      if (live.current !== v) {
        track.stop();
        return;
      }
      track.enabled = !v.muted;
      old.onended = null;
      v.meter?.close();
      v.stream = stream;
      v.meter = meterFor(v.ctx, stream);
      v.bridge?.clear();
      v.bridge?.connect();
      track.onended = () => {
        if (live.current === v) {
          stop();
          say("Микрофон отключён. Выберите другой вход.");
        }
      };
      old.stop();
      remember(id);
      scan();
      say("");
    } catch {
      stream?.getTracks().forEach((t) => t.stop());
      say("Не удалось выбрать микрофон. Проверьте доступ к устройству.");
    } finally {
      changing(false);
    }
  }
  function resumeSound() {
    const v = live.current;
    if (!v) return;
    if (v.ctx && v.ctx.state !== "running")
      v.ctx.resume().catch(() => say("Нажмите, чтобы включить звук"));
    if (!v.relay)
      v.links.forEach((l: any) => {
        if (l.audio.srcObject && l.audio.paused)
          l.audio.play().catch(() => {
            if (!l.source) say("Нажмите, чтобы включить звук");
          });
      });
  }
  useEffect(() => {
    select(localStorage.getItem("voice-device") || "");
    scan();
    const api = navigator.mediaDevices;
    api?.addEventListener?.("devicechange", scan);
    const resume = () => {
      resumeSound();
      if (!document.hidden) {
        live.current?.wake?.();
        scan();
      }
    };
    const ready = () => {
      if (live.current?.stream) native(true);
    };
    window.addEventListener("kino-resume", resume);
    window.addEventListener("kino-ready", ready);
    document.addEventListener("visibilitychange", resume);
    return () => {
      api?.removeEventListener?.("devicechange", scan);
      document.removeEventListener("visibilitychange", resume);
      window.removeEventListener("kino-resume", resume);
      window.removeEventListener("kino-ready", ready);
    };
  }, []);
  async function fallback(v: any) {
    if (v !== live.current || v.relay || !v.keys || !v.ctx || !v.others?.length)
      return;
    if (v.others.length > 16) {
      say("Резервная связь доступна для групп до 17 человек.");
      return;
    }
    if (v.others.some((p: any) => !p.publicKey)) {
      say("Для резервной связи всем участникам нужно обновить страницу.");
      return;
    }
    v.relay = true;
    try {
      await audioRelay(
        v,
        (data) => call(a, "relay", { mic: v.mic, ...data }),
        say,
      );
      if (v.closed || !v.bridge) return;
      v.links.forEach((l: any) => l.close());
      v.links.clear();
      route(true);
      say("");
    } catch {
      v.relay = false;
      say("Резервная связь недоступна. Обновите браузер или Android WebView.");
    }
  }
  function stop() {
    const v = live.current;
    live.current = null;
    if (v) {
      v.closed = true;
      native(false);
      v.bridge?.close();
      v.meter?.close();
      clearTimeout(v.timer);
      v.stream?.getTracks().forEach((t: any) => t.stop());
      v.links.forEach((l: any) => l.close());
      v.ctx?.close().catch(() => {});
      call(a, "leaveVoice", { mic: v.mic }).catch(() => {});
    }
    set(false);
    wait(false);
    show([]);
    say("");
    route(false);
  }
  useEffect(() => {
    window.addEventListener("pagehide", stop);
    return () => {
      window.removeEventListener("pagehide", stop);
      stop();
    };
  }, []);
  async function start() {
    const v: any = {
      ignored,
      mic: (crypto.randomUUID() + crypto.randomUUID())
        .replaceAll("-", "")
        .slice(0, 48),
      links: new Map(),
      muted: false,
    };
    live.current = v;
    wait(true);
    say("");
    try {
      if (!navigator.mediaDevices?.getUserMedia) throw Error();
      try {
        v.ctx = new AudioContext({ latencyHint: "interactive" });
        v.bus = v.ctx.createGain();
        v.bus.gain.value = gainRef.current / 100;
        const limiter = v.ctx.createDynamicsCompressor();
        limiter.threshold.value = -10;
        limiter.ratio.value = 5;
        v.bus.connect(limiter);
        limiter.connect(v.ctx.destination);
        v.ctx.onstatechange = () => {
          if (
            !v.closed &&
            v.ctx.state !== "running" &&
            v.ctx.state !== "closed"
          )
            v.ctx.resume().catch(() => {});
        };
        v.ctx.resume().catch(() => {});
      } catch {
        v.bus = null;
      }
      const stream = await listen(selected).catch((e: any) => {
        if (!selected || e.name === "NotAllowedError") throw e;
        remember("");
        return listen("");
      });
      if (v !== live.current) {
        stream.getTracks().forEach((t) => t.stop());
        return;
      }
      v.stream = stream;
      native(true);
      scan();
      v.meter = meterFor(v.ctx, stream);
      set(true);
      wait(false);
      mute(false);
      if (silenced) enforceMute(v);
      stream.getAudioTracks()[0].onended = stop;
      v.keys = await voiceKeys().catch(() => null);
      if (v.closed) return;
      async function link(target: string, offer?: any) {
        const pc = new RTCPeerConnection({
          iceServers: [{ urls: "stun:stun.l.google.com:19302" }],
        });
        const audio = new Audio();
        audio.autoplay = true;
        audio.muted = false;
        audio.volume = 1;
        audio.hidden = true;
        document.body.appendChild(audio);
        const l: any = {
          pc,
          audio,
          created: Date.now(),
          close() {
            pc.ontrack = null;
            pc.onconnectionstatechange = null;
            audio.remove();
            l.source?.disconnect();
            l.meter?.close();
            pc.close();
            audio.pause();
            audio.srcObject = null;
          },
        };
        v.links.set(target, l);
        pc.ontrack = (e) => {
          try {
            (e.receiver as any).playoutDelayHint = 0;
            (e.receiver as any).jitterBufferTarget = 40;
          } catch {}
          const remote = e.streams[0] || new MediaStream([e.track]);
          l.source?.disconnect();
          l.meter?.close();
          l.remote = remote;
          remote.getAudioTracks().forEach(
            (track) =>
              (track.enabled = audible(
                v,
                v.others?.find((p: any) => p.peer === target),
              )),
          );
          l.meter = meterFor(v.ctx, remote);
          // Keep the receiver live in Chromium, but mix the voices only once.
          try {
            if (!v.bus) throw Error();
            l.source = v.ctx.createMediaStreamSource(remote);
            l.source.connect(v.bus);
            audio.muted = true;
          } catch {
            l.source = null;
            audio.muted = false;
            audio.volume = Math.min(1, gainRef.current / 100);
          }
          audio.srcObject = remote;
          e.track.onunmute = () => {
            if (!v.closed) resumeSound();
          };
          resumeSound();
        };
        pc.onconnectionstatechange = () => {
          if (pc.connectionState === "failed" && live.current === v)
            fallback(v);
        };
        l.sender = pc.addTrack(v.stream.getAudioTracks()[0], v.stream);
        if (offer) await pc.setRemoteDescription(offer);
        await pc.setLocalDescription(
          offer ? await pc.createAnswer() : await pc.createOffer(),
        );
        if (pc.iceGatheringState !== "complete")
          await new Promise<void>((resolve) => {
            const t = setTimeout(resolve, 3000);
            pc.onicegatheringstatechange = () => {
              if (pc.iceGatheringState === "complete") {
                clearTimeout(t);
                resolve();
              }
            };
          });
        if (live.current === v && v.links.get(target) === l)
          await call(a, "signal", {
            mic: v.mic,
            target,
            body: JSON.stringify(pc.localDescription),
          });
      }
      let polling = false;
      v.wake = () => {
        if (!polling) {
          clearTimeout(v.timer);
          poll();
        }
      };
      async function poll() {
        if (live.current !== v || polling) return;
        polling = true;
        try {
          const volume = v.peak || 0;
          v.peak = 0;
          const d = await call(a, "voice", {
            mic: v.mic,
            muted: v.muted,
            volume,
            publicKey: v.keys?.pub,
            viaRelay: !!v.bridge,
          });
          if (live.current !== v) return;
          if (d.silenced) enforceMute(v);
          const others = d.peers.filter((p: any) => p.peer !== d.peer);
          v.others = others;
          updateListening(v, v.ignored);
          if (v.errors) {
            v.errors = 0;
            say("");
          }
          lastPeer.current = v.peer = d.peer;
          show(others);
          if (others.some((p: any) => p.viaRelay)) fallback(v);
          if (!others.length && v.bridge) {
            v.bridge.close();
            v.bridge = null;
            v.relay = false;
            route(false);
          }
          v.links.forEach((l: any, k: string) => {
            if (!others.some((p: any) => p.peer === k)) {
              l.close();
              v.links.delete(k);
            }
          });
          for (const p of others) {
            if (v.relay) break;
            const k = p.peer,
              l = v.links.get(k),
              raw = d.signals.find((s: any) => s.sender === k)?.sdp;
            const failed = () => {
              if (live.current === v) fallback(v);
            };
            if (l) {
              if (
                l.pc.connectionState === "connected" &&
                l.audio.srcObject &&
                (l.source ? v.ctx.state === "running" : !l.audio.paused)
              ) {
                l.created = Date.now();
                if (
                  audible(v, p) &&
                  !p.muted &&
                  p.volume > 4 &&
                  l.meter &&
                  v.ctx?.state === "running"
                ) {
                  l.silent = l.meter.read() < 1 ? (l.silent || 0) + 1 : 0;
                  if (l.silent >= 4) {
                    fallback(v);
                    break;
                  }
                } else if (p.muted) l.silent = 0;
              } else if (Date.now() - l.created > 8500) {
                fallback(v);
                break;
              }
            }
            if (!l && d.peer < k) link(k).catch(failed);
            else if (raw) {
              try {
                const s = JSON.parse(raw);
                if (!l && s.type === "offer" && d.peer > k)
                  link(k, s).catch(failed);
                else if (
                  l?.pc.signalingState === "have-local-offer" &&
                  s.type === "answer"
                )
                  l.pc.setRemoteDescription(s).catch(failed);
              } catch {}
            }
          }
          v.timer = setTimeout(
            poll,
            v.relay
              ? 850
              : others.some(
                    (p: any) =>
                      v.links.get(p.peer)?.pc.connectionState !== "connected",
                  )
                ? 350
                : 900,
          );
        } catch (e: any) {
          if (live.current === v) {
            if (e.status === 403) {
              stop();
              say("Доступ к комнате закрыт.");
              return;
            }
            v.errors = (v.errors || 0) + 1;
            say("Восстанавливаем голосовую связь…");
            v.timer = setTimeout(poll, Math.min(4500, v.errors * 900));
          }
        } finally {
          polling = false;
        }
      }
      poll();
    } catch {
      if (live.current === v) {
        stop();
        say("Разрешите микрофон в настройках браузера или установите APK 8.");
      }
    }
  }
  const v = live.current;
  const panel = useRef<HTMLDialogElement>(null);
  const settingsTitle =
    document.documentElement.lang === "en"
      ? "Room settings"
      : "Настройки комнаты";
  const faces = active
    ? [
        { peer: v?.peer || "self", name: a.name, muted, isHost: a.host },
        ...peers,
      ]
    : speakers.filter((p: any) => p.peer !== lastPeer.current);
  return (
    <>
      <div className="voice">
        {tools}
        <button
          type="button"
          className="gearButton"
          title={settingsTitle}
          aria-label={settingsTitle}
          aria-haspopup="dialog"
          onClick={() => panel.current?.showModal()}
        >
          <Gear size={24} strokeWidth={2.2} />
        </button>
        {!active ? (
          <button className="talk" onClick={busy ? stop : start}>
            <Mic size={17} />
            {busy ? tr("Отменить") : tr("Голосовой чат")}
          </button>
        ) : (
          <>
            <button
              className="talk"
              disabled={silenced}
              onClick={() => {
                const v = live.current;
                v.muted = !muted;
                v.bridge?.clear();
                v.stream.getAudioTracks()[0].enabled = muted;
                mute(!muted);
              }}
            >
              {muted ? <MicOff size={17} /> : <Mic size={17} />}
              {silenced
                ? tr("Мут от владельца")
                : muted
                  ? tr("Включить микрофон")
                  : tr("Выключить микрофон")}
            </button>
            <button
              aria-label={tr("Выйти из голосового чата")}
              style={{ background: "#9d3051" }}
              onClick={stop}
            >
              <PhoneOff size={17} />
            </button>
          </>
        )}
        <label className="micChoice">
          <Mic size={15} />
          <select
            aria-label={tr("Выбор микрофона")}
            value={selected}
            disabled={busy || switching}
            onChange={(e) => switchMic(e.target.value)}
          >
            <option value="">{tr("Системный микрофон")}</option>
            {inputs.map((device, i) => (
              <option value={device.deviceId} key={device.deviceId}>
                {device.label || "Микрофон " + (i + 1)}
              </option>
            ))}
          </select>
        </label>

        {active &&
          peers.length > 0 &&
          (relay ? (
            <small>{tr("Резервная голосовая связь")}</small>
          ) : (
            <button
              onClick={() => {
                resumeSound();
                fallback(live.current);
              }}
            >
              {tr("Нет звука? Через сервер")}
            </button>
          ))}
        {msg && (
          <button
            onClick={() => {
              say("");
              resumeSound();
            }}
          >
            {tr(msg)}
          </button>
        )}
      </div>
      <dialog
        ref={panel}
        className="roomPanel"
        aria-label={settingsTitle}
        onClick={(e) => {
          if (e.target === panel.current) panel.current?.close();
        }}
      >
        <div className="roomInner">
          <div className="roomTitle">
            <Gear size={22} />
            <h2>{settingsTitle}</h2>
            <button
              aria-label={tr("Закрыть")}
              onClick={() => panel.current?.close()}
            >
              <X size={21} />
            </button>
          </div>
          <div className="roomAccess">
            {listed ? <Globe size={19} /> : <LockKeyhole size={19} />}
            <strong>{listed ? tr("Публичная") : tr("Приватная")}</strong>
            {a.host && (
              <button
                onClick={() => {
                  if (listed || confirm(tr("Открыть всем доступ к видео?"))) {
                    panel.current?.close();
                    request(listed ? "unlist" : "publish");
                  }
                }}
              >
                {listed ? tr("Сделать приватной") : tr("Сделать публичной")}
              </button>
            )}
          </div>
          <div
            className="personalMix"
            role="group"
            aria-label={tr("Личная громкость")}
          >
            <span>{tr("Только у меня")}</span>
            <label>
              {tr("Голоса")}
              <input
                type="range"
                min="0"
                max="200"
                step="1"
                aria-label={tr("Громкость голосов")}
                value={gain}
                onChange={(e) => setGain(+e.target.value)}
              />
              <output>{gain}%</output>
            </label>
            {adjustable ? (
              <label>
                {tr("Видео")}
                <input
                  type="range"
                  min="0"
                  max="100"
                  step="1"
                  aria-label={tr("Громкость видео")}
                  value={videoLevel ?? 100}
                  onChange={(e) => setVideoLevel(+e.target.value)}
                />
                <output>{videoLevel ?? 100}%</output>
              </label>
            ) : (
              <small>
                {tr("Этот источник не поддерживает регулировку видео")}
              </small>
            )}
          </div>
        </div>
      </dialog>
      {faces.length > 0 && (
        <div
          className="voiceStrip"
          aria-label={tr("Участники голосового чата")}
        >
          {faces.map((p: any, i: number) => (
            <VoiceFace
              quiet={ignored.has(p.member)}
              manage={p.member === a.member ? null : manage}
              key={active && i === 0 ? "self" : p.peer}
              a={a}
              session={active ? v : null}
              p={p}
              local={active && i === 0}
              photo={photo}
            />
          ))}
        </div>
      )}
    </>
  );
}
