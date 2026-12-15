"use client";
import { useEffect, useState } from "react";
import { Search, Radio, ArrowUpRight, X } from "lucide-react";
import { liveUrl } from "./sources";
import { language } from "./locale";

const picks: Record<string, string[]> = {
  Twitch: [
    "bratishkinoff",
    "buster",
    "silvername",
    "gamesdonequick",
    "shroud",
    "esl_csgo",
    "loltyler1",
    "pokimane",
    "lirik",
    "summit1g",
    "ibai",
    "gaules",
    "kaicenat",
    "ninja",
    "xqc",
    "papich",
    "stray228",
    "recrent",
    "gwin_glade",
    "evelone192",
    "rostik999",
    "gladvalakas",
    "melharucos",
    "welovegames",
  ],
  Kick: [
    "xqc",
    "adinross",
    "trainwreckstv",
    "westcol",
    "roshtein",
    "s1mple",
    "mellstroy",
    "n3on",
    "amouranth",
    "nickmercs",
    "sneako",
    "gmhikaru",
    "asmongold",
    "elspreen",
    "arigameplays",
    "sampe",
    "ac7ionman",
    "buddha",
  ],
};
export default function Channels({ service, choose }: any) {
  const en = language() === "en",
    tw = service === "Twitch";
  const [text, type] = useState(""),
    [rows, set] = useState<string[]>([]),
    [busy, wait] = useState(false);
  const q = text.trim().replace(/^@/, "").toLowerCase();
  let direct = "";
  try {
    const u = liveUrl(q, service);
    if (u.includes(tw ? "twitch.tv/" : "kick.com/"))
      direct = u.split("/").pop()!;
  } catch {}
  useEffect(() => {
    set([]);
    wait(false);
    if (q.length < 2 || q.includes("/")) return;
    const ac = new AbortController();
    wait(true);
    const timer = setTimeout(
      () =>
        fetch("/find?platform=" + service + "&q=" + encodeURIComponent(q), {
          signal: ac.signal,
        })
          .then((r) => r.json())
          .then((data: any) => {
            if (!ac.signal.aborted && Array.isArray(data)) set(data);
          })
          .catch(() => {})
          .finally(() => {
            if (!ac.signal.aborted) wait(false);
          }),
      380,
    );
    return () => {
      clearTimeout(timer);
      ac.abort();
    };
  }, [q, service]);
  const names = [
    ...new Set([...rows, ...picks[service].filter((n) => n.includes(q))]),
  ].slice(0, 20);
  function pick(name: string) {
    choose([liveUrl(name, service), service + " · " + name]);
  }
  return (
    <section className={"channelBox " + (tw ? "twitchBox" : "")}>
      <form
        onSubmit={(e) => {
          e.preventDefault();
          if (direct || names.length) pick(direct || names[0]);
        }}
      >
        <Search size={20} />
        <input
          name="channel"
          autoComplete="off"
          maxLength={100}
          value={text}
          onChange={(e) => type(e.target.value)}
          placeholder={
            en ? "Search channels or paste a link" : "Поиск каналов или ссылка"
          }
        />
        {text && (
          <button
            type="button"
            aria-label={en ? "Clear" : "Очистить"}
            onClick={() => type("")}
          >
            <X size={18} />
          </button>
        )}
      </form>
      {direct && !names.includes(direct) && (
        <button className="exactChannel" onClick={() => pick(direct)}>
          <ArrowUpRight size={17} />
          {en ? "Open directly" : "Открыть по имени"} @{direct}
        </button>
      )}
      <small aria-live="polite">
        {busy
          ? en
            ? "Searching…"
            : "Ищу каналы…"
          : q
            ? rows.length
              ? en
                ? "Results"
                : "Результаты"
              : en
                ? "Local matches"
                : "Совпадения в подборке"
            : en
              ? "Suggested channels"
              : "Подборка каналов"}
      </small>
      <div>
        {names.map((n) => (
          <button key={n} onClick={() => pick(n)}>
            <b>{n.slice(0, 2).toUpperCase()}</b>
            <span>
              {n}
              <small>{service}</small>
            </span>
            <Radio size={18} />
          </button>
        ))}
      </div>
      {!busy && q && !names.length && (
        <p>
          {en
            ? "No matches. Try the exact login or a channel URL."
            : "Совпадений нет. Введите точный логин или ссылку на канал."}
        </p>
      )}
    </section>
  );
}
