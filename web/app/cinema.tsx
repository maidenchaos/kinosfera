"use client";

import {tr} from './locale'
import { useEffect, useState } from "react";
const alphabet = "абвгдеёжзийклмнопрстуфхцчшщъыьэюя";
const letters =
  "a b v g d e yo zh z i j k l m n o p r s t u f h ts ch sh sch _ yi _ e yu ya".split(
    " ",
  );
const norm = (q: string) =>
  q
    .toLowerCase()
    .replace(/[а-яё]/g, (c) => letters[alphabet.indexOf(c)])
    .replace(/[^a-z0-9]/g, "");
const picks = [
  ["Интерстеллар", "258687"],
  ["Начало", "447301"],
  ["Матрица", "301"],
  ["Дюна", "409424"],
  ["Один дома", "8124"],
  ["Зелёная миля", "435"],
  ["Криминальное чтиво", "342"],
  ["Побег из Шоушенка", "326"],
  ["Аватар", "251733"],
  ["Брат", "41519"],
];
export default function Cinema({ termFromParent, platform }: any) {
  const [url, view] = useState("");
  const [q, set] = useState(""),
    [list, save] = useState<string[]>([]),
    [kp, ids] = useState<string[][]>([]),
    [limit, more] = useState(12);
  const term = (termFromParent ?? q).trim(),
    u = encodeURIComponent(term),
    n = norm(term);
  useEffect(() => {
    fetch("/ivi.txt")
      .then((r) => r.text())
      .then((t) => save(t.split("\n").filter(Boolean)));
  }, []);
  useEffect(() => {
    let on = true;
    ids([]);
    if (/^\d{1,9}$/.test(term))
      Promise.all(
        ["film", "series"].map(async (k) => {
          const a = (
            await (await fetch("/" + k + term[0] + ".txt")).text()
          ).split("\n");
          return a
            .filter((x) => x.startsWith(term))
            .slice(0, limit)
            .map((x) => [k, x]);
        }),
      ).then((x) => {
        if (on) ids(x.flat().sort((a, b) => a[1].length - b[1].length));
      });
    return () => {
      on = false;
    };
  }, [term, limit]);
  const hits = list.filter((x) =>
    n
      ? norm(x).includes(n)
      : x === "cheburashka" ||
        x === "skazka-o-poteryannom-vremeni" ||
        x === "transformatsiya" ||
        x === "koltso-faraona",
  );
  const links = [
    [
      "Кинопоиск",
      "https://www.kinopoisk.ru/" + (u ? "index.php?kp_query=" + u : ""),
    ],
    ["Иви", "https://www.ivi.ru/" + (u ? "search/?q=" + u : "")],
    ["Okko", "https://okko.tv/" + (u ? "search/" + u : "")],
    ["Wink", "https://wink.ru/" + (u ? "search?query=" + u : "")],
  ];
  if (url)
    return (
      <>
        <button className="all" onClick={() => view("")}>
          {tr("Вернуться к поиску ")}</button>
        <p>
          {new URL(url).hostname} {tr("· Просмотр отдельно от комнаты. Если кинотеатр блокирует встроенную страницу, выберите «Фильмы». ")}</p>
        <div className="theatre">
          <iframe
            title={tr("Кинотеатр")}
            src={url}
            allow="fullscreen; encrypted-media; picture-in-picture"
            sandbox="allow-scripts allow-same-origin allow-forms allow-presentation"
          />
        </div>
      </>
    );
  return (
    <div
      onClick={(e) => {
        const link = (e.target as HTMLElement).closest("a");
        if (!link) return;
        e.preventDefault();
        if (/Kinosfera\/[3456]/.test(navigator.userAgent))
          location.assign(link.href);
        else view(link.href);
      }}
    >
      {termFromParent === undefined && (
        <input
          autoFocus
          value={q}
          placeholder={tr("Название или номер Кинопоиска")}
          onChange={(e) => {
            set(e.target.value);
            more(12);
          }}
        />
      )}
      <div className="sources">
        {links
          .filter(([t]) => !platform || t === platform)
          .map(([title, url]) => (
            <a target="_blank" rel="noopener" key={title} href={url}>
              {title}
              {platform && term ? " · " + term : ""}
            </a>
          ))}
      </div>
      <p>
        {tr("Страница кинотеатра откроется внутри Maidensoul. Возможны ограничения на встраивание и просмотр по подписке. Для синхронного просмотра выберите «Фильмы». ")}</p>
      <div className="results">
        {(!platform || platform === "Кинопоиск") &&
          picks
            .filter(
              ([t, id]) =>
                t.toLowerCase().includes(term.toLowerCase()) &&
                !kp.some((x) => x[1] === id),
            )
            .map(([t, id]) => (
              <a
                key={id}
                href={"https://www.kinopoisk.ru/film/" + id + "/"}
                target="_blank"
                rel="noopener"
              >
                <small>{tr("Кинопоиск")}</small>
                {tr(t)}
              </a>
            ))}
        {(!platform || platform === "Кинопоиск") &&
          kp.slice(0, limit).map(([k, id]) => (
            <a
              key={k + id}
              target="_blank"
              rel="noopener"
              href={"https://www.kinopoisk.ru/" + k + "/" + id + "/"}
            >
              <small>{tr("Кинопоиск")}</small>
              {k === "film" ? tr("Фильм") : tr("Сериал")} № {id}
            </a>
          ))}
        {(!platform || platform === "Иви") &&
          hits.slice(0, limit).map((x) => (
            <a
              key={x}
              target="_blank"
              rel="noopener"
              href={"https://www.ivi.ru/watch/" + x}
            >
              <small>{tr("Иви")}</small>
              {x.replaceAll("-", " ")}
            </a>
          ))}
      </div>
      {(((!platform || platform === "Иви") && hits.length > limit) ||
        ((!platform || platform === "Кинопоиск") && kp.length >= limit)) && (
        <button className="new" onClick={() => more(limit + 24)}>
          {tr("Показать ещё ")}</button>
      )}
      <p>
        {tr("Иви — поиск по адресу страницы и номеру. Кинопоиск — по номеру и названиям из подборки. Если фильма нет в списке, нажмите название кинотеатра выше. ")}</p>
    </div>
  );
}
