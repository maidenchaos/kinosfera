"use client";

import { tr } from "./locale";
import { away, useReturn } from "./background";
import { useEffect, useRef, useState } from "react";
import { source } from "./sources";
import {
  SkipForward,
  Pause as PauseIcon,
  Play as PlayIcon,
} from "lucide-react";
export default function External({
  videoLevel,
  finish,
  host,
  s,
  control,
}: any) {
  const [attempt, reload] = useState(0);
  const [running, setRunning] = useState(false);
  const ref = useRef<HTMLIFrameElement>(null),
    latest = useRef(s),
    [problem, fail] = useState(false);
  latest.current = s;
  const vk = source(s.video) === "VK Видео",
    ru = source(s.video) === "RUTUBE";
  const origin = new URL(s.video).origin;
  const info = useRef({ ready: false, pos: 0, ignore: 0, playing: false });
  const level = useRef(videoLevel);
  level.current = videoLevel;
  function volume() {
    if (level.current == null || !info.current.ready) return;
    const value = level.current / 100;
    const data = vk
      ? { method: "setVolume", volume: value }
      : JSON.stringify({ type: "player:setVolume", data: { volume: value } });
    if (vk || ru) ref.current?.contentWindow?.postMessage(data, origin);
  }
  useEffect(volume, [videoLevel]);
  function send(method: string, time = 0) {
    const data = vk
      ? { method, time }
      : JSON.stringify({
          type: "player:" + (method === "seek" ? "setCurrentTime" : method),
          data: { time },
        });
    ref.current?.contentWindow?.postMessage(data, origin);
  }
  function update() {
    let a = latest.current,
      b = info.current;
    if (!b.ready) return;
    const target =
      a.position + (a.playing ? Math.max(0, Date.now() - a.local) / 1000 : 0);
    b.ignore = Date.now() + 950;
    if (Math.abs(target - b.pos) > 1.3) send("seek", target);
    if (!!a.playing !== b.playing) send(a.playing ? "play" : "pause");
  }
  useReturn(() => {
    if (vk || ru) update();
  });
  useEffect(update, [s.changed]);
  useEffect(() => {
    if (!vk && !ru) return;
    function receive(e: MessageEvent) {
      if (e.origin !== origin || e.source !== ref.current?.contentWindow)
        return;
      let msg = e.data;
      if (typeof msg === "string")
        try {
          msg = JSON.parse(msg);
        } catch {
          return;
        }
      if (!msg) return;
      const event = vk ? msg.event : msg.type?.replace("player:", ""),
        data = vk ? msg : msg.data;
      const b = info.current;
      if (event === "inited" || event === "ready") {
        b.ready = true;
        volume();
        update();
        return;
      }
      if (event === "error") {
        fail(true);
        return;
      }
      if (Number.isFinite(data?.time)) b.pos = data.time;
      if (event === "currentTime" && Number.isFinite(data?.currentTime))
        b.pos = data.currentTime;
      const action =
        event === "playComplete"
          ? "ended"
          : event === "changeState"
            ? data?.state
            : event;
      if (
        [
          "started",
          "resumed",
          "playing",
          "paused",
          "ended",
          "stopped",
          "seeked",
        ].includes(action)
      ) {
        if (action !== "seeked")
          b.playing = ["started", "resumed", "playing"].includes(action);
        setRunning(b.playing);
        if (b.playing && action !== "seeked")
          window.dispatchEvent(new Event("kino-video-playing"));
        if (host && action === "ended") {
          finish();
          return;
        }
        if (away()) return;
        if (!host) {
          if (Date.now() > b.ignore) update();
          return;
        }
        if (
          Date.now() > b.ignore &&
          (action === "seeked" || b.playing !== !!latest.current.playing)
        )
          control(action === "ended" ? 0 : b.pos, b.playing);
      }
    }
    const timer = host
      ? undefined
      : setInterval(() => {
          if (
            !away() &&
            Date.now() > info.current.ignore &&
            info.current.playing !== !!latest.current.playing
          )
            update();
        }, 1200);
    const view = ref.current?.ownerDocument.defaultView || window;
    view.addEventListener("message", receive);
    return () => {
      clearInterval(timer);
      view.removeEventListener("message", receive);
    };
  }, []);
  const embedded = new URL(s.video);
  if (!host && !vk && !ru) {
    embedded.searchParams.set("autoplay", "1");
    embedded.searchParams.set("controls", "0");
  }
  useEffect(() => {
    if (!host) return;
    const fn = () => {
      if (vk || ru) {
        send(s.playing ? "pause" : "play");
        control(info.current.pos, !s.playing);
      }
    };
    window.addEventListener("kino-toggle", fn);
    return () => window.removeEventListener("kino-toggle", fn);
  });
  return (
    <div className="screen">
      <iframe
        key={attempt}
        tabIndex={host ? 0 : -1}
        style={host ? {} : { pointerEvents: "none" }}
        ref={ref}
        title={source(s.video)}
        src={embedded.href}
        allowFullScreen={host}
        allow="autoplay; fullscreen; picture-in-picture; encrypted-media"
        onLoad={() => {
          if (vk) send("init");
        }}
      />
      {!host && (
        <div className="watchOnly" onContextMenu={(e) => e.preventDefault()}>
          {(vk || ru) && !!s.playing && !running && (
            <button onClick={() => send("play")}>
              {tr("Подключиться к просмотру")}
            </button>
          )}
        </div>
      )}
      {problem && (
        <div className="error">
          {tr("Источник не разрешил воспроизведение. Выберите другое видео.")}
          <button
            className="new"
            onClick={() => {
              fail(false);
              info.current.ready = false;
              reload((n) => n + 1);
            }}
          >
            {tr("Повторить")}
          </button>
        </div>
      )}
    </div>
  );
}
