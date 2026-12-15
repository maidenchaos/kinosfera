"use client";

import {tr} from './locale'
import { Hold } from "./hold";
import { OwnerBadge } from "./ownerBadge";
import { useEffect, useState } from "react";
import { X, Upload } from "lucide-react";
const labels = [
  "Ахаха",
  "Люблю",
  "Вау",
  "Кино",
  "Привет",
  "Грусть",
  "Жуть",
  "Ура",
  "Спать",
  "Супер",
  "Злюсь",
  "Ещё",
];
const gif = (index: number) =>
  "data:image/svg+xml;charset=utf-8," +
  encodeURIComponent(
    '<svg xmlns="http://www.w3.org/2000/svg" width="160" height="128"><text x="80" y="75" font-size="26" text-anchor="middle" fill="#ae9aff">' +
      labels[index] +
      '<animate attributeName="y" values="75;60;75" dur="1s" repeatCount="indefinite"/></text></svg>',
  );
function useMedia(session: any, key?: string) {
  const [src, set] = useState("");
  useEffect(() => {
    let alive = true;
    set("");
    if (!key) return;
    const cache: Map<string, Promise<string>> = (session.media ??= new Map());
    if (!cache.has(key)) {
      const { room, uid, name, owner } = session;
      const task = fetch("/api", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          room,
          uid,
          name,
          owner,
          pass: session.pass,
          presence: session.presence,
          action: "chatMedia",
          target: key,
        }),
      })
        .then((r) => r.json())
        .then((d: any) => d.data || "")
        .catch(() => {
          cache.delete(key);
          return "";
        });
      if (cache.size >= 40) cache.delete(cache.keys().next().value!);
      cache.set(key, task);
    }
    cache.get(key)!.then((v) => {
      if (alive) set(v);
    });
    return () => {
      alive = false;
    };
  }, [session, key]);
  return src;
}
export function Bubble({ m, session, photo, manage }: any) {
  const mine = !!m.mine;
  const pic = useMedia(session, mine ? undefined : m.revision);
  const builtIn = m.gif != null && /^([0-9]|1[01])$/.test(m.gif);
  const file = useMedia(session, builtIn ? undefined : m.gif);
  const avatar = mine ? photo : pic;
  const url = builtIn ? gif(Number(m.gif)) : file;
  return (
    <div
      data-message={m.id}
      className={"msg bubbleRow" + (mine ? " mine" : "")}
    >
      <Hold member={m.member} name={m.name} manage={!mine && manage}>
        <span className="portrait" title={m.name}>
          {avatar ? (
            <img src={avatar} alt={m.name} />
          ) : (
            m.name.slice(0, 1).toUpperCase()
          )}
        </span>
      </Hold>
      <section className="bubble">
        <span className="stamp">
          {!!m.isHost && <OwnerBadge />}
          <strong>{mine ? tr("Вы") : m.name}</strong>
          <time>
            {String(m.id).startsWith("local-")?"… ":null}{new Date(m.sent).toLocaleTimeString("ru", {
              hour: "2-digit",
              minute: "2-digit",
            })}
          </time>
        </span>
        {m.gif != null ? (
          <span className="gifFrame">
            {url ? (
              <img alt={builtIn ? labels[Number(m.gif)] : "GIF"} src={url} />
            ) : (
              "GIF…"
            )}
          </span>
        ) : (
          <span dir="auto" className="words">
            {m.body}
          </span>
        )}
      </section>
    </div>
  );
}
export function GifTray({ send, close, toast }: any) {
  function upload(file?: File) {
    if (!file) return;
    if (file.size > 1048576 || file.type !== "image/gif") {
      toast("Выберите GIF до 1 МБ");
      return;
    }
    const reader = new FileReader();
    reader.onload = () => send({ file: reader.result });
    reader.onerror = () => toast("Не удалось прочитать GIF");
    reader.readAsDataURL(file);
  }
  return (
    <div
      className="gifTray"
      onMouseDown={(e) => {
        if ((e.target as Element).closest("button")) e.preventDefault();
      }}
    >
      <div className="gifGrid">
        <label>
          <Upload size={19} />
          {tr("Свой GIF")}<small>{tr("до 1 МБ")}</small>
          <input
            type="file"
            accept="image/gif"
            hidden
            onChange={(e) => upload(e.target.files?.[0])}
          />
        </label>
        {labels.map((label, i) => (
          <button
            key={i}
            aria-label={tr("Отправить GIF «") + tr(label) + "»"}
            onClick={() => send({ gif: i })}
          >
            <img src={gif(i)} alt={tr(label)} />
          </button>
        ))}
      </div>
      <button className="gifClose" aria-label={tr("Закрыть GIF")} onClick={close}>
        <X size={17} />
      </button>
    </div>
  );
}

export function RosterAvatar({ u, session, manage }: any) {
  const pic = useMedia(session, u.revision);
  return (
    <Hold member={u.member} name={u.name} manage={manage}>
      <span className="portrait">
        {pic ? <img alt="" src={pic} /> : u.name.slice(0, 1).toUpperCase()}
      </span>
    </Hold>
  );
}
