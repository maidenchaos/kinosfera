"use client";
import { useEffect, useRef, useState } from "react";
export async function account(action: string, data: any = {}) {
  const r = await fetch("/account", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ action, ...data }),
  });
  if (!r.ok) throw Error("Сервис недоступен. Повторите позже.");
  const d = (await r.json()) as any;
  if (d.error) throw Error(d.error);
  return d;
}
export default function Social() {
  const [info, set] = useState<any>(),
    [mode, change] = useState("login"),
    [person, found] = useState<any>(),
    [error, warn] = useState(""),
    [busy, wait] = useState(false);
  const btn = useRef<HTMLDivElement>(null),
    token = useRef("");
  const me = info?.me;
  async function perform(action: string, data: any = {}) {
    wait(true);
    warn("");
    try {
      const d = await account(action, data);
      if (d.setup) {
        change("google");
        return;
      }
      if (action === "find") {
        found(d.person);
        return;
      }
      if (["register", "google", "logout", "login"].includes(action)) {
        localStorage.removeItem("kino-name");
        location.reload();
        return;
      }
      found(null);
      set(action === "me" ? d : await account("me"));
    } catch (e: any) {
      found(null);
      warn(e.message);
    } finally {
      wait(false);
    }
  }
  useEffect(() => {
    perform("me");
  }, []);
  useEffect(() => {
    if (!me) return;
    const timer = setInterval(
      () =>
        account("me")
          .then(set)
          .catch(() => {}),
      15000,
    );
    return () => clearInterval(timer);
  }, [me?.username]);
  useEffect(() => {
    if (
      !info?.client ||
      me ||
      mode === "google" ||
      navigator.userAgent.includes("Kinosfera/")
    )
      return;
    let gone = false;
    async function init() {
      try {
        const { nonce } = await account("nonce");
        if (gone || !btn.current) return;
        const gis = (window as any).google.accounts.id;
        gis.initialize({
          client_id: info.client,
          nonce,
          callback: ({ credential }: any) => {
            token.current = credential;
            perform("google", { credential });
          },
        });
        btn.current.replaceChildren();
        gis.renderButton(btn.current, {
          theme: "filled_black",
          shape: "pill",
          size: "large",
          locale: "ru",
        });
      } catch {
        warn("Google временно недоступен");
      }
    }
    const script = document.createElement("script");
    if ((window as any).google?.accounts) init();
    else {
      script.src = "https://accounts.google.com/gsi/client";
      script.onload = init;
      script.onerror = () => warn("Google недоступен");
      document.head.appendChild(script);
    }
    return () => {
      gone = true;
      script.remove();
    };
  }, [info?.client, mode, me?.username]);
  const submit = (e: any) => {
    e.preventDefault();
    perform(me ? "find" : mode, {
      ...Object.fromEntries(new FormData(e.currentTarget)),
      credential: token.current,
    });
  };
  function row(p: any) {
    return (
      <div key={p.username} className="friendRow">
        <span className="portrait">
          {p.revision ? (
            <img alt="" loading="lazy" src={"/account?avatar=" + p.revision} />
          ) : (
            p.name[0]
          )}
        </span>
        <b>
          {p.name}
          <small>@{p.username}</small>
        </b>
        {p.accepted === undefined ? (
          <button disabled={busy} onClick={() => perform("add", p)}>
            Добавить
          </button>
        ) : (
          <>
            {!p.accepted && !!p.incoming && (
              <button disabled={busy} onClick={() => perform("accept", p)}>
                Принять
              </button>
            )}
            <button
              disabled={busy}
              onClick={() => {
                if (
                  !p.accepted ||
                  confirm("Удалить @" + p.username + " из друзей?")
                )
                  perform("remove", p);
              }}
            >
              {p.accepted ? "Удалить" : p.incoming ? "Отклонить" : "Отменить"}
            </button>
          </>
        )}
      </div>
    );
  }
  return (
    <div className="social">
      {error && <p role="alert">{error}</p>}
      {!info ? (
        busy ? (
          "Загрузка…"
        ) : (
          <button onClick={() => perform("me")}>Повторить</button>
        )
      ) : !me ? (
        <>
          <p>Войдите, чтобы найти друзей по @юзернейму и посмотреть заявки.</p>
          {mode !== "google" ? (
            <div className="switchLogin">
              {["Вход", "Регистрация"].map((label, i) => (
                <button
                  key={i}
                  aria-pressed={mode === (i ? "register" : "login")}
                  onClick={() => {
                    change(i ? "register" : "login");
                    warn("");
                  }}
                >
                  {label}
                </button>
              ))}
            </div>
          ) : (
            <h3>Завершите регистрацию Google</h3>
          )}
          <a href="/privacy.html" style={{display:"block",textAlign:"center",fontSize:14,color:"#cbb8ff",padding:"12px 0",textDecoration:"underline"}}>Политика конфиденциальности</a><form onSubmit={submit} key={mode}>
            {mode !== "login" && (
              <label>
                Имя
                <input
                  name="name"
                  required
                  maxLength={24}
                  placeholder="Как вас называть?"
                  autoComplete="nickname"
                />
              </label>
            )}
            <label>
              Юзернейм
              <input
                required
                name="username"
                placeholder="@username"
                autoComplete="username"
                maxLength={25}
                autoCapitalize="none"
              />
            </label>
            {mode !== "login" && (
              <small>3–24 символа · латинские буквы, цифры и _</small>
            )}
            {mode !== "google" && (
              <label>
                Пароль
                <input
                  required
                  name="password"
                  type="password"
                  minLength={10}
                  maxLength={128}
                  placeholder="Минимум 10 символов"
                  autoComplete={
                    mode === "login" ? "current-password" : "new-password"
                  }
                />
              </label>
            )}
            <button className="primary" disabled={busy}>
              {mode === "login" ? "Войти" : "Создать аккаунт"}
            </button>
          </form>
          <div ref={btn} />
          {mode === "google" && (
            <button onClick={() => change("login")}>Назад</button>
          )}
        </>
      ) : (
        <>
          <div className="friendRow">
            <span className="portrait">
              {me.photo ? <img alt="" src={me.photo} /> : me.name[0]}
            </span>
            <b>
              {me.name}
              <small>@{me.username}</small>
            </b>
            <button onClick={() => perform("logout")}>Выйти</button>
          </div>
          <form onSubmit={submit}>
            <label>
              Найти друга
              <input
                required
                name="username"
                autoCapitalize="none"
                placeholder="@юзернейм"
                onChange={() => found(null)}
              />
            </label>
            <button disabled={busy} className="primary">
              Найти
            </button>
          </form>
          {person &&
            (info.ties.some((p: any) => p.username === person.username) ? (
              <p>Пользователь уже в списке ниже</p>
            ) : (
              row(person)
            ))}
          {["Входящие заявки", "Отправленные", "Друзья"].map((label, i) => {
            const items = info.ties.filter(
              (t: any) => (t.accepted ? 2 : t.incoming ? 0 : 1) === i,
            );
            return items.length || i === 2 ? (
              <section key={i}>
                <h3>
                  {label} · {items.length}
                </h3>
                {items.length ? (
                  items.map(row)
                ) : (
                  <p>Здесь появятся друзья после принятия заявки.</p>
                )}
              </section>
            ) : null;
          })}
        </>
      )}
    </div>
  );
}
