"use client";

import { WatchHistory } from "./History";
import { tr } from "./locale";
import Preferences from "./Preferences";
import { useState, useEffect } from "react";
import { Inbox } from "./rooms";
import { account } from "./social";
import {
  Camera,
  UserRoundPlus,
  X,
  Search,
  Users,
  Globe,
  Clock3,
  Plus,
  ChevronRight,
  Link2,
  Play,
  Clapperboard,
  Film,
  MonitorPlay,
  Radio,
  Settings,
  Images,
  UserRound,
  ChartColumn,
  Text,
  Check,
  LockKeyhole,
  History,
  Earth,
  Trash2,
  ArrowLeft,
  Popcorn,
  Compass,
} from "lucide-react";
import { source } from "./sources";
export const saved = (key: string, initial: any) => {
  try {
    return JSON.parse(localStorage.getItem("kino-" + key) || "null") ?? initial;
  } catch {
    return initial;
  }
};
export function save(key: string, value: any) {
  localStorage.setItem("kino-" + key, JSON.stringify(value));
}
export function recent(s: any, room: string) {
  const rows = saved("public-recents", []);
  save(
    "public-recents",
    [
      ...(s.listed
        ? [{ id: room, title: s.title, video: s.video, time: Date.now() }]
        : []),
      ...rows.filter((x: any) => x.id !== room),
    ].slice(0, 30),
  );
}
export function Avatar({ photo, name }: any) {
  return (
    <span className="portrait">
      {photo ? <img src={photo} alt="" /> : name.slice(0, 1).toUpperCase()}
    </span>
  );
}
function Brand() {
  return (
    <div className="ksbrand">
      <img src="/logo.svg" alt="" />
      {tr("киносфера")}
    </div>
  );
}
export function Lobby({
  open,
  films,
  name,
  photo,
  choose,
  search,
  query,
  listed,
  toggle,
}: any) {
  const [rows, load] = useState<any[]>([]),
    [tab, select] = useState("Лобби"),
    [history, past] = useState<any[]>([]),
    [failed, offline] = useState(false);
  useEffect(() => {
    account("inbox")
      .then((d) => past(d.owned || []))
      .catch(() => {});
    const poll = () =>
      fetch("/api", { cache: "no-store" })
        .then((r) => r.json())
        .then((v: any) => {
          if (!Array.isArray(v)) throw Error();
          load(v);
          offline(false);
        })
        .catch(() => offline(true));
    poll();
    const t = setInterval(poll, 7500);
    return () => clearInterval(t);
  }, []);
  const match = (s: string) =>
    s.toLowerCase().includes(search.toLowerCase().trim());
  const items = (
    tab === "Лобби"
      ? rows
      : [
          ...history,
          ...saved("public-recents", []).filter(
            (r: any) =>
              !history.some((h) => h.id === r.id) &&
              rows.some((h) => h.id === r.id),
          ),
        ]
  ).filter((x) => match(x.title));
  const list = films.filter((f: any) => match(f[1] + " " + f[5]));
  function entry(x: any) {
    const f = films.find(
      (f: any) =>
        x.video === f[0] ||
        (x.video.endsWith("/trailer.mp4") && f[0] === "/trailer.mp4"),
    );
    const poster = f
      ? "/" + f[2] + ".jpg"
      : /^[\w-]{11}$/.test(x.video)
        ? "https://i.ytimg.com/vi/" + x.video + "/mqdefault.jpg"
        : "/charge.jpg";
    return (
      <button
        className="session"
        key={x.id || x.video}
        onClick={() => (x.id ? location.assign("/?room=" + x.id) : choose(f))}
      >
        <div className="still">
          <img src={poster} alt="" />
          <b>{source(x.video)}</b>
          <Play size={21} fill="white" />
        </div>
        <div className="details">
          <strong>{x.title}</strong>
          {x.names ? (
            <div className="faces">
              {x.names.slice(0, 5).map((n: string, i: number) => (
                <span key={i} title={n}>
                  {n[0]?.toUpperCase()}
                </span>
              ))}
              {x.names.length > 5 && <em>+{x.names.length - 5}</em>}
            </div>
          ) : x.id ? (
            <small>
              <Clock3 size={15} />
              {new Date(x.time).toLocaleDateString("ru-RU")}
            </small>
          ) : (
            <small>
              <Clapperboard size={15} />
              Blender Studio · {f?.[4]}
            </small>
          )}
        </div>
        <ChevronRight size={17} />
      </button>
    );
  }
  return (
    <div className="hub">
      <div className="sky" />
      <div className="homebox">
        <div className="hubnav">
          <button
            aria-label={tr("Ваш профиль")}
            onClick={() => open("Ваш профиль")}
          >
            <Avatar name={name} photo={photo} />
          </button>
          <Brand />
          <div className="quickPrefs">
            <button
              className="friendsShortcut"
              title={tr("Друзья и заявки")}
              aria-label={tr("Друзья")}
              onClick={() => open("Аккаунт и друзья")}
            >
              <UserRoundPlus size={25} />
            </button>
            <button
              aria-label={tr("Настройки")}
              onClick={() => open("Настройки")}
            >
              <Settings size={21} />
            </button>
          </div>
        </div>
        <form
          className="glassSearch"
          onSubmit={(e) => {
            e.preventDefault();
            open("Фильмы");
          }}
        >
          <Search />
          <input
            placeholder={tr("Поиск комнат и фильмов")}
            value={search}
            onChange={(e) => query(e.target.value)}
          />
          {search ? (
            <button
              aria-label={tr("Очистить")}
              type="button"
              onClick={() => query("")}
            >
              <X />
            </button>
          ) : (
            <button
              aria-label={tr("Источники")}
              type="button"
              onClick={() => open("Источники")}
            >
              <Compass size={23} />
            </button>
          )}
        </form>
        <div className="homeActions">
          <button onClick={() => open("Источники")}>
            <Plus />
            {tr("Создать комнату")}
            <ChevronRight />
          </button>
          <button onClick={() => open("Войти в комнату")}>
            <Link2 />
            {tr("По приглашению")}
            <ChevronRight />
          </button>
        </div>
        <Inbox />
        <div className="lobbyTabs">
          {["Лобби", "Недавние"].map((t, i) => (
            <button
              key={t}
              className={tab === t ? "current" : ""}
              onClick={() => select(t)}
            >
              {i ? <History size={17} /> : <Globe size={17} />}
              {tr(t)}
            </button>
          ))}
        </div>
        {search.trim() && (
          <button className="websearch" onClick={() => open("Фильмы")}>
            <Search size={17} />
            {tr("Искать «")}
            {search.slice(0, 32)}
            {tr("» в интернете")}
          </button>
        )}
        {tab === "Лобби" && (
          <div className="groupTitle">
            <span>
              <Radio size={18} />
              {tr("Публичные комнаты")}
            </span>
            <em>{items.length}</em>
          </div>
        )}
        {tab === "Недавние" && (
          <>
            <WatchHistory choose={choose} search={search} />
            <div className="groupTitle">
              <span>
                <Clock3 size={17} />
                {tr("Недавние комнаты")}
              </span>
            </div>
          </>
        )}
        {items.length ? (
          <div className="streams">{items.map(entry)}</div>
        ) : (
          <div className="quiet">
            {search
              ? tr("Комнат с таким названием нет")
              : tab !== "Лобби"
                ? tr("Здесь появятся комнаты, в которые вы заходили.")
                : failed
                  ? tr("Не удалось загрузить список комнат.")
                  : tr(
                      "Сейчас нет открытых комнат. Начните сеанс с помощью «+».",
                    )}
          </div>
        )}
        {tab === "Лобби" && list.length > 0 && (
          <>
            <div className="groupTitle">
              <span>
                <Popcorn size={18} />
                {tr("Начать просмотр")}
              </span>
              <button onClick={() => open("Фильмы")}>{tr("Все фильмы")}</button>
            </div>
            <div className="streams">
              {list.map((f: any) => entry({ title: f[1], video: f[0] }))}
            </div>
          </>
        )}
        {tab !== "Лобби" && history.length > 0 && (
          <button
            className="clearHistory"
            onClick={() => {
              save("public-recents", []);
              past([]);
            }}
          >
            {tr("Очистить историю на устройстве")}
          </button>
        )}
        <button
          className="fab"
          aria-label={tr("Выбрать источник")}
          onClick={() => {
            query("");
            open("Источники");
          }}
        >
          <Plus size={38} />
        </button>
      </div>
    </div>
  );
}
export function Sources({ open, query, lobby, listed, toggle }: any) {
  const [q, type] = useState("");
  const entries: any[] = [
    ["YouTube", "YouTube", Play],
    ["VK Видео", "VK Видео", MonitorPlay],
    ["Twitch", "Twitch", Radio],
    ["Kick", "Kick", Radio],
    ["RUTUBE", "RUTUBE", Radio],
    ["Dailymotion", "Dailymotion", Play],
    ["Фильмы", "Фильмы", Clapperboard],
    ["Кинотеатры", "Кинотеатры", Popcorn],
    ["Google", "Google", Search],
    ["Архив", "Internet Archive", Earth],
    ["По ссылке", "По ссылке", Link2],
    ["Войти", "Войти в комнату", Users],
  ];
  return (
    <div className="chooseSource">
      <div className="sheetHead">
        <button aria-label={tr("Назад")} onClick={() => open("")}>
          <ArrowLeft />
        </button>
        <h2>{tr("Выберите источник")}</h2>
        <i />
      </div>
      <form
        className="glassSearch"
        onSubmit={(e) => {
          e.preventDefault();
          query(q);
          open("Фильмы");
        }}
      >
        <Search />
        <input
          placeholder={tr("Поиск")}
          value={q}
          onChange={(e) => type(e.target.value)}
        />
      </form>
      {lobby && (
        <>
          <div className="roomMode">
            {["Публичная", "Приватная"].map((t, i) => (
              <button
                key={t}
                aria-pressed={listed === !i}
                onClick={() => toggle(!i)}
              >
                {i ? <LockKeyhole size={17} /> : <Globe size={17} />}
                {tr(t)}
              </button>
            ))}
          </div>
          <p>
            {listed
              ? tr("Комната и чат доступны всем в лобби.")
              : tr(
                  "Только для приглашённых аккаунтов. Выберите друзей в комнате через «Пригласить».",
                )}
          </p>
        </>
      )}
      <div className="providers">
        {entries
          .filter(([label]) =>
            tr(label).toLowerCase().includes(q.toLowerCase()),
          )
          .map(([label, key, Icon]) => (
            <button
              key={key}
              onClick={() => {
                query("");
                if (
                  navigator.userAgent.includes("Kinosfera/") &&
                  ["YouTube", "VK Видео"].includes(key)
                ) {
                  location.assign(
                    key === "YouTube" ? "/pick-youtube" : "/pick-vk",
                  );
                  return;
                }
                open(key);
              }}
            >
              <Icon size={28} />
              {key === "YouTube" ? (
                <b>
                  You<span>Tube</span>
                </b>
              ) : key === "VK Видео" ? (
                <b>
                  <span>VK</span> {tr("Видео")}
                </b>
              ) : (
                <b>{tr(label)}</b>
              )}
            </button>
          ))}
      </div>
      {q && (
        <button
          className="websearch"
          onClick={() => {
            query(q);
            open("Фильмы");
          }}
        >
          <Search />
          {tr("Найти фильм «")}
          {q}»
        </button>
      )}
    </div>
  );
}
export function Profile({ me, open, name, photo, update, films }: any) {
  const [busy, wait] = useState(false),
    galleryKey = me ? "gallery-" + me.username : "gallery";
  const [tab, go] = useState(2),
    [bio, write] = useState(saved("bio", "")),
    [draft, type] = useState(name),
    [pics, photos] = useState<string[]>(saved(galleryKey, [])),
    [avatar, pick] = useState(photo),
    [problem, fail] = useState("");
  const rows = saved("public-recents", []);
  async function add(file?: File) {
    if (!file) return;
    wait(true);
    try {
      const img = await createImageBitmap(file),
        size = Math.min(img.width, img.height),
        canvas = document.createElement("canvas");
      canvas.width = canvas.height = 288;
      canvas
        .getContext("2d")!
        .drawImage(
          img,
          (img.width - size) / 2,
          (img.height - size) / 2,
          size,
          size,
          0,
          0,
          288,
          288,
        );
      img.close();
      const url = canvas.toDataURL("image/jpeg", 0.84);
      photos([url, ...pics].slice(0, 8));
      pick(url);
      fail("");
    } catch {
      fail("Не удалось прочитать фото. Выберите JPG или PNG.");
    } finally {
      wait(false);
    }
  }
  async function apply() {
    if (!draft.trim()) {
      fail("Укажите имя");
      go(2);
      return;
    }
    wait(true);
    if (me && avatar !== photo) {
      try {
        await account("avatar", { photo: avatar });
      } catch {
        fail("Аватар не сохранился. Проверьте соединение и повторите.");
        wait(false);
        return;
      }
    }
    try {
      save("bio", bio);
      save(galleryKey, pics);
      if (!me) save("avatar", avatar);
      update(draft.trim(), avatar);
      open("");
    } catch {
      fail("Не удалось сохранить. Удалите одно фото и повторите.");
    } finally {
      wait(false);
    }
  }
  return (
    <div className="account">
      <div className="grip" />
      <div className="identity">
        <button
          onClick={() => go(1)}
          className="editPic"
          aria-label={tr("Выбрать аватар")}
        >
          <Avatar name={draft || "Г"} photo={avatar} />
          <i>
            <Camera size={15} />
          </i>
        </button>
        <div>
          <h2>{draft || "Гость"}</h2>
          <span>
            <i />
            {tr("В сети")}
          </span>
        </div>
        <button aria-label={tr("Закрыть")} onClick={() => open("")}>
          <X />
        </button>
      </div>
      <button className="friendEntry" onClick={() => open("Аккаунт и друзья")}>
        <Users size={20} />
        {me
          ? "@" + me.username + tr(" · Друзья и заявки")
          : tr("Войти или зарегистрироваться")}
        <ChevronRight size={18} />
      </button>
      {tab !== 1 && (
        <button className="editAvatar" onClick={() => go(1)}>
          <Camera size={17} />
          {tr("Изменить аватар")}
        </button>
      )}
      <div className="profileTabs">
        {[Settings, Images, UserRound].map((Icon, i) => (
          <button
            key={i}
            className={tab === i ? "current" : ""}
            onClick={() => go(i)}
          >
            <Icon size={16} />
            {tr(["Настройки", "Галерея", "Профиль"][i])}
          </button>
        ))}
      </div>
      {tab === 2 && (
        <>
          <label className="cap">
            <UserRound />
            {tr("Имя в чате")}
          </label>
          <input
            readOnly={!!me}
            maxLength={24}
            value={draft}
            onChange={(e) => type(e.target.value)}
          />
          <label className="cap">
            <Text />
            {tr("Биография")}
          </label>
          <textarea
            rows={2}
            placeholder={tr("Расскажите о себе…")}
            value={bio}
            maxLength={240}
            onChange={(e) => write(e.target.value)}
          />
        </>
      )}
      {tab === 1 && (
        <label className="editAvatar">
          <Plus size={18} />
          {tr("Загрузить фото")}
          <input
            hidden
            type="file"
            accept="image/*"
            disabled={busy}
            onChange={(e) => {
              add(e.target.files?.[0]);
              e.target.value = "";
            }}
          />
        </label>
      )}
      {tab !== 0 && (
        <>
          <div className="cap">
            <Images />
            {tr("Галерея (")}
            {pics.length})
            <button aria-label={tr("Открыть галерею")} onClick={() => go(1)}>
              <ChevronRight />
            </button>
          </div>
          <div className={"photos " + (tab === 1 ? "album" : "")}>
            <label>
              <Plus size={27} />
              <input
                aria-label={tr("Добавить фото")}
                type="file"
                accept="image/*"
                onChange={(e) => add(e.target.files?.[0])}
              />
            </label>
            {pics.map((url, i) => (
              <div key={i}>
                <button
                  aria-label={tr("Выбрать фото")}
                  onClick={() => pick(url)}
                >
                  <img src={url} alt="" />
                  {avatar === url && <Check />}
                </button>
                {tab === 1 && (
                  <button
                    className="remove"
                    aria-label={tr("Удалить фото")}
                    onClick={() => {
                      photos(pics.filter((_, n) => n !== i));
                      if (avatar === url) pick("");
                    }}
                  >
                    <X size={15} />
                  </button>
                )}
              </div>
            ))}
          </div>
          {tab === 1 && (
            <>
              <p>
                {tr(
                  "Выберите фото для аватара. Галерея хранит восемь последних снимков на этом устройстве.",
                )}
              </p>
              <div className="cap">{tr("Аватары из фильмов")}</div>
              <div className="photos album">
                {films.slice(0, 6).map((f: any) => (
                  <button
                    key={f[0]}
                    aria-label={f[1]}
                    onClick={() => pick("/" + f[2] + ".jpg")}
                  >
                    <img alt="" src={"/" + f[2] + ".jpg"} />
                  </button>
                ))}
              </div>
              <button className="clearHistory" onClick={() => pick("")}>
                {tr("Использовать инициал")}
              </button>
            </>
          )}
        </>
      )}
      {tab === 2 && (
        <>
          <div className="cap">
            <ChartColumn />
            {tr("Статистика на устройстве")}
          </div>
          <div className="stats">
            <div>
              {tr("Недавние комнаты")}
              <b>{rows.length}</b>
            </div>
            <div>
              {tr("Источники")}
              <b>{new Set(rows.map((x: any) => source(x.video))).size}</b>
            </div>
          </div>
        </>
      )}
      {tab === 0 && <Preferences />}
      {tab !== 0 && (
        <>
          <p>
            {me
              ? tr(
                  "Аватар виден в поиске друзей и заявках. Остальные фото и биография остаются на устройстве.",
                )
              : tr("В гостевом режиме аватар сохраняется на этом устройстве.")}
          </p>
          {problem && <p role="alert">{tr(problem)}</p>}
          <button className="saveMe" disabled={busy} onClick={apply}>
            {busy ? tr("Подождите…") : tr("Сохранить")}
          </button>
        </>
      )}
    </div>
  );
}
