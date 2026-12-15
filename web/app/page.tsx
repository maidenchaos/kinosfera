"use client";

import { tr, useLanguage } from "./locale";
import Preferences from "./Preferences";
import { useLevel } from "./levels";
import { publicOrigin, legacyOrigin, moveToPublicSite } from "./domain";
import DesktopPip from "./DesktopPip";
import NextVideos from "./nextVideos";
import { OwnerBadge } from "./ownerBadge";
import { Bubble, GifTray, RosterAvatar } from "./bubbles";
import { useChatViewport } from "./chatViewport";
import { Voice, Invites } from "./rooms";
import Social, { account } from "./social";
import { Lobby, Avatar, Sources, Profile, recent, saved } from "./lobby";
import External from "./external";
import Google from "./google";
import { androidScreen, hasProjection } from "./androidCast";
import Channels from "./Channels";
import { remember } from "./History";
import { Cast, castId } from "./Cast";
import { MoreHorizontal, SkipForward, Pause, ScreenShare } from "lucide-react";
import {
  live,
  liveUrl,
  normalizeVideo,
  sharedVideo,
  isEmbed,
  source,
} from "./sources";
import Discover from "./discover";
import Cinema from "./cinema";
import Mini from "./mini";
import { useEffect, useRef, useState } from "react";
import {
  Users,
  UserPlus,
  ChevronDown,
  ChevronLeft,
  ChevronRight,
  Clapperboard,
  Link2,
  Copy,
  Send,
  Smile,
  MessageCircle,
  Search,
  X,
  Plus,
  Check,
  Play,
  PanelRightClose,
  Film,
  MonitorPlay,
} from "lucide-react";
import Player from "./player";
const films: any[] = [
  ["WhWc3b3KhnY", "Весна", "spring", 464, 2019, "Spring"],
  ["_cMxraX_5RE", "Лесная братва", "sprite-fright", 646, 2021, "Sprite Fright"],
  ["mN0zPOpADL4", "Агент 327", "agent-327", 231, 2017, "Agent 327"],
  ["UXqq0ZvbOnk", "Заряд", "charge", 266, 2022, "Charge"],
  ["YE7VzlLtp-4", "Большой Бак", "big-buck-bunny", 597, 2008, "Big Buck Bunny"],
  ["R6MlUcmOul8", "Слёзы стали", "tears-of-steel", 734, 2012, "Tears of Steel"],
  [
    "Y-rmzh0PI3c",
    "Космическая прачечная",
    "cosmos-laundromat",
    726,
    2015,
    "Cosmos Laundromat",
  ],
  ["eRsGyueVLvQ", "Синтел", "eRsGyueVLvQ", 888, 2010, "Sintel"],
  [
    "SkVqJ1SGeL0",
    "Каминандес: Ламигос",
    "SkVqJ1SGeL0",
    151,
    2016,
    "Caminandes",
  ],
  [
    "eRsGyueVLvQ",
    "Синтел · трейлер",
    "eRsGyueVLvQ",
    52,
    2010,
    "Sintel trailer",
  ],
];
const initial = {
  video: films[0][0],
  title: "Весна",
  playing: 0,
  position: 0,
  changed: 0,
  local: 0,
};
const id = () => crypto.randomUUID().replaceAll("-", "").slice(0, 24);
export default function Room() {
  useLanguage();

  const [speakers, roster] = useState<any[]>([]);
  const [target, pickTarget] = useState(""),
    [pendingRole, changingRole] = useState(false),
    [silenced, forceMute] = useState(false);
  const [videoLevel, setVideoLevel] = useLevel("kino-video-level", 100);
  const [talking, setTalking] = useState(false);
  const [gifs, tray] = useState(false);
  const [pending, queue] = useState<any[]>([]);
  const [s, set] = useState<any>(initial),
    [users, people] = useState<any[]>([]),
    [msgs, chat] = useState<any[]>([]),
    [name, rename] = useState("Гость"),
    [online, connect] = useState(false),
    [modal, open] = useState(""),
    [input, type] = useState(""),
    [search, query] = useState(""),
    [notice, tell] = useState(""),
    [emoji, picker] = useState(false),
    [hide, fold] = useState(false);
  const [me, identify] = useState<any>(null);
  const [locked, lock] = useState(false),
    [joined, enter] = useState(false);
  const [lobby, home] = useState(true),
    [photo, portrait] = useState(""),
    [listed, toggle] = useState(false),
    [host, owns] = useState(false);
  const layout = useChatViewport(!lobby && !hide && !locked);
  const editor = useRef<HTMLInputElement>(null);
  const session = useRef<any>({}),
    feed = useRef<any>(null),
    rail = useRef<any>(null),
    timer = useRef<any>(null);
  session.current.listed = listed;
  const [ignored, ignore] = useState<Set<string>>(new Set());
  function toggleListening() {
    if (!member || target === session.current.member) return;
    const next = new Set(ignored);
    if (next.has(target)) next.delete(target);
    else next.add(target);
    ignore(next);
    try {
      localStorage.setItem(
        session.current.listenKey,
        JSON.stringify([...next]),
      );
    } catch {}
    open("");
    toast(
      next.has(target)
        ? "Вы больше не слышите " + member.name
        : "Личный мут снят",
    );
  }
  const member = users.find((u) => u.member === target);
  function manage(key: string) {
    if (!key || key === session.current.member) return;
    const u = users.find((p) => p.member === key);
    if (!u) {
      toast("Участник сейчас недоступен");
      return;
    }
    editor.current?.blur();
    pickTarget(key);
    open("Управление участником");
  }
  async function moderate(action: string) {
    if (!member || !host || pendingRole) return;
    if (
      action === "transfer" &&
      !confirm(
        tr("Передать корону участнику «") +
          member.name +
          tr("»? Вы потеряете управление видео и комнатой."),
      )
    )
      return;
    changingRole(true);
    try {
      await request(action, { target });
    } finally {
      changingRole(false);
    }
  }
  const leader = users.find((u) => u.isHost);
  const film = films.find(
    (f) =>
      f[0] === s.video ||
      (s.video.endsWith("/trailer.mp4") && f[0] === "/trailer.mp4"),
  );
  function toast(t: string) {
    tell(t);
    clearTimeout(timer.current);
    timer.current = setTimeout(() => tell(""), 3300);
  }
  function acceptMessages(rows: any[]) {
    if (!rows?.length) return;
    chat((old) => {
      const last = old.at(-1)?.id || 0;
      const fresh = rows.filter((m) => m.id > last);
      return fresh.length ? [...old, ...fresh].slice(-80) : old;
    });
    queue((old) =>
      old.length
        ? old.filter(
            (m) => !rows.some((x) => x.mine && x.client_id === m.client_id),
          )
        : old,
    );
  }
  useEffect(() => {
    if (!joined || locked || lobby) return;
    const a = session.current;
    let done = false,
      t: any;
    const ac = new AbortController();
    async function check() {
      let delay = 135;
      try {
        if (!document.hidden && a.latest) {
          const r = await fetch("/api", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({
              action: "chatDelta",
              room: a.room,
              pass: a.pass,
              uid: a.uid,
              name: a.name,
              owner: a.owner,
              presence: a.presence,
              cursor: a.chatCursor || 0,
            }),
            signal: ac.signal,
          });
          if (!r.ok) throw Error();
          const d: any = await r.json();
          if (!done && d.messages?.length) {
            a.chatCursor = d.messages.at(-1).id;
            acceptMessages(d.messages);
          }
        } else delay = 600;
      } catch {
        delay = 1200;
      }
      if (!done) t = setTimeout(check, delay);
    }
    check();
    return () => {
      done = true;
      clearTimeout(t);
      ac.abort();
    };
  }, [joined, locked, lobby]);
  async function request(action = "", extra = {}) {
    let a = session.current,
      seq = ++a.seq;
    if (a.locked) return;
    try {
      const r = await fetch("/api", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          room: a.room,
          pass: a.pass,
          uid: a.uid,
          name: a.name,
          owner: a.owner,
          presence: a.presence,
          action,
          ...extra,
        }),
        signal: AbortSignal.timeout(8500),
      });
      const d: any = await r.json();
      if (d.error) {
        toast(d.error);
        return;
      }
      if (d.locked) {
        a.locked = true;
        lock(true);
        open("");
        return;
      }
      if (a.locked) return;
      if (d.forbidden) {
        a.host = false;
        owns(false);
        toast("Управлять может только владелец");
        return;
      }
      if (!d.state) {
        if (action === "join") toast("Комната не найдена");
        throw Error();
      }
      if (action === "message") acceptMessages(d.messages);
      if (seq < a.latest || seq < a.control) return;
      a.chatCursor = Math.max(a.chatCursor || 0, d.messages.at(-1)?.id || 0);
      if (a.host !== undefined && a.host !== d.host) {
        toast(d.host ? "Теперь вы владелец комнаты" : "Корона передана");
        open("");
      }
      if (a.member !== d.member) {
        a.member = d.member;
        a.listenKey = "listen-" + a.room + "-" + a.member;
        try {
          ignore(
            new Set(JSON.parse(localStorage.getItem(a.listenKey) || "[]")),
          );
        } catch {
          ignore(new Set());
        }
      }
      forceMute(!!d.silenced);
      enter(true);
      a.host = d.host;
      owns(d.host);
      a.latest = seq;
      connect(true);
      people(d.users);
      roster(d.speakers || []);
      chat((old) =>
        (old.at(-1)?.id || 0) > (d.messages.at(-1)?.id || 0) ? old : d.messages,
      );
      queue((old) =>
        old.length
          ? old.filter(
              (m) =>
                !d.messages.some(
                  (x: any) => x.mine && x.client_id === m.client_id,
                ),
            )
          : old,
      );
      if (a.last !== d.state.video || a.public !== d.state.listed) {
        a.public = d.state.listed;
        recent(d.state, a.room);
        a.last = d.state.video;
      }
      set((prev: any) =>
        prev.changed === d.state.changed &&
        prev.finished === d.state.finished &&
        prev.listed === d.state.listed
          ? prev
          : { ...d.state, local: Date.now() - (d.now - d.state.changed) },
      );
      if (["transfer", "silence", "unsilence"].includes(action)) open("");
    } catch {
      if (["transfer", "silence", "unsilence"].includes(action))
        toast("Не удалось изменить права. Проверьте соединение.");
      if (seq >= a.latest) connect(false);
      if (action === "message") {
        if ((extra as any).body) {
          queue((old) =>
            old.filter((m) => m.client_id !== (extra as any).clientId),
          );
          type((current) => current || (extra as any).body);
        }
        toast("Не удалось отправить сообщение");
      }
    }
  }
  useEffect(() => {
    if (moveToPublicSite()) return;
    portrait(saved("avatar", "/spring.jpg"));
    document.body.dataset.tint = String(saved("theme", 0));
    const picked = new URLSearchParams(location.search).get("pick");
    function pick(e: any) {
      const url = sharedVideo(e.detail);
      if (url) choose([url, "Видео · " + source(url)]);
    }
    window.addEventListener("kino-pick", pick);
    let room = new URLSearchParams(location.search).get("room");
    const existing = room && /^[a-f0-9]{24}$/.test(room);
    const onLobby = !existing && !picked;
    if (!existing) room = id();
    const ticket = location.hash.match(/^#invite=([a-f0-9]{64})$/)?.[1];
    if (existing && ticket) sessionStorage.setItem("invite-" + room, ticket);
    const pass = existing ? sessionStorage.getItem("invite-" + room) : null;
    if (!onLobby) history.replaceState(null, "", "?room=" + room);
    home(onLobby);
    const owner =
      localStorage.getItem("host-" + room) ||
      sessionStorage.getItem("host-" + room) ||
      (onLobby ? undefined : id() + id());
    if (owner) localStorage.setItem("host-" + room, owner);
    account("me")
      .then((d) => {
        if (d.me) {
          identify(d.me);
          portrait(d.me.photo);
          rename(d.me.name);
          session.current.name = d.me.name;
        }
      })
      .catch(() => {});
    let n = localStorage.getItem("kino-name") || "Гость";
    const uid = localStorage.getItem("chat-id-" + room) || id();
    if (!onLobby) localStorage.setItem("chat-id-" + room, uid);
    session.current = {
      room,
      pass,
      onLobby,
      owner,
      uid,
      presence: id() + id(),
      name: n,
      seq: 0,
      latest: 0,
      control: 0,
    };
    rename(n);
    const resume = () => {
      if (!onLobby && !document.hidden) request("heartbeat");
    };
    window.addEventListener("kino-resume", resume);
    document.addEventListener("visibilitychange", resume);
    let i = 0,
      t: any;
    if (!onLobby) {
      const pending = sessionStorage.getItem("start-" + room);
      sessionStorage.removeItem("start-" + room);
      request(
        owner && (pending || !existing)
          ? sessionStorage.getItem("public-" + room)
            ? "createPublic"
            : "createPrivate"
          : "join",
      ).then(() => {
        if (picked) pick({ detail: picked });
        else if (pending) choose(JSON.parse(pending));
      });
      let polling = false;
      t = setInterval(() => {
        if (polling) return;
        const beat = ++i % 14 === 0;
        if (!beat && document.hidden) return;
        polling = true;
        request(beat ? "heartbeat" : "").finally(() => {
          polling = false;
        });
      }, 500);
    }
    function esc(e: KeyboardEvent) {
      if (e.key === "Escape") {
        open("");
        picker(false);
        tray(false);
      }
    }
    window.addEventListener("keydown", esc);
    return () => {
      window.removeEventListener("kino-resume", resume);
      document.removeEventListener("visibilitychange", resume);
      clearInterval(t);
      window.removeEventListener("kino-pick", pick);
      window.removeEventListener("keydown", esc);
    };
  }, []);
  useEffect(() => {
    if (!joined || locked || lobby) return;
    const a = session.current;
    const signal = () => {
      (window as any).kinoPort?.postMessage(
        "room:" + a.room + ":" + a.uid + ":" + a.presence,
      );
    };
    signal();
    window.addEventListener("kino-ready", signal);
    return () => {
      window.removeEventListener("kino-ready", signal);
      (window as any).kinoPort?.postMessage("room-exit");
    };
  }, [joined, locked, lobby]);
  const lastSeen = useRef<number | null>(null);
  useEffect(() => {
    if (!joined) return;
    const previous = lastSeen.current;
    const newest = msgs.at(-1)?.id ?? 0;
    lastSeen.current = Math.max(previous ?? 0, newest);
    const list: HTMLDivElement | null = feed.current;
    if (!list || hide || gifs) return;
    list.scrollTop = list.scrollHeight;
    if (
      previous === null ||
      newest <= previous ||
      window.matchMedia("(prefers-reduced-motion: reduce)").matches
    )
      return;
    for (const row of list.querySelectorAll<HTMLElement>("[data-message]")) {
      if (Number(row.dataset.message) > previous)
        row.animate?.(
          [
            { opacity: 0, transform: "translateY(5px)" },
            { opacity: 1, transform: "translateY(0)" },
          ],
          { duration: 160, easing: "ease-out" },
        );
    }
  }, [joined, msgs.at(-1)?.id, pending.length, hide, gifs]);
  function control(
    pos: number,
    play: boolean,
    video = s.video,
    title = s.title,
  ) {
    let a = session.current;
    if (!a.host) return;
    set((prev: any) => ({
      ...prev,
      video,
      title,
      finished: 0,
      position: pos,
      playing: +play,
      changed: Date.now(),
      local: Date.now(),
    }));
    a.control = a.seq + 1;
    request("control", { video, title, pos, play });
  }
  function finish() {
    const a = session.current;
    if (!a.host || a.finishing) return;
    a.finishing = true;
    a.control = a.seq + 1;
    request("finish", { video: s.video }).finally(() => {
      a.finishing = false;
    });
  }
  function choose(f: any) {
    if (session.current.onLobby) {
      const room = id();
      sessionStorage.setItem("start-" + room, JSON.stringify(f));
      localStorage.setItem("host-" + room, id() + id());
      if (session.current.listed) sessionStorage.setItem("public-" + room, "1");
      location.assign("/?room=" + room);
      return;
    }
    if (!session.current.host) {
      toast("Видео выбирает владелец комнаты");
      return;
    }
    control(
      0,
      false,
      f[0].startsWith("/") ? location.origin + f[0] : f[0],
      f[1],
    );
    open("");
    query("");
    window.scrollTo({ top: 0, behavior: "smooth" });
  }
  function sendGif(data: any) {
    tray(false);
    picker(false);
    request("message", data);
  }
  function send(body: string) {
    if (body.trim()) {
      const clientId = id(),
        a = session.current;
      queue((old) => [
        ...old,
        {
          id: "local-" + clientId,
          client_id: clientId,
          body: body.trim(),
          name: a.name,
          mine: true,
          isHost: a.host,
          sent: Date.now(),
          member: a.member,
        },
      ]);
      request("message", { body: body.trim(), clientId });
      picker(false);
      tray(false);
    }
  }
  const tools = useRef<HTMLDialogElement>(null);
  const stream = useRef<MediaStream | null>(null);
  const en =
    typeof document !== "undefined" && document.documentElement.lang === "en";
  useEffect(() => {
    if (
      !joined ||
      lobby ||
      locked ||
      s.finished ||
      castId(s.video) ||
      (!s.playing && !isEmbed(s.video))
    )
      return;
    const timer = setTimeout(() => {
      if (!document.hidden) remember(s.video, s.title);
    }, 4000);
    return () => clearTimeout(timer);
  }, [joined, lobby, locked, s.finished, s.video, s.title, !!s.playing]);
  const sharing = castId(s.video);
  const channel = live(s.video);
  const toolsLabel = en ? "Player menu" : "Меню плеера";
  async function share() {
    if (!session.current.host) return;
    if (!hasProjection() && !navigator.mediaDevices?.getDisplayMedia) {
      toast(
        en
          ? "Use Android app 15+ or a browser with screen capture"
          : "Установите APK 15 или используйте браузер с захватом экрана",
      );
      return;
    }
    if (
      !confirm(
        en
          ? "Everyone in this room will see the selected window or screen. Continue?"
          : "Все в комнате увидят выбранное окно или экран. Продолжить?",
      )
    )
      return;
    try {
      const media = hasProjection()
        ? await androidScreen()
        : await navigator.mediaDevices.getDisplayMedia({
            video: {
              frameRate: { ideal: 24, max: 30 },
              width: { ideal: 1280 },
              height: { ideal: 720 },
            },
            audio: false,
          });
      if (!session.current.host || !tools.current) {
        media.getTracks().forEach((t) => t.stop());
        return;
      }
      stream.current = media;
      const video = "https://screen.invalid/" + id();
      session.current.control = session.current.seq + 1;
      await request("control", {
        video,
        title: en ? "Screen share" : "Демонстрация экрана",
        pos: 0,
        play: true,
      });
      if (session.current.last !== video) {
        media.getTracks().forEach((t) => t.stop());
        toast(en ? "Could not start sharing" : "Не удалось начать показ");
      }
    } catch {
      toast(en ? "Screen sharing cancelled" : "Показ экрана отменён");
    }
  }
  const menu = (
    <>
      <button
        className="playerMore"
        aria-label={toolsLabel}
        onClick={() => tools.current?.showModal()}
      >
        <MoreHorizontal size={23} />
      </button>
      <dialog
        ref={tools}
        className="roomPanel playerMenu"
        aria-label={toolsLabel}
        onClick={(e) => {
          if (e.target === tools.current) tools.current?.close();
        }}
      >
        <div className="roomInner">
          <div className="roomTitle">
            <h2>{toolsLabel}</h2>
            <button
              aria-label={tr("Закрыть")}
              onClick={() => tools.current?.close()}
            >
              <X />
            </button>
          </div>
          <div
            className="menuActions"
            onClick={(e) => {
              if ((e.target as Element).closest("button"))
                tools.current?.close();
            }}
          >
            {host &&
              !s.finished &&
              !channel &&
              !sharing &&
              (!isEmbed(s.video) ||
                ["VK Видео", "RUTUBE"].includes(source(s.video))) && (
                <button
                  onClick={() => window.dispatchEvent(new Event("kino-toggle"))}
                >
                  {s.playing ? <Pause /> : <Play />}
                  {s.playing ? (en ? "Pause" : "Пауза") : tr("Смотреть")}
                </button>
              )}
            {host && !s.finished && (
              <button onClick={finish}>
                <SkipForward />
                {en ? "Skip" : "Пропустить"}
              </button>
            )}
            {host && (
              <button onClick={catalog}>
                <Clapperboard />
                {tr("Выбрать видео")}
              </button>
            )}
            {host && (!sharing || s.finished) && (
              <button onClick={share}>
                <ScreenShare />
                {en ? "Share screen" : "Показать экран"}
              </button>
            )}
          </div>
          <div className="menuView" onClick={() => tools.current?.close()}>
            <Mini host={host} key={s.video + !!s.finished} s={s} />
          </div>
        </div>
      </dialog>
    </>
  );
  function catalog() {
    query("");
    open("Источники");
  }
  function card(f: any) {
    return (
      <button key={f[0]} className="card" onClick={() => choose(f)}>
        <div style={{ backgroundImage: "url(/" + f[2] + ".jpg)" }}>
          <span>
            {Math.floor(f[3] / 60)}:{String(f[3] % 60).padStart(2, "0")}
          </span>
          <Play fill="white" />
        </div>
        {f[1]}
      </button>
    );
  }
  if (locked)
    return (
      <main className="locked">
        <h2>{tr("Комната недоступна")}</h2>
        <p>
          {tr(
            "Проверьте ссылку. Для приватной комнаты войдите в аккаунт, которому владелец отправил приглашение.",
          )}
        </p>
        {!me && <Social />}
        <a className="new" href="/">
          {tr("Вернуться в лобби")}
        </a>
      </main>
    );
  return (
    <>
      {lobby ? (
        <Lobby
          {...{
            open,
            films,
            name,
            photo,
            choose,
            search,
            query,
            listed,
            toggle,
          }}
        />
      ) : (
        <>
          <header>
            <nav className="row">
              <a href="/" className="brand row">
                <img width="39" src="/logo.svg" alt="" />
                {tr("Киносфера")}
              </a>
              <button
                className="invite"
                aria-label={tr("Пригласить друзей")}
                onClick={() => open("Пригласить друзей")}
              >
                <UserPlus size={19} />
                {tr("Пригласить")}
              </button>
              <button className="profile" onClick={() => open("Ваш профиль")}>
                <span className="profileFace">
                  <Avatar photo={photo} name={name} />
                  {host && <OwnerBadge />}
                </span>
                <strong>{name}</strong>
                <ChevronDown size={17} />
              </button>
            </nav>
          </header>
          <main>
            <div ref={layout} className={"layout " + (hide ? "wide" : "")}>
              <section>
                {joined && (
                  <>
                    <Voice
                      tools={menu}
                      videoLevel={
                        videoLevel ?? (talking && !isEmbed(s.video) ? 35 : 100)
                      }
                      setVideoLevel={setVideoLevel}
                      adjustable={
                        !isEmbed(s.video) ||
                        ["VK Видео", "RUTUBE"].includes(source(s.video))
                      }
                      ignored={ignored}
                      manage={manage}
                      silenced={silenced}
                      onActive={setTalking}
                      playing={!!s.playing}
                      speakers={speakers}
                      photo={photo}
                      key={String(s.listed)}
                      a={session.current}
                      listed={!!s.listed}
                      request={request}
                    />
                    {s.finished ? (
                      <NextVideos
                        s={s}
                        films={films}
                        host={host}
                        control={control}
                      />
                    ) : sharing ? (
                      <Cast
                        key={s.video}
                        a={session.current}
                        host={host}
                        video={s.video}
                        stream={stream.current}
                        stop={finish}
                      />
                    ) : channel ? (
                      <div className="screen">
                        <iframe
                          title={s.title}
                          allow="autoplay; fullscreen; picture-in-picture"
                          allowFullScreen
                          src={
                            s.video.includes("twitch.tv/")
                              ? "https://player.twitch.tv/?channel=" +
                                s.video.split("/").pop() +
                                "&parent=" +
                                location.hostname +
                                "&autoplay=true"
                              : "https://player.kick.com/" +
                                s.video.split("/").pop()
                          }
                        />
                      </div>
                    ) : (
                      <DesktopPip key={s.video}>
                        {isEmbed(s.video) ? (
                          <External
                            videoLevel={videoLevel}
                            finish={finish}
                            host={host}
                            key={s.video + host}
                            s={s}
                            control={control}
                          />
                        ) : (
                          <Player
                            videoLevel={videoLevel}
                            setVideoLevel={setVideoLevel}
                            talking={talking}
                            finish={finish}
                            host={host}
                            key={s.video + host}
                            state={s}
                            film={film}
                            control={control}
                            online={online}
                          />
                        )}
                      </DesktopPip>
                    )}
                  </>
                )}
                <div className="info row">
                  <div>
                    <h1>{s.title}</h1>
                    <small>
                      {film ? "Blender Studio  •  " + film[4] : source(s.video)}
                    </small>
                  </div>
                  {hide && (
                    <button
                      onClick={() => {
                        fold(false);
                        requestAnimationFrame(() =>
                          editor.current?.focus({ preventScroll: true }),
                        );
                      }}
                    >
                      <MessageCircle />
                      {tr("Чат")}
                    </button>
                  )}
                </div>
              </section>
              {!hide && (
                <aside>
                  <div className="top row">
                    <MessageCircle size={21} />
                    <h2>{tr("Чат")}</h2>
                    {leader && (
                      <button
                        className="hostLabel"
                        onClick={() => open("Участники")}
                      >
                        <OwnerBadge />
                        <span>{leader.name}</span>
                      </button>
                    )}
                    <button
                      className="count"
                      title={tr("Участники")}
                      onClick={() => open("Участники")}
                    >
                      <Users size={16} />
                      {users.length || 1}
                    </button>
                    <button
                      className="closechat"
                      aria-label={tr("Свернуть чат")}
                      onClick={() => fold(true)}
                    >
                      <PanelRightClose size={19} />
                    </button>
                  </div>
                  {gifs && (
                    <GifTray
                      send={sendGif}
                      close={() => tray(false)}
                      toast={toast}
                    />
                  )}
                  <div className="body" hidden={gifs} ref={feed}>
                    {!msgs.length && !pending.length ? (
                      <div className="empty">
                        <img src="/bubbles.svg" width="124" alt="" />
                        <h3>{tr("Здесь пока тихо")}</h3>
                        <p>
                          {tr("Пригласите друзей и обсуждайте")}
                          <br />
                          {tr("видео во время просмотра")}
                        </p>
                        <button onClick={() => open("Пригласить друзей")}>
                          <Link2 size={17} />
                          {tr("Пригласить друзей")}
                        </button>
                      </div>
                    ) : (
                      msgs
                        .concat(pending)
                        .map((m) => (
                          <Bubble
                            manage={manage}
                            key={(m.mine && m.client_id) || m.id}
                            m={m}
                            session={session.current}
                            photo={photo}
                          />
                        ))
                    )}
                  </div>
                  <div className="bottom">
                    <div
                      className="reactions row"
                      style={gifs ? { display: "none" } : {}}
                    >
                      {["❤️", "😂", "🔥", "👏", "😮", "😢"].map((e) => (
                        <button key={e} onClick={() => send(e)}>
                          {e}
                        </button>
                      ))}
                    </div>
                    {emoji && (
                      <div className="picker">
                        {[
                          "🥰",
                          "🤩",
                          "😎",
                          "🤔",
                          "😱",
                          "😭",
                          "🍿",
                          "👍",
                          "💜",
                          "🤣",
                          "👋",
                          "🙈",
                        ].map((e) => (
                          <button
                            key={e}
                            onMouseDown={(ev) => ev.preventDefault()}
                            onClick={() => {
                              type((input + e).slice(0, 500));
                              picker(false);
                              editor.current?.focus({ preventScroll: true });
                            }}
                          >
                            {e}
                          </button>
                        ))}
                      </div>
                    )}
                    <form
                      className="compose row"
                      onMouseDown={(e) => {
                        if ((e.target as Element).closest("button"))
                          e.preventDefault();
                      }}
                      onSubmit={(e) => {
                        e.preventDefault();
                        send(input);
                        type("");
                        editor.current?.focus({ preventScroll: true });
                      }}
                    >
                      <button
                        type="button"
                        className="dismissKeys"
                        aria-label={tr("Скрыть клавиатуру")}
                        onClick={() => {
                          picker(false);
                          editor.current?.blur();
                        }}
                      >
                        <ChevronDown size={20} />
                      </button>
                      <input
                        ref={editor}
                        aria-label={tr("Сообщение")}
                        enterKeyHint="send"
                        maxLength={500}
                        placeholder={tr("Сообщение...")}
                        value={input}
                        onChange={(e) => type(e.target.value)}
                      />
                      <button
                        type="button"
                        className="gifToggle"
                        aria-label={tr("Выбрать GIF")}
                        aria-pressed={gifs}
                        onClick={() => {
                          picker(false);
                          tray(!gifs);
                        }}
                      >
                        GIF
                      </button>
                      <button
                        type="button"
                        aria-label={tr("Эмодзи")}
                        onClick={() => {
                          tray(false);
                          picker(!emoji);
                        }}
                      >
                        <Smile size={21} />
                      </button>
                      <button aria-label={tr("Отправить")} className="send">
                        <Send size={18} />
                      </button>
                    </form>
                  </div>
                </aside>
              )}
            </div>
            {host && (
              <>
                <div className="heading row">
                  <h2>{tr("Что посмотреть")}</h2>
                  <button className="all" onClick={() => open("YouTube")}>
                    YouTube
                  </button>
                  <button
                    className="all"
                    style={{ marginLeft: 0 }}
                    onClick={catalog}
                  >
                    {tr("Фильмы")}
                  </button>
                  <button
                    aria-label={tr("Назад")}
                    onClick={() =>
                      rail.current.scrollBy({
                        left: -rail.current.clientWidth,
                        behavior: "smooth",
                      })
                    }
                  >
                    <ChevronLeft />
                  </button>
                  <button
                    aria-label={tr("Далее")}
                    onClick={() =>
                      rail.current.scrollBy({
                        left: rail.current.clientWidth,
                        behavior: "smooth",
                      })
                    }
                  >
                    <ChevronRight />
                  </button>
                </div>
                <div className="rail" ref={rail}>
                  {films.filter((f) => film !== f).map(card)}
                </div>
              </>
            )}
          </main>
        </>
      )}
      {modal === "Источники" && (
        <div className="overlay panes">
          <div className="sky" />
          <Sources {...{ open, query, lobby, listed, toggle }} />
        </div>
      )}
      {modal === "Ваш профиль" && (
        <div
          className="overlay profilePane"
          onClick={(e) => {
            if (e.target === e.currentTarget) open("");
          }}
        >
          <Profile
            key={me?.username || "guest"}
            {...{ me, name, photo, films, open }}
            update={(n: string, url: string) => {
              portrait(url);
              if (me) identify({ ...me, photo: url });
              else localStorage.setItem("kino-name", n);
              rename(n);
              session.current.name = n;
              if (!lobby) request("heartbeat");
            }}
          />
        </div>
      )}
      {modal && !["Источники", "Ваш профиль"].includes(modal) && (
        <div
          className="overlay"
          onMouseDown={(e) => {
            if (e.target === e.currentTarget) open("");
          }}
        >
          <article
            role="dialog"
            aria-label={tr(modal)}
            className={
              ["YouTube", "VK Видео"].includes(modal)
                ? "channel " + (modal === "YouTube" ? "yt" : "vk")
                : [
                      "Twitch",
                      "Kick",
                      "Кинотеатры",
                      "Фильмы",
                      "YouTube",
                      "VK Видео",
                      "RUTUBE",
                      "Dailymotion",
                      "Internet Archive",
                    ].includes(modal)
                  ? "large"
                  : ""
            }
          >
            <div className="row">
              {modal !== "Пригласить друзей" &&
                modal !== "Участники" &&
                modal !== "Управление участником" &&
                modal !== "Настройки" &&
                modal !== "Аккаунт и друзья" && (
                  <button onClick={catalog} aria-label={tr("Источники")}>
                    <ChevronLeft />
                  </button>
                )}
              <h2>
                {modal === "YouTube" ? (
                  <>
                    <span className="ytmark">
                      <Play size={15} fill="white" />
                    </span>
                    YouTube
                  </>
                ) : modal === "VK Видео" ? (
                  <>
                    <span className="vkmark">VK</span>
                    {tr("Видео")}
                  </>
                ) : (
                  tr(modal)
                )}
              </h2>
              <button aria-label={tr("Закрыть")} onClick={() => open("")}>
                <X />
              </button>
            </div>
            {modal === "Настройки" && <Preferences />}
            {modal === "Аккаунт и друзья" && <Social />}
            {modal === "Пригласить друзей" && (
              <Invites
                a={session.current}
                host={host}
                me={me}
                open={open}
                request={request}
                listed={!!s.listed}
              />
            )}
            {modal === "Войти в комнату" && (
              <form
                onSubmit={(e) => {
                  e.preventDefault();
                  try {
                    const u = new URL(
                      String(new FormData(e.currentTarget).get("room")),
                    );
                    if (
                      ![
                        "https://kino-access-production.up.railway.app",
                        publicOrigin,
                        legacyOrigin,
                        location.origin,
                      ].includes(u.origin) ||
                      !/^[a-f0-9]{24}$/.test(u.searchParams.get("room") || "")
                    )
                      throw Error();
                    location.assign(
                      "/?room=" +
                        u.searchParams.get("room") +
                        (/^#invite=[a-f0-9]{64}$/.test(u.hash) ? u.hash : ""),
                    );
                  } catch {
                    toast("Проверьте ссылку на комнату");
                  }
                }}
              >
                <input
                  autoFocus
                  required
                  name="room"
                  placeholder={tr("Вставьте ссылку на комнату")}
                />
                <button className="primary">{tr("Войти")}</button>
              </form>
            )}
            {modal === "Участники" && (
              <>
                <p>
                  {tr(
                    "Удерживайте аватар или нажмите «•••», чтобы настроить звук.",
                  )}
                </p>
                {users.map((u) => (
                  <div key={u.uid} className="memberLine">
                    <RosterAvatar
                      session={session.current}
                      u={u}
                      manage={
                        u.member !== session.current.member ? manage : null
                      }
                    />
                    {!!u.isHost && <OwnerBadge />}
                    <span>
                      {u.name}
                      {u.uid === session.current.uid ? tr(" (вы)") : ""}
                    </span>
                    {!!u.forced && <small>{tr("Микрофон отключён")}</small>}
                    {!!u.isHost && <small>{tr("Владелец")}</small>}
                    {ignored.has(u.member) && (
                      <small>{tr("Вы не слышите")}</small>
                    )}
                    {u.member !== session.current.member && (
                      <button
                        aria-label={tr("Управление · ") + u.name}
                        onClick={() => manage(u.member)}
                      >
                        •••
                      </button>
                    )}
                  </div>
                ))}
              </>
            )}
            {modal === "Управление участником" &&
              (member && member.member !== session.current.member ? (
                <div className="moderate">
                  <div className="memberLine">
                    <RosterAvatar session={session.current} u={member} />
                    <strong>{member.name}</strong>
                  </div>
                  <button
                    className="new listenOnly"
                    disabled={pendingRole}
                    onClick={toggleListening}
                  >
                    {ignored.has(target)
                      ? tr("Снять личный мут")
                      : tr("Не слышать у себя")}
                  </button>
                  <p>
                    {tr(
                      "Только для вас в этой комнате. Остальные продолжат слышать участника, если его микрофон включён.",
                    )}
                  </p>
                  {host && !member.isHost && (
                    <>
                      <button
                        className="new"
                        disabled={pendingRole}
                        onClick={() =>
                          moderate(member.forced ? "unsilence" : "silence")
                        }
                      >
                        {member.forced
                          ? tr("Снять мут для всех")
                          : tr("Отключить микрофон для всех")}
                      </button>
                      <p>
                        {member.forced
                          ? tr(
                              "Участник сможет сам включить микрофон после снятия мута.",
                            )
                          : tr(
                              "Голос участника не будет слышен никому в этой комнате. Текстовый чат останется доступен.",
                            )}
                      </p>
                      <button
                        className="new"
                        disabled={pendingRole}
                        onClick={() => moderate("transfer")}
                      >
                        <OwnerBadge />
                        {tr("Передать корону")}
                      </button>
                    </>
                  )}
                </div>
              ) : (
                <p>{tr("Участник вышел из комнаты.")}</p>
              ))}
            {["Фильмы", "Кинотеатры"].includes(modal) && (
              <div className="tabs row">
                {[
                  "Фильмы",
                  "YouTube",
                  "VK Видео",
                  "Кинотеатры",
                  "Google",
                  "По ссылке",
                ].map((item) => (
                  <button
                    key={item}
                    className={modal === item ? "selected" : ""}
                    onClick={() => open(item)}
                  >
                    {item === "YouTube" && (
                      <MonitorPlay size={17} color="#ff5959" />
                    )}
                    {tr(item)}
                  </button>
                ))}
              </div>
            )}
            {[
              "Фильмы",
              "YouTube",
              "VK Видео",
              "RUTUBE",
              "Dailymotion",
              "Internet Archive",
            ].includes(modal) && (
              <Discover
                key={modal}
                choose={choose}
                films={films}
                open={open}
                initial={search}
                only={modal === "Фильмы" ? "" : modal}
              />
            )}
            {["Twitch", "Kick"].includes(modal) && (
              <Channels key={modal} service={modal} choose={choose} />
            )}
            {modal === "Google" && <Google initial={search} open={open} />}
            {modal === "Кинотеатры" && <Cinema />}
            {modal === "По ссылке" && (
              <form
                onSubmit={(e) => {
                  e.preventDefault();
                  try {
                    const url = normalizeVideo(
                      String(new FormData(e.currentTarget).get("url")),
                    );
                    choose([url, source(url)]);
                  } catch {
                    toast("Проверьте ссылку на видео");
                  }
                }}
              >
                <p>
                  {tr(
                    "YouTube, VK Видео, RUTUBE, Dailymotion, Internet Archive или прямая HTTPS-ссылка на видеофайл",
                  )}
                </p>
                <input
                  type="url"
                  required
                  name="url"
                  maxLength={2000}
                  autoFocus
                  placeholder="https://…"
                />
                <button className="primary">{tr("Добавить в комнату")}</button>
                <button type="button" className="new" onClick={catalog}>
                  {tr("Вернуться в каталог")}
                </button>
              </form>
            )}
          </article>
        </div>
      )}
      {notice && <div className="toast">{tr(notice)}</div>}
    </>
  );
}
