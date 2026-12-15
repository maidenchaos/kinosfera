"use client";
import { useState } from "react";
import { History, Play, Trash2, X } from "lucide-react";
import { source } from "./sources";
import { language } from "./locale";
const key = "kino-watch-history";
type Row = { video: string; title: string; time: number };
function read(): Row[] {
  try {
    const data = JSON.parse(localStorage.getItem(key) || "[]");
    return Array.isArray(data) ? data : [];
  } catch {
    return [];
  }
}
function store(data: Row[]) {
  try {
    localStorage.setItem(key, JSON.stringify(data));
  } catch {}
}
export function remember(video: string, title: string) {
  if (
    !video ||
    video.startsWith("https://screen.invalid/") ||
    !/^([\w-]{11}|https:\/\/|\/trailer)/.test(video)
  )
    return;
  store(
    [
      { video, title, time: Date.now() },
      ...read().filter((x) => x.video !== video),
    ].slice(0, 100),
  );
}
export function WatchHistory({ choose, search }: any) {
  const [rows, set] = useState(read),
    en = language() === "en";
  const list = rows.filter((x) =>
    (x.title + " " + source(x.video))
      .toLowerCase()
      .includes(search.trim().toLowerCase()),
  );
  function update(next: Row[]) {
    store(next);
    set(next);
  }
  return (
    <section className="watchLog">
      <div className="groupTitle">
        <span>
          <History size={17} />
          {en ? "Watch history" : "История просмотра"}
        </span>
        {!!rows.length && (
          <button
            onClick={() => {
              if (
                confirm(
                  en
                    ? "Clear watch history on this device?"
                    : "Очистить историю просмотра на этом устройстве?",
                )
              )
                update([]);
            }}
          >
            <Trash2 size={16} /> {en ? "Clear" : "Очистить"}
          </button>
        )}
      </div>
      {!list.length && (
        <div className="quiet">
          {rows.length
            ? en
              ? "No matches"
              : "Ничего не найдено"
            : en
              ? "Videos watched on this device will appear here."
              : "Здесь появятся видео, просмотренные на этом устройстве."}
        </div>
      )}
      {list.map((x) => (
        <div key={x.video}>
          <button onClick={() => choose([x.video, x.title])}>
            {source(x.video) === "YouTube" ? (
              <img
                src={"https://i.ytimg.com/vi/" + x.video + "/mqdefault.jpg"}
                alt=""
              />
            ) : (
              <b>
                <Play size={19} />
              </b>
            )}
            <span>
              {x.title}
              <small>
                {source(x.video)} ·{" "}
                {new Date(x.time).toLocaleString(en ? "en-US" : "ru-RU", {
                  dateStyle: "short",
                  timeStyle: "short",
                })}
              </small>
            </span>
          </button>
          <button
            aria-label={(en ? "Remove " : "Удалить ") + x.title}
            onClick={() => update(rows.filter((r) => r !== x))}
          >
            <X size={17} />
          </button>
        </div>
      ))}
    </section>
  );
}
