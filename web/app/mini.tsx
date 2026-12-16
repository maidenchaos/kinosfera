"use client";

import { createPortal } from "react-dom";
import { tr } from "./locale";
import { useEffect, useState } from "react";
import { PictureInPicture2, Maximize, X } from "lucide-react";
export default function Mini({ s, host }: any) {
  const [hint, say] = useState(""),
    [float, dock] = useState(false),
    [full, expand] = useState(false);
  const screen = () => document.querySelector<HTMLElement>(".screen");
  function fullscreen() {
    const el = screen();
    if (!el) return;
    if (document.fullscreenElement) {
      document.exitFullscreen();
      return;
    }
    if (full) {
      expand(false);
      return;
    }
    dock(false);
    if (el.requestFullscreen) el.requestFullscreen().catch(() => expand(true));
    else expand(true);
  }
  useEffect(() => {
    const el = screen();
    el?.classList.toggle("floating", float);
    el?.classList.toggle("maxed", full);
    const exit = () => {
      expand(false);
      dock(false);
    };
    function key(e: KeyboardEvent) {
      if (e.key === "Escape") exit();
    }
    window.addEventListener("keydown", key);
    return () => {
      el?.classList.remove("maxed", "floating");
      window.removeEventListener("keydown", key);
    };
  }, [float, full]);
  useEffect(() => {
    const w = window as any,
      d = document as any,
      android = /Kinosfera\/(?:[4-9]|[1-9]\d+)/.test(navigator.userAgent);
    const signal = () =>
      w.kinoPort?.postMessage(s.playing ? "playing" : "paused");
    document.title = (s.playing ? "▶ " : "") + s.title + " · Maidensoul";
    signal();
    function fallback() {
      dock(true);
      expand(false);
      say(
        android
          ? "Окно поверх приложений недоступно. Проверьте разрешение в Android."
          : "Доступно мини-окно внутри страницы. Для системного окна нужен поддерживаемый браузер.",
      );
    }
    async function enter() {
      try {
        if (android) {
          if (w.kinoPort) w.kinoPort.postMessage("pip");
          else location.assign("/enter-pip");
          return;
        }
        if (w.documentPictureInPicture?.window) {
          w.documentPictureInPicture.window.close();
          return;
        }
        if (/Kinosfera\/[23]/.test(navigator.userAgent)) {
          document.title = "▣ Maidensoul";
          return;
        }
        const video: any = screen()?.querySelector("video");
        if (d.pictureInPictureElement) {
          await d.exitPictureInPicture();
          return;
        }
        if (
          host &&
          video &&
          d.pictureInPictureEnabled &&
          video.requestPictureInPicture
        ) {
          await video.requestPictureInPicture();
          return;
        }
        if (host && video?.webkitSetPresentationMode) {
          video.webkitSetPresentationMode("picture-in-picture");
          return;
        }
        const original = screen()?.querySelector("iframe");
        if ((original || video) && w.documentPictureInPicture?.requestWindow) {
          dock(false);
          expand(false);
          w.dispatchEvent(new Event("kino-desktop"));
          return;
        }
        if (!original && !video) {
          say("Сначала запустите видео");
          return;
        }
        fallback();
      } catch {
        fallback();
      }
    }
    w.addEventListener("kino-ready", signal);
    w.addEventListener("kino-mini", enter);
    w.addEventListener("pipfailed", fallback);
    const session: any = navigator.mediaSession;
    if (!android && session)
      try {
        session.setActionHandler(
          "enterpictureinpicture",
          s.playing ? enter : null,
        );
      } catch {}
    const hide = () => {
      const v: any = screen()?.querySelector("video");
      if (
        host &&
        !android &&
        s.playing &&
        document.hidden &&
        v &&
        !v.paused &&
        !d.pictureInPictureElement &&
        v.requestPictureInPicture
      )
        v.requestPictureInPicture().catch(() => {});
    };
    document.addEventListener("visibilitychange", hide);
    return () => {
      document.removeEventListener("visibilitychange", hide);
      w.removeEventListener("kino-mini", enter);
      w.removeEventListener("kino-ready", signal);
      w.removeEventListener("pipfailed", fallback);
      if (session)
        try {
          session.setActionHandler("enterpictureinpicture", null);
        } catch {}
    };
  }, [s.playing, s.title, host]);
  return (
    <>
      <button
        className="pipbtn"
        title={tr("Картинка в картинке")}
        aria-label={tr("Картинка в картинке")}
        onClick={() => {
          say("");
          window.dispatchEvent(new Event("kino-mini"));
        }}
      >
        <PictureInPicture2 size={21} />
      </button>
      <button
        className="pipbtn zoom"
        title={tr("На весь экран")}
        aria-label={tr("На весь экран")}
        onClick={fullscreen}
      >
        <Maximize size={20} />
      </button>
      {(float || full) &&
        createPortal(
          <button
            className={"undock " + (float ? "corner" : "")}
            onClick={() => {
              dock(false);
              expand(false);
              say("");
            }}
            aria-label={tr("Вернуть плеер")}
          >
            <X />
          </button>,
          document.body,
        )}
      {hint &&
        createPortal(
          <div className="toast" onClick={() => say("")}>
            {tr(hint)} ×{" "}
            {float &&
              /Kinosfera\/(?:[4-9]|[1-9]\d+)/.test(navigator.userAgent) && (
                <button onClick={() => location.assign("/pip-settings")}>
                  {tr("Настройки")}
                </button>
              )}
          </div>,
          document.body,
        )}
    </>
  );
}
