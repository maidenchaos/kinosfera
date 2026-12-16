"use client";

import {tr} from './locale'
import { useEffect, useState, type ReactNode } from "react";
import { createPortal } from "react-dom";

export default function DesktopPip({ children }: { children: ReactNode }) {
  const [pip, setPip] = useState<Window | null>(null);
  useEffect(() => {
    let current: Window | null = null,
      disposed = false,
      busy = false;
    async function open() {
      if (current && !current.closed) {
        current.close();
        return;
      }
      if (busy) return;
      busy = true;
      try {
        const win: Window = await (
          window as any
        ).documentPictureInPicture.requestWindow({ width: 512, height: 288 });
        if (disposed || win.closed) {
          win.close();
          return;
        }
        current = win;
        const doc = win.document;
        doc.title = "Maidensoul";
        const style = doc.createElement("style");
        style.textContent = `
 body{margin:0;background:#000;color:white;font:14px system-ui}
 .screen,.movie,video,iframe{position:absolute;inset:0;width:100%;height:100%;border:0;object-fit:contain}
 .status,.shade,.controls,.poster{display:none}
 .big,.watchOnly,.error{position:absolute;inset:0;display:grid;place-items:center}
 button{background:#242036;color:white;border:0;border-radius:20px;padding:12px;cursor:pointer}
 .big{margin:auto;width:64px;height:64px}
 `;
        doc.head.appendChild(style);
        win.addEventListener(
          "pagehide",
          () => {
            if (current !== win || disposed) return;
            current = null;
            setPip(null);
          },
          { once: true },
        );
        setPip(win);
      } catch {
        current?.close();
        window.dispatchEvent(new Event("pipfailed"));
      } finally {
        busy = false;
      }
    }
    window.addEventListener("kino-desktop", open);
    return () => {
      disposed = true;
      window.removeEventListener("kino-desktop", open);
      current?.close();
    };
  }, []);
  if (!pip || pip.closed) return <>{children}</>;
  return (
    <>
      <div className="screen" style={{ display: "grid", placeItems: "center" }}>
        <button className="primary" onClick={() => pip.close()}>
          {tr("Вернуть видео во вкладку ")}</button>
      </div>
      {createPortal(children, pip.document.body)}
    </>
  );
}
