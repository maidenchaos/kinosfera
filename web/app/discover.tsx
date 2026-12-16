"use client";

import { tr } from "./locale";
import { useEffect, useMemo, useState } from "react";
import movies from "./movies.json";
import extras from "./mosfilm.json";
import Cinema from "./cinema";
import { source, searchService, normalizeVideo } from "./sources";
import {
  Search,
  Play,
  Link2,
  Clock3,
  Home,
  ExternalLink,
  X,
} from "lucide-react";
const clean = (s: string) =>
  s
    .toLowerCase()
    .replaceAll("ё", "е")
    .replace(/[^а-яa-z0-9]/g, "");
const theatres = ["Кинопоиск", "Иви", "Okko", "Wink"];
const streams = [
  "YouTube",
  "VK Видео",
  "RUTUBE",
  "Dailymotion",
  "Internet Archive",
];
const providerOf = (x: string[]) =>
  x[0].startsWith("/") ? "Maidensoul" : source(x[0]);
const clock = (n: number) =>
  Math.floor(n / 60) + ":" + String(n % 60).padStart(2, "0");
function thumb(row: string[]) {
  const id = row[0];
  if (!id.startsWith("http") && !id.startsWith("/"))
    return "https://i.ytimg.com/vi/" + id + "/mqdefault.jpg";
  return row[4] || "/charge.jpg";
}
function mix(rows: string[][]) {
  const groups = new Map<string, string[][]>();
  for (const row of rows) {
    const name = providerOf(row);
    if (!groups.has(name)) groups.set(name, []);
    groups.get(name)!.push(row);
  }
  const all: string[][] = [];
  for (let i = 0; all.length < rows.length; i++)
    for (const g of groups.values()) if (g[i]) all.push(g[i]);
  return all;
}
export default function Discover({
  choose,
  films,
  initial = "",
  only = "",
  open,
}: any) {
  const [page, setPage] = useState(0);
  const [end, setEnd] = useState(false);
  const [provider, filter] = useState(only || "Все"),
    [q, type] = useState(initial),
    [limit, more] = useState(18),
    [remote, show] = useState<string[][]>([]),
    [busy, wait] = useState(false),
    [android, native] = useState(false),
    [arch, archive] = useState<string[][]>([]),
    [history, past] = useState<string[][]>([]),
    [recent, toggle] = useState(false),
    [tag, mark] = useState("Все"),
    [err, fail] = useState("");
  const channel = ["YouTube", "VK Видео"].includes(only),
    vk = only === "VK Видео",
    cinema = theatres.includes(provider);
  useEffect(() => {
    native(navigator.userAgent.includes("Kinosfera/"));
    try {
      past(JSON.parse(localStorage.getItem("kino-watch-list") || "[]"));
    } catch {}
  }, []);
  useEffect(() => {
    if (
      channel ||
      cinema ||
      arch.length ||
      (!q && provider !== "Internet Archive")
    )
      return;
    let active = true;
    fetch("/archive.json")
      .then((r) => r.json())
      .then((data: any) => {
        if (active) archive(data);
      })
      .catch(() => {});
    return () => {
      active = false;
    };
  }, [!!q, provider, cinema]);
  useEffect(() => {
    if (!vk || !page) {
      show([]);
      more(18);
      setEnd(false);
    }
    fail("");
    const term = q.trim() || (vk ? (tag === "Все" ? "видео" : tag) : "");
    if (cinema || recent || !term || q.startsWith("https://")) {
      wait(false);
      return;
    }
    const controller = new AbortController();
    wait(true);
    const timer = setTimeout(async () => {
      const routes =
        vk || provider === "VK Видео"
          ? ["vk"]
          : only === "YouTube"
            ? ["find"]
            : only
              ? ["web"]
              : ["find", "web"];
      await Promise.all(
        routes.map(async (route) => {
          try {
            const res = await fetch(
              "/" +
                (route === "vk" ? "find" : route) +
                "?q=" +
                encodeURIComponent(term) +
                (route === "vk" ? "&platform=vk&page=" + page : ""),
              { signal: controller.signal },
            );
            if (!res.ok) {
              if (vk) setEnd(true);
              return;
            }
            const data = (await res.json()) as string[][];
            if (!controller.signal.aborted) {
              if (vk)
                setEnd(
                  !data.some((row) => !remote.some((old) => old[0] === row[0])),
                );
              show((prev) => [...prev, ...data]);
            }
          } catch {}
        }),
      );
      if (!controller.signal.aborted) wait(false);
    }, 480);
    return () => {
      clearTimeout(timer);
      controller.abort();
    };
  }, [q, only, cinema, recent, page, vk ? tag : "", provider]);
  const rows = useMemo(() => {
    if (cinema) return [];
    const n = clean(q);
    const shorts = films.map(
      ([id, title, cover, duration, year, english]: any) => [
        id,
        title,
        "Blender Studio",
        clock(duration),
        "/" + cover + ".jpg",
        english,
        String(year),
      ],
    );
    const library = [...shorts, ...movies, ...extras];
    const match = (row: string[]) =>
      !n || clean(row.slice(1).join(" ")).includes(n);
    const matches = library.filter(match);
    const list = recent
      ? history.filter(match)
      : vk
        ? remote
        : [...matches, ...remote];
    if (!recent && (n || provider === "Internet Archive") && !channel)
      for (const [id, title, year] of arch) {
        if (n && !clean(title + " " + year).includes(n)) continue;
        list.push([
          "https://archive.org/embed/" + id,
          title,
          "Internet Archive",
          "",
          "https://archive.org/services/img/" + id,
          year,
        ]);
      }
    const seen = new Set<string>();
    const unique = list.filter((x) => {
      if (seen.has(x[0]) || (provider !== "Все" && providerOf(x) !== provider))
        return false;
      if (
        !vk &&
        tag !== "Все" &&
        !(tag === "Мосфильм"
          ? x[2].includes("Мосфильм") || vk
          : tag === "Мультфильмы"
            ? x[2] === "Blender Studio"
            : tag === "Больше часа"
              ? x[3].split(":").length === 3
              : clean(x.join(" ")).includes(clean(tag).slice(0, -1)))
      )
        return false;
      seen.add(x[0]);
      return true;
    });
    return provider === "Все" ? mix(unique) : unique;
  }, [q, arch, history, recent, provider, tag, remote, cinema]);
  function add(row: string[]) {
    try {
      localStorage.setItem(
        "kino-watch-list",
        JSON.stringify(
          [row, ...history.filter((x) => x[0] !== row[0])].slice(0, 40),
        ),
      );
    } catch {}
    choose([row[0], row[1].slice(0, 100)]);
  }
  function act() {
    if (q.trim().startsWith("https://")) {
      try {
        const id = normalizeVideo(q);
        if (!streams.includes(source(id))) throw Error();
        add([id, source(id), source(id), ""]);
      } catch {
        fail("Ссылка не распознана. Выберите конкретный ролик.");
      }
    } else if (vk) {
      toggle(false);
      mark("Все");
    } else if (channel && q.trim()) searchService(only, q);
  }
  const tags = vk
    ? [
        "Все",
        "Музыка",
        "Игры",
        "Спорт",
        "Блоги",
        "Юмор",
        "Наука",
        "Новости",
        "Путешествия",
        "Технологии",
        "Клипы",
        "Фильмы",
      ]
    : ["Все", "Мосфильм", "Мультфильмы", "Больше часа"];
  return (
    <div className={"discover " + (channel ? "feed" : "")}>
      <form
        className="omni"
        onSubmit={(e) => {
          e.preventDefault();
          act();
        }}
      >
        <label className="lookup">
          <Search size={20} />
          <input
            maxLength={1024}
            placeholder={
              channel
                ? tr("Поиск в ") + only + tr(" или ссылка")
                : tr("Фильм, режиссёр или год")
            }
            value={q}
            onChange={(e) => {
              setPage(0);
              type(e.target.value);
              toggle(false);
              mark("Все");
            }}
          />
          {q && (
            <button
              type="button"
              aria-label={tr("Очистить запрос")}
              onClick={() => type("")}
            >
              <X size={17} />
            </button>
          )}
        </label>
        {channel ? (
          <button
            aria-label={tr("Искать в ") + only}
            type="submit"
            className="findbtn"
            disabled={!q.trim()}
          >
            <Search size={21} />
          </button>
        ) : (
          <button
            type="button"
            className="googleAction"
            onClick={() =>
              q.trim() ? searchService("Google", q) : open("Google")
            }
          >
            <span>G</span>Google
          </button>
        )}
      </form>
      {channel ? (
        <>
          <div className="chips">
            {tags.map((t) => (
              <button
                key={t}
                className={tag === t && !recent ? "chosen" : ""}
                onClick={() => {
                  if (vk) {
                    setPage(0);
                    type("");
                  }
                  mark(t);
                  toggle(false);
                  more(18);
                }}
              >
                {tr(t)}
              </button>
            ))}
          </div>
          <div className="feedmeta">
            <span>
              {recent
                ? tr("История")
                : q
                  ? tr("Результаты")
                  : vk
                    ? tr(tag)
                    : tr("Рекомендации")}
            </span>
            <button
              onClick={() =>
                android && !q && (!vk || tag === "Все")
                  ? location.assign(vk ? "/pick-vk" : "/pick-youtube")
                  : searchService(only, q || (vk && tag !== "Все" ? tag : ""))
              }
            >
              {q ? tr("Больше на ") : tr("Открыть ")}
              {only}
              <ExternalLink size={15} />
            </button>
          </div>
        </>
      ) : (
        !only && (
          <div className="chips filters">
            {["Все", ...streams, ...theatres].map((t) => (
              <button
                key={t}
                className={provider === t ? "chosen" : ""}
                onClick={() => {
                  filter(t);
                  more(18);
                }}
              >
                {tr(t)}
              </button>
            ))}
          </div>
        )
      )}
      {cinema ? (
        <Cinema key={provider} termFromParent={q} platform={provider} />
      ) : (
        <>
          {!channel && !q && !only && (
            <p className="cataloghint">
              {tr(
                "Выберите площадку или введите название для поиска по нескольким источникам. Кинотеатры открываются отдельно от общего плеера.",
              )}
            </p>
          )}
          {vk && !recent && (
            <button
              className="new"
              onClick={() =>
                android && !q
                  ? location.assign("/pick-vk")
                  : searchService(only, q)
              }
            >
              {tr("Весь каталог VK Видео")} <ExternalLink size={16} />
            </button>
          )}
          {busy && <div className="progressline" />}
          {err && <p>{tr(err)}</p>}
          {vk && !rows.length && !busy && !recent ? (
            <p>
              {tr(
                "Откройте каталог VK для поиска по всем доступным вам видео или вставьте ссылку на ролик.",
              )}
            </p>
          ) : (
            !rows.length &&
            !busy && (
              <p>
                {recent
                  ? tr("Здесь появятся выбранные видео.")
                  : q.startsWith("https://")
                    ? tr("Нажмите кнопку поиска, чтобы добавить видео.")
                    : channel
                      ? tr("В подборке нет совпадений. Попробуйте поиск на ") +
                        only +
                        "."
                      : q
                        ? tr(
                            "Совпадений нет. Попробуйте Google или выберите другой источник.",
                          )
                        : tr("Введите название фильма для поиска.")}
              </p>
            )
          )}
          <div className="grid">
            {rows.slice(0, limit).map((row) => {
              const [id, title, owner, duration] = row;
              const label = channel ? owner : providerOf(row);
              return (
                <button key={id} className="card" onClick={() => add(row)}>
                  <div>
                    {vk && !row[4] ? (
                      <span
                        aria-hidden="true"
                        style={{
                          position: "absolute",
                          inset: 0,
                          display: "grid",
                          placeItems: "center",
                          fontSize: 66,
                          color: "#ffffff22",
                          background: "linear-gradient(130deg,#1670c5,#273054)",
                        }}
                      >
                        VK
                      </span>
                    ) : (
                      <img
                        loading="lazy"
                        src={thumb(row)}
                        alt=""
                        onError={(e) => {
                          if (!e.currentTarget.src.endsWith("/charge.jpg"))
                            e.currentTarget.src = "/charge.jpg";
                        }}
                      />
                    )}
                    <Play fill="white" />
                    {duration && <span>{duration}</span>}
                  </div>
                  <section>
                    {channel && <i>{label.slice(0, 1).toUpperCase()}</i>}
                    <div>
                      <strong>{title}</strong>
                      <small>
                        {tr(label)}
                        {!channel && label === "YouTube" ? " · " + owner : ""}
                        {(vk || label === "Internet Archive") && row[5]
                          ? " · " + row[5]
                          : ""}
                      </small>
                    </div>
                  </section>
                </button>
              );
            })}
          </div>
          {vk &&
            !recent &&
            !busy &&
            !end &&
            rows.length <= limit &&
            !q.startsWith("https://") && (
              <button className="new" onClick={() => setPage((p) => p + 1)}>
                {tr("Показать ещё")} · VK
              </button>
            )}
          {rows.length > limit && (
            <button className="new" onClick={() => more(limit + 24)}>
              {tr("Показать ещё")}
            </button>
          )}
          {channel ? (
            <footer>
              <button
                className={!recent ? "active" : ""}
                onClick={() => {
                  setPage(0);
                  type("");
                  toggle(false);
                  mark("Все");
                }}
              >
                <Home size={21} />
                {tr("Главная")}
              </button>
              <button onClick={() => open("По ссылке")}>
                <Link2 size={21} />
                {tr("По ссылке")}
              </button>
              <button
                className={recent ? "active" : ""}
                onClick={() => {
                  setPage(0);
                  type("");
                  mark("Все");
                  toggle(true);
                }}
              >
                <Clock3 size={21} />
                {tr("История")}
              </button>
            </footer>
          ) : (
            <small>
              {tr("Открытые фильмы · ")}
              <a
                target="_blank"
                rel="noopener"
                href="https://studio.blender.org/films/"
              >
                Blender Studio
              </a>{" "}
              ·{" "}
              <a
                target="_blank"
                rel="noopener"
                href="https://creativecommons.org/licenses/by/4.0/"
              >
                CC BY
              </a>
            </small>
          )}
        </>
      )}
    </div>
  );
}
