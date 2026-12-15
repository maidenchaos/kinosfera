"use client";

import { tr } from "./locale";
import { away, useReturn } from "./background";
import { useState, useRef, useEffect } from "react";
import {
  Play,
  Pause,
  Volume2,
  VolumeX,
  Maximize,
  Minimize,
  Radio,
} from "lucide-react";
const time = (n: number) =>
  Math.floor(n / 60) + ":" + String(Math.floor(n % 60)).padStart(2, "0");
import {
  SkipForward,
  Pause as PauseIcon,
  Play as PlayIcon,
} from "lucide-react";
export default function Player({
  videoLevel,
  setVideoLevel,
  talking,
  finish,
  host,
  state: s,
  film,
  control,
  online,
}: any) {
  const [active, start] = useState(s.video.length === 11 && !film),
    [error, fail] = useState(""),
    [full, expand] = useState(false),
    [duration, length] = useState(film?.[3] || 0),
    [current, progress] = useState(0),
    [blocked, block] = useState(false);
  const [attempt, reload] = useState(0);
  const recovery = useRef<any>(null);
  function retryLoad() {
    clearTimeout(recovery.current);
    ready.current = false;
    applied.current = -1;
    fail("");
    block(false);
    reload((n) => n + 1);
  }
  function problem(message: string, temporary: boolean) {
    clearTimeout(recovery.current);
    if (temporary && attempt < 2) {
      recovery.current = setTimeout(retryLoad, 900 * (attempt + 1));
      return;
    }
    fail(message);
  }
  function loaded() {
    clearTimeout(recovery.current);
    fail("");
    ready.current = true;
  }
  const root = useRef<any>(null),
    media = useRef<any>(null),
    yt = useRef<any>(null),
    last = useRef<any>(s),
    ready = useRef(false),
    applied = useRef(-1);
  last.current = s;
  const youtube = s.video.length === 11;
  const muted = videoLevel === 0;
  const previous = useRef(100),
    level = useRef(videoLevel);
  level.current = videoLevel;
  if (videoLevel > 0) previous.current = videoLevel;
  const voice = useRef(talking),
    originalVolume = useRef<number | null>(null);
  voice.current = talking;
  function applyLevel() {
    if (!ready.current) return;
    const n = level.current;
    if (n == null) {
      mix();
      return;
    }
    if (youtube) {
      const player = yt.current;
      player.setVolume(n);
      if (n === 0) player.mute();
      else if (player.isMuted()) player.unMute();
    } else {
      media.current.volume = n / 100;
      media.current.muted = n === 0;
    }
  }
  function mix() {
    if (!ready.current) return;
    const video = media.current,
      player = yt.current;
    if (youtube && !player?.getVolume) return;
    const volume = youtube ? player.getVolume() / 100 : video.volume;
    if (typeof volume !== "number" || !Number.isFinite(volume)) return;
    if (voice.current) {
      if (originalVolume.current !== null) return;
      originalVolume.current = volume;
    } else if (originalVolume.current === null) return;
    const next = voice.current
      ? Math.min(volume, 0.35)
      : originalVolume.current!;
    if (youtube) player.setVolume(Math.round(next * 100));
    else video.volume = next;
    if (!voice.current) originalVolume.current = null;
  }
  useEffect(() => {
    applyLevel();
  }, [videoLevel, talking]);
  const ignore = useRef(0),
    lastSeek = useRef(0);
  function target() {
    let a = last.current;
    return (
      a.position + (a.playing ? Math.max(0, Date.now() - a.local) / 1000 : 0)
    );
  }
  function seek(n: number) {
    if (ready.current) {
      if (youtube) {
        ignore.current = Date.now() + 900;
        lastSeek.current = Date.now();
        yt.current.seekTo(n, true);
      } else {
        lastSeek.current = Date.now();
        media.current.currentTime = n;
      }
    }
  }
  function run(play: boolean) {
    if (!ready.current) return;
    if (youtube) {
      ignore.current = Date.now() + 800;
      if (play) yt.current.playVideo();
      else yt.current.pauseVideo();
    } else if (play)
      media.current.play().catch((e: any) => {
        if (e.name === "NotAllowedError") block(true);
      });
    else media.current.pause();
  }
  useEffect(() => {
    if (
      youtube ||
      !navigator.mediaSession ||
      navigator.userAgent.includes("Kinosfera/")
    )
      return;
    const session = navigator.mediaSession;
    function change(play: boolean) {
      if (!host || !!last.current.playing === play) return;
      start(true);
      run(play);
      control(target(), play);
    }
    try {
      session.setActionHandler("play", () => change(true));
      session.setActionHandler("pause", () => change(false));
    } catch {}
    return () => {
      try {
        session.setActionHandler("play", null);
        session.setActionHandler("pause", null);
      } catch {}
    };
  }, [host, youtube, control]);
  const nativeSound = useRef(false),
    retry = useRef(0);
  function report() {
    if (youtube || !/Kinosfera\/(?:9|[1-9]\d+)/.test(navigator.userAgent))
      return;
    const v = media.current;
    (window as any).kinoPort?.postMessage(
      "audio:" +
        JSON.stringify({
          url: last.current.playing && v ? v.currentSrc || v.src : "",
          ms: Math.round(target() * 1000),
          volume: v && !v.muted ? v.volume : 0,
        }),
    );
  }
  useEffect(() => {
    if (youtube) return;
    function handoff() {
      if (last.current.playing) {
        nativeSound.current = true;
        media.current?.pause();
      }
    }
    function back() {
      nativeSound.current = false;
      retry.current = 0;
      sync();
    }
    function ended() {
      nativeSound.current = false;
      if (host) finish();
    }
    const events: Record<string, () => void> = {
      "kino-ready": report,
      "kino-audio": handoff,
      "kino-front": back,
      "kino-fallback": back,
      "kino-ended": ended,
    };
    Object.entries(events).forEach(([name, fn]) =>
      window.addEventListener(name, fn),
    );
    return () => {
      Object.entries(events).forEach(([name, fn]) =>
        window.removeEventListener(name, fn),
      );
      if (/Kinosfera\/(?:9|[1-9]\d+)/.test(navigator.userAgent))
        (window as any).kinoPort?.postMessage(
          'audio:{"url":"","ms":0,"volume":0}',
        );
    };
  }, []);
  useEffect(() => {
    if (!s.playing) nativeSound.current = false;
    report();
  }, [active, s.changed, videoLevel, talking]);
  useReturn(() => {
    if (!ready.current) return;
    ignore.current = Date.now() + 1200;
    retry.current = 0;
    if (youtube && last.current.playing && yt.current.getPlayerState() === 2)
      run(true);
    sync();
  });
  function sync() {
    if (!ready.current) return;
    let a = last.current,
      t = target(),
      p = youtube ? yt.current.getCurrentTime() : media.current.currentTime,
      d = youtube ? yt.current.getDuration() : media.current.duration;
    if (d > 0 && isFinite(d)) {
      length(d);
      if (t >= d && a.playing) {
        if (applied.current !== -2) {
          applied.current = -2;
          if (host) finish();
        }
        return;
      }
    }
    if (nativeSound.current) return;
    if (
      !youtube &&
      a.playing &&
      media.current.paused &&
      !media.current.ended &&
      Date.now() > retry.current &&
      applied.current === a.changed
    ) {
      retry.current = Date.now() + 3000;
      run(true);
    }
    if (
      !away() &&
      host &&
      youtube &&
      applied.current === a.changed &&
      a.playing &&
      yt.current.getPlayerState() === 1 &&
      Math.abs(t - p) > 2 &&
      Date.now() > ignore.current &&
      Date.now() - lastSeek.current > 4500
    ) {
      lastSeek.current = Date.now();
      control(p, true);
      return;
    }
    if (
      applied.current !== a.changed ||
      (Math.abs(t - p) > 1.65 &&
        (youtube ||
          (!media.current.seeking &&
            media.current.readyState >= 3 &&
            Date.now() - lastSeek.current > 3000)) &&
        (!youtube ||
          (yt.current.getPlayerState() === 1 &&
            Date.now() - lastSeek.current > 4500)))
    ) {
      if (Math.abs(t - p) > 0.28 && (!youtube || a.playing || p > 0)) seek(t);
      if (applied.current !== a.changed) {
        applied.current = a.changed;
        if (!youtube || a.playing || yt.current.getPlayerState() === 1)
          run(a.playing);
      }
    }
    if (!away() && !host && Date.now() > ignore.current) {
      const running = youtube
        ? yt.current.getPlayerState() === 1
        : !media.current.paused;
      if (
        running !== !!a.playing &&
        (running || (youtube && yt.current.getPlayerState() === 2))
      )
        run(!!a.playing);
    }
    if (!away()) progress(p || 0);
  }
  useEffect(() => {
    if (s.playing) start(true);
    sync();
  }, [s.changed]);
  useEffect(() => {
    if (!active) return;
    let gone = false,
      timer: any;
    if (youtube) {
      const doc = media.current.ownerDocument;
      let w = doc.defaultView as any;
      function init() {
        if (gone) return;
        if (!w.YT?.Player) {
          timer = setTimeout(init, 180);
          return;
        }
        yt.current = new w.YT.Player(media.current.firstChild, {
          videoId: s.video,
          playerVars: {
            playsinline: 1,
            controls: +host,
            rel: 0,
            disablekb: +!host,
            origin: location.origin,
          },
          events: {
            onReady() {
              if (gone) return;
              loaded();
              applyLevel();
              sync();
            },
            onAutoplayBlocked() {
              block(true);
            },
            onError(e: any) {
              if (!gone)
                problem(
                  "Ошибка YouTube " +
                    e.data +
                    ". Проверьте доступность ролика и разрешение на встраивание.",
                  e.data === 5,
                );
            },
            onStateChange(e: any) {
              if (gone) return;
              if (!host && e.data === 1 && !last.current.playing) {
                run(false);
                return;
              }
              if (e.data === 1) {
                window.dispatchEvent(new Event("kino-video-playing"));
                block(false);
                clearTimeout(recovery.current);
                fail("");
                if (!last.current.playing)
                  control(e.target.getCurrentTime() || 0, true);
              }
              if (
                !away() &&
                e.data === 2 &&
                last.current.playing &&
                Date.now() > ignore.current
              )
                control(e.target.getCurrentTime() || 0, false);
              if (e.data === 0 && host) finish();
            },
          },
        });
      }
      if (attempt && !w.YT?.Player) doc.getElementById("yt-api")?.remove();
      if (!doc.getElementById("yt-api")) {
        let script = doc.createElement("script");
        script.id = "yt-api";
        script.src = "https://www.youtube.com/iframe_api";
        doc.head.appendChild(script);
      }
      init();
    }
    const tick = setInterval(sync, 350),
      timeout = setTimeout(() => {
        if (!ready.current)
          problem(
            "Видео недоступно. Проверьте соединение или выберите другой источник.",
            true,
          );
      }, 15000);
    return () => {
      gone = true;
      clearTimeout(recovery.current);
      clearTimeout(timer);
      clearTimeout(timeout);
      clearInterval(tick);
      ready.current = false;
      yt.current?.destroy?.();
    };
  }, [active, attempt]);
  function toggle() {
    if (!host) {
      if (s.playing) {
        start(true);
        block(false);
        run(true);
      }
      return;
    }
    if (youtube && !active) {
      start(true);
      return;
    }
    if (blocked) {
      block(false);
      run(true);
      return;
    }
    start(true);
    run(!s.playing);
    control(target(), !s.playing);
  }
  useEffect(() => {
    function esc(e: KeyboardEvent) {
      if (e.key === "Escape") expand(false);
    }
    document.addEventListener("keydown", esc);
    return () => document.removeEventListener("keydown", esc);
  }, []);
  useEffect(() => {
    if (!host) return;
    const fn = toggle;
    window.addEventListener("kino-toggle", fn);
    return () => window.removeEventListener("kino-toggle", fn);
  });
  return (
    <div
      ref={root}
      className={
        "screen " + (full ? "full " : "") + (s.playing ? "running" : "")
      }
    >
      {active ? (
        youtube ? (
          <div
            key={attempt}
            style={host ? {} : { pointerEvents: "none" }}
            className="movie"
            ref={media}
          >
            <iframe
              tabIndex={host ? 0 : -1}
              title="YouTube"
              allow="autoplay; encrypted-media; picture-in-picture; fullscreen"
              allowFullScreen
              referrerPolicy="strict-origin-when-cross-origin"
              src={
                "https://www.youtube.com/embed/" +
                s.video +
                "?enablejsapi=1&controls=" +
                +host +
                "&disablekb=" +
                +!host +
                "&playsinline=1&origin=" +
                encodeURIComponent(location.origin)
              }
            />
          </div>
        ) : (
          <video
            key={attempt}
            preload="auto"
            tabIndex={host ? 0 : -1}
            disablePictureInPicture={!host}
            style={host ? {} : { pointerEvents: "none" }}
            onContextMenu={(e) => {
              if (!host) e.preventDefault();
            }}
            onPlaying={() =>
              window.dispatchEvent(new Event("kino-video-playing"))
            }
            playsInline
            muted={muted}
            ref={media}
            src={s.video}
            onLoadedMetadata={() => {
              loaded();
              applyLevel();
              report();
              sync();
            }}
            onError={(e) =>
              problem(
                "Не удалось открыть видео. Нужна прямая ссылка на файл MP4 или WebM.",
                e.currentTarget.error?.code !== 4 || attempt === 0,
              )
            }
            onEnded={() => {
              if (host) finish();
            }}
          />
        )
      ) : (
        <div
          className="poster"
          style={{
            backgroundImage: "url(/" + (film?.[2] || "charge") + ".jpg)",
          }}
        />
      )}
      {!(youtube && active) && (
        <div
          className="shade"
          onClick={host ? toggle : undefined}
          style={host ? {} : { cursor: "default" }}
        />
      )}
      {!(youtube && active) && (
        <div className="status">
          <i style={{ background: online ? "#58efb4" : "#ffc660" }} />
          {online ? tr("Синхронно") : tr("Подключение…")}
        </div>
      )}
      {error ? (
        <div className="error">
          {tr(error)}
          <button className="new" onClick={retryLoad}>
            {tr("Повторить")}
          </button>
          {youtube && (
            <a
              style={{
                display: "block",
                marginTop: 12,
                textDecoration: "underline",
              }}
              href={"https://www.youtube.com/watch?v=" + s.video}
              target="_blank"
              rel="noopener"
            >
              {tr("Открыть на YouTube")}
            </a>
          )}
        </div>
      ) : (
        (!host || !(active && youtube)) &&
        ((host && !s.playing) || blocked) && (
          <button aria-label={tr("Смотреть")} className="big" onClick={toggle}>
            <Play size={35} fill="white" />
          </button>
        )
      )}
      {(!host || !(youtube && active)) && (
        <div className="controls">
          {host && (
            <input
              aria-label={tr("Позиция видео")}
              type="range"
              min="0"
              max={duration || 1}
              step=".1"
              value={current}
              style={{
                background:
                  "linear-gradient(to right,#a781ff " +
                  (100 * current) / (duration || 1) +
                  "%,#ffffff60 0)",
              }}
              onChange={(e) => {
                let n = +e.target.value;
                start(true);
                seek(n);
                progress(n);
                control(n, s.playing);
              }}
            />
          )}
          <div className="row">
            <button
              aria-label={tr("Звук")}
              onClick={() => {
                setVideoLevel(muted ? previous.current : 0);
              }}
            >
              {muted ? <VolumeX /> : <Volume2 />}
            </button>
            <span>
              {time(current)} <b>/</b> {time(duration)}
            </span>
            <button
              aria-label={tr("Во весь экран")}
              style={{ marginLeft: "auto" }}
              onClick={() => {
                expand(!full);
                if (document.fullscreenElement) document.exitFullscreen();
                else if (!full)
                  root.current.requestFullscreen?.().catch(() => {});
              }}
            >
              {full ? <Minimize /> : <Maximize />}
            </button>
          </div>
        </div>
      )}
    </div>
  );
}
