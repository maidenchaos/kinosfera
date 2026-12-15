import { env } from "../../database.mjs";
import { identity, derive, digest, googleId, cookie } from "../auth.ts";
const result = (data: any, token?: string, key = "kino", age = 2592000) =>
  Response.json(data, {
    headers: {
      "Cache-Control": "no-store",
      ...(token === undefined
        ? {}
        : {
            "Set-Cookie":
              "__Host-" +
              key +
              "=" +
              token +
              "; Path=/; Secure; HttpOnly; SameSite=Lax; Max-Age=" +
              (token ? age : 0),
          }),
    },
  });
const error = (error: string) => result({ error });
export async function POST(req: Request) {
  if (
    req.headers.get("content-type")?.split(";")[0] !== "application/json" ||
    req.headers.get("sec-fetch-site") === "cross-site"
  )
    return new Response("", { status: 403 });
  const db = (env as any).DB,
    q = (sql: string, ...args: any[]) => db.prepare(sql).bind(...args);
  const { action, username, name, password, credential, photo } =
    (await req.json()) as any;
  const u = String(username || "")
      .trim()
      .replace(/^@/, "")
      .toLowerCase(),
    n = String(name || "").trim(),
    now = Date.now();
  const client = (env as any).GOOGLE_CLIENT_ID || "";
  const me = await identity(req, q);
  if (action === "inbox") {
    if (!me) return result({ rooms: [] });
    const owned = (
      await q(
        "SELECT r.id,r.title,r.video,r.changed AS time FROM hosts h JOIN rooms r ON r.id=h.room WHERE h.username=? ORDER BY r.changed DESC LIMIT 30",
        me.username,
      ).all()
    ).results;
    return result({
      owned,
      rooms: (
        await q(
          "SELECT i.room AS id,i.sender,r.title,i.sent+600000 AS expires FROM invitations i JOIN rooms r ON r.id=i.room WHERE i.recipient=? AND i.sent>? ORDER BY i.sent DESC",
          me.username,
          now - 600000,
        ).all()
      ).results,
    });
  }
  if (action === "decline" && me && typeof username === "string") {
    await q(
      "DELETE FROM invitations WHERE recipient=? AND room=?",
      me.username,
      username,
    ).run();
    return result({ ok: true });
  }
  if (action === "me") {
    const ties = me
      ? (
          await q(
            "SELECT p.name,p.username,(SELECT revision FROM portraits WHERE username=p.username) AS revision,t.accepted,t.recipient=? AS incoming FROM ties t JOIN profiles p ON p.username=CASE WHEN sender=? THEN recipient ELSE sender END WHERE sender=? OR recipient=? ORDER BY p.name",
            ...Array(4).fill(me.username),
          ).all()
        ).results
      : [];
    if (me)
      me.photo =
        (
          await q(
            "SELECT photo FROM portraits WHERE username=?",
            me.username,
          ).first()
        )?.photo || "";
    return result({ me, ties, client });
  }
  if (action === "nonce" && client) {
    const nonce = crypto.randomUUID();
    return result({ nonce }, nonce, "nonce", 600);
  }
  if (action === "logout") {
    await q(
      "DELETE FROM logins WHERE digest=?",
      await digest(cookie(req, "__Host-kino")),
    ).run();
    return result({}, "");
  }
  if (["register", "login", "google"].includes(action)) {
    const bucket = await digest(
      (req.headers.get("cf-connecting-ip") || "shared") +
        ":" +
        Math.floor(now / 300000),
    );
    const row = await q(
      "INSERT INTO attempts VALUES(?,1,?) ON CONFLICT(bucket) DO UPDATE SET count=count+1 RETURNING count",
      bucket,
      now + 300000,
    ).first();
    if (row.count > 40)
      return error("Много попыток. Попробуйте через 5 минут.");
    let user = "",
      sub = null;
    if (action === "google") {
      sub = await googleId(
        credential,
        client,
        cookie(req, "__Host-nonce"),
      ).catch(() => null);
      if (!sub) return error("Не удалось подтвердить Google. Повторите вход.");
      user = (
        await q("SELECT username FROM profiles WHERE google=?", sub).first()
      )?.username;
      if (!user && !u && !n) return result({ setup: true });
    }
    if (
      action !== "google" &&
      (typeof password !== "string" ||
        password.length < 10 ||
        password.length > 128)
    )
      return error("Пароль должен содержать от 10 до 128 символов.");
    if (!user && !/^[a-z0-9_]{3,24}$/.test(u))
      return error("Юзернейм — от 3 до 24 латинских букв, цифр или знаков _.");
    if (action === "login") {
      const p = await q(
        "SELECT salt,verifier FROM profiles WHERE username=?",
        u,
      ).first();
      const hash = await derive(password, p?.salt || crypto.randomUUID());
      if (hash !== p?.verifier) return error("Неверный юзернейм или пароль.");
      user = u;
    }
    if (!user) {
      if (!n || n.length > 24 || /[\x00-\x1f]/.test(n))
        return error("Введите имя до 24 символов.");
      const salt = crypto.randomUUID();
      const inserted = await q(
        "INSERT OR IGNORE INTO profiles VALUES(?,?,?,?,?)",
        u,
        n,
        salt,
        sub ? null : await derive(password, salt),
        sub,
      ).run();
      if (!inserted.meta.changes)
        return error("Юзернейм занят. Выберите другой.");
      user = u;
    }
    const token = crypto.randomUUID() + crypto.randomUUID();
    await db.batch([
      q("DELETE FROM attempts WHERE expires<?", now),
      q("DELETE FROM logins WHERE expires<?", now),
      q(
        "INSERT INTO logins VALUES(?,?,?)",
        await digest(token),
        user,
        now + 2592000000,
      ),
    ]);
    return result({ ok: true }, token);
  }
  if (!me) return error("Войдите в аккаунт.");
  const self = me.username;
  if (action === "avatar") {
    if (
      typeof photo !== "string" ||
      photo.length > 180000 ||
      (photo !== "" &&
        !/^data:image\/jpeg;base64,\/9j\/[a-zA-Z0-9+/]+={0,2}$/.test(photo) &&
        !/^\/[a-zA-Z0-9_-]+\.jpg$/.test(photo))
    )
      return error("Выберите другое изображение.");
    if (photo)
      await q(
        "INSERT OR REPLACE INTO portraits VALUES(?,?,?)",
        self,
        photo,
        crypto.randomUUID(),
      ).run();
    else await q("DELETE FROM portraits WHERE username=?", self).run();
    return result({ ok: true });
  }
  if (u === self) return error("Это ваш аккаунт.");
  const person = await q(
    "SELECT name,username,(SELECT revision FROM portraits WHERE username=profiles.username) AS revision FROM profiles WHERE username=?",
    u,
  ).first();
  if (!person) return error("Пользователь не найден.");
  if (action === "find") return result({ person });
  if (action === "add")
    await q(
      "INSERT OR IGNORE INTO ties(sender,recipient) VALUES(?,?)",
      self,
      u,
    ).run();
  else if (action === "accept")
    await q(
      "UPDATE ties SET accepted=1 WHERE sender=? AND recipient=?",
      u,
      self,
    ).run();
  else if (action === "remove")
    await q(
      "DELETE FROM ties WHERE (sender=? AND recipient=?) OR (recipient=? AND sender=?)",
      self,
      u,
      u,
      self,
    ).run();
  else return error("Неизвестное действие.");
  return result({ ok: true });
}

export async function GET(req: Request) {
  const db = (env as any).DB,
    q = (sql: string, ...args: any[]) => db.prepare(sql).bind(...args);
  const id = new URL(req.url).searchParams.get("avatar");
  if (!id || !(await identity(req, q)))
    return new Response(null, { status: 404 });
  const row = await q(
    "SELECT photo FROM portraits WHERE revision=?",
    id,
  ).first();
  if (!row) return new Response(null, { status: 404 });
  if (row.photo.startsWith("/"))
    return Response.redirect(new URL(row.photo, req.url).href);
  return new Response(
    Uint8Array.from(atob(row.photo.split(",")[1]), (c) => c.charCodeAt(0)),
    {
      headers: {
        "Content-Type": "image/jpeg",
        "Cache-Control": "private, max-age=3600",
        "X-Content-Type-Options": "nosniff",
      },
    },
  );
}
