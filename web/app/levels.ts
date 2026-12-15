import { useEffect, useState } from "react";
export function useLevel(key: string, max: number) {
  const [level, set] = useState<number | null>(null);
  useEffect(() => {
    try {
      const raw = localStorage.getItem(key);
      if (raw !== null && raw !== "" && Number.isFinite(+raw))
        set(Math.min(max, Math.max(0, +raw)));
    } catch {}
  }, [key, max]);
  function change(n: number) {
    const value = Math.min(max, Math.max(0, n));
    set(value);
    try {
      localStorage.setItem(key, String(value));
    } catch {}
  }
  return [level, change] as const;
}
