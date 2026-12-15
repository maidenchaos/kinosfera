"use client";

import {tr} from './locale'
import { useEffect, useRef } from "react";
export function Hold({ member, name, manage, children }: any) {
  const timer = useRef<any>(null),
    start = useRef([0, 0]);
  function cancel() {
    clearTimeout(timer.current);
  }
  useEffect(() => cancel, [member]);
  if (!member || !manage) return children;
  function activate() {
    cancel();
    manage(member);
  }
  return (
    <span
      className="holdFace"
      role="button"
      tabIndex={0}
      aria-label={tr("Управление · ") + name}
      title={tr("Удерживайте для управления")}
      onPointerDown={(e) => {
        if (e.button !== 0) return;
        cancel();
        start.current = [e.clientX, e.clientY];
        e.currentTarget.setPointerCapture(e.pointerId);
        timer.current = setTimeout(activate, 480);
      }}
      onPointerMove={(e) => {
        if (
          Math.hypot(
            e.clientX - start.current[0],
            e.clientY - start.current[1],
          ) > 9
        )
          cancel();
      }}
      onPointerUp={cancel}
      onPointerCancel={cancel}
      onLostPointerCapture={cancel}
      onContextMenu={(e) => {
        e.preventDefault();
        activate();
      }}
      onKeyDown={(e) => {
        if (e.key === "Enter" || e.key === " ") {
          e.preventDefault();
          activate();
        }
      }}
    >
      {children}
    </span>
  );
}
