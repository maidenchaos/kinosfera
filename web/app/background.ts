import { useEffect } from "react";
export function away() {
  return (
    (document.hidden && !(window as any).documentPictureInPicture?.window) ||
    document.documentElement.classList.contains("mini")
  );
}
export function useReturn(restore: () => void) {
  useEffect(() => {
    let timer: number;
    function visible() {
      clearTimeout(timer);
      if (!away())
        timer = window.setTimeout(() => {
          if (!away()) restore();
        }, 160);
    }
    const events = ["kino-resume", "kino-front", "kino-pip", "pageshow"];
    events.forEach((name) => window.addEventListener(name, visible));
    document.addEventListener("visibilitychange", visible);
    return () => {
      clearTimeout(timer);
      events.forEach((name) => window.removeEventListener(name, visible));
      document.removeEventListener("visibilitychange", visible);
    };
  }, []);
}
