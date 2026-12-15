"use client";

import {tr} from './locale'
import { useMemo } from "react";
import { RotateCcw } from "lucide-react";
import movies from "./mosfilm.json";

export function choices(s: any, films: any[]) {
  const pool = [
    ...films
      .filter((f) => f[0].length === 11)
      .map((f) => [f[0], f[1], "/" + f[2] + ".jpg"]),
    ...movies.filter((f) => f[0].length === 11).map((f) => [f[0], f[1], f[4]]),
  ];
  const seen = new Set([
    s.title.trim().toLowerCase(),
    ...movies
      .filter((f) => f[0] === s.video)
      .map((f) => f[1].trim().toLowerCase()),
  ]);
  const eligible = pool.filter((f) => {
    const name = f[1].trim().toLowerCase();
    if (f[0] === s.video || seen.has(name)) return false;
    seen.add(name);
    return true;
  });
  // Same random order for everyone in a room, including late arrivals.
  let seed = Number(s.finished) >>> 0;
  for (let i = eligible.length - 1; i > 0; i--) {
    seed = (Math.imul(seed, 1664525) + 1013904223) >>> 0;
    const j = Math.floor((seed / 4294967296) * (i + 1));
    [eligible[i], eligible[j]] = [eligible[j], eligible[i]];
  }
  return eligible.slice(0, 9);
}
export default function NextVideos({ s, host, films, control }: any) {
  const items = useMemo(
    () => choices(s, films),
    [s.finished, s.video, s.title, films],
  );
  return (
    <div className="screen nextVideos">
      <div className="nextHeader">
        <b>{tr("Что дальше?")}</b>
        {host ? (
          <button onClick={() => control(0, true)}>
            <RotateCcw size={15} />
            {tr("Повторить ")}</button>
        ) : (
          <small>{tr("Выбирает владелец")}</small>
        )}
      </div>
      <div className="nextGrid">
        {items.map(([id, title, cover]) => (
          <button
            key={id}
            disabled={!host}
            title={title}
            onClick={() => control(0, true, id, title)}
          >
            <img alt="" src={cover} />
            <span>{title}</span>
          </button>
        ))}
      </div>
    </div>
  );
}
