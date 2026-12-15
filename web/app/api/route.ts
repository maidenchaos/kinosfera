import { identity, digest } from "../auth.ts";
import { env } from "../../database.mjs";
export async function POST(req: Request) {
  if (!req.headers.get("content-type")?.startsWith("application/json"))
    return new Response("", { status: 415 });
  const {
    clientId,
    room,
    pass,
    uid,
    name: alias,
    owner,
    action,
    video,
    title,
    pos,
    play,
    body,
    recipient,
    mic,
    target,
    muted,
    volume,
    gif,
    file,
    presence,
    publicKey,
    packets,
    cursor,
    viaRelay,
  } = (await req.json()) as any;
  if (
    ![room, uid].every(
      (v) => typeof v === "string" && /^[a-f0-9]{24}$/.test(v),
    ) ||
    typeof alias !== "string" ||
    !alias.trim() ||
    alias.length > 32
  )
    return new Response("", { status: 400 });
  const db = (env as any).DB,
    now = Date.now(),
    q = (s: string, ...v: any[]) => db.prepare(s).bind(...v),
    batch = [];
  const lease =
    typeof presence === "string" && /^[a-f0-9]{48}$/.test(presence)
      ? await digest(presence)
      : null;
  if (action === "keepRoom" || action === "exitRoom") {
    if (!lease) return new Response("", { status: 400 });
    const statement =
      action === "exitRoom"
        ? q(
            "DELETE FROM guests WHERE room=? AND uid=? AND presence=?",
            room,
            uid,
            lease,
          )
        : q(
            "UPDATE guests SET seen=? WHERE room=? AND uid=? AND presence=? AND seen>?",
            now,
            room,
            uid,
            lease,
            now - 90000,
          );
    const r = await statement.run();
    return Response.json({ ok: !!r.meta.changes });
  }
  const me = await identity(req, q),
    name = me?.name || alias;
  const valid = typeof owner === "string" && /^[a-f0-9]{48}$/.test(owner);
  if (valid && ["createPublic", "createPrivate"].includes(action)) {
    await db.batch([
      q(
        "INSERT OR IGNORE INTO hosts SELECT ?,?,? WHERE NOT EXISTS(SELECT 1 FROM rooms WHERE id=?)",
        room,
        me ? null : owner,
        me?.username || null,
        room,
      ),
      q(
        "INSERT OR IGNORE INTO rooms(id,video,title,position,playing,changed) VALUES(?,?,?,?,?,?)",
        room,
        "WhWc3b3KhnY",
        "Весна",
        0,
        0,
        now,
      ),
    ]);
  }
  const record = await q("SELECT * FROM hosts WHERE room=?", room).first();
  const device = valid ? "g:" + (await digest(owner)) : "";
  let host =
    !!record &&
    (record.username
      ? record.username === me?.username
      : valid && (record.secret === owner || record.secret === device));
  const member =
    host && !record.username
      ? device
      : me
        ? "u:" + me.username
        : device || "anon:" + uid;
  const guard =
    "EXISTS(SELECT 1 FROM hosts WHERE room=? AND secret IS ? AND username IS ?)";
  const auth = [room, record?.secret ?? null, record?.username ?? null];
  const deny = () => Response.json({ locked: true }, { status: 403 });
  if (!record) return deny();
  if (
    !host &&
    [
      "transfer",
      "silence",
      "unsilence",
      "control",
      "finish",
      "createPublic",
      "createPrivate",
      "unlist",
      "publish",
      "invite",
      "revoke",
    ].includes(action)
  )
    return Response.json({ forbidden: true }, { status: 403 });
  if (["readLink", "makeLink", "dropLink"].includes(action)) {
    if (!host) return deny();
    if (action === "makeLink") {
      const token =
        crypto.randomUUID().replaceAll("-", "") +
        crypto.randomUUID().replaceAll("-", "");
      await q(
        "INSERT OR REPLACE INTO room_links SELECT ?,?,? WHERE " +
          guard +
          " AND NOT EXISTS(SELECT 1 FROM listings WHERE room=?)",
        room,
        token,
        now + 600000,
        ...auth,
        room,
      ).run();
    }
    if (action === "dropLink")
      await db.batch([
        q(
          "UPDATE guests SET admission=NULL WHERE room=? AND admission='link' AND " +
            guard,
          room,
          ...auth,
        ),
        q("DELETE FROM room_links WHERE room=? AND " + guard, room, ...auth),
        q("DELETE FROM speakers WHERE room=? AND " + guard, room, ...auth),
        q("DELETE FROM signals WHERE room=? AND " + guard, room, ...auth),
      ]);
    return Response.json(
      (await q(
        "SELECT token,expires FROM room_links WHERE room=? AND expires>? AND " +
          guard,
        room,
        now,
        ...auth,
      ).first()) || { token: null },
      { headers: { "Cache-Control": "no-store" } },
    );
  }
  if (
    host &&
    ["transfer", "publish", "createPublic", "unlist"].includes(action)
  )
    await q(
      "DELETE FROM room_links WHERE room=? AND " + guard,
      room,
      ...auth,
    ).run();
  const linked =
    !host &&
    typeof pass === "string" &&
    /^[a-f0-9]{64}$/.test(pass) &&
    (await q(
      "SELECT 1 FROM room_links WHERE room=? AND token=? AND expires>?",
      room,
      pass,
      now,
    ).first());
  const active =
    !host && lease && action !== "join"
      ? await q(
          "SELECT admission FROM guests WHERE room=? AND uid=? AND member=? AND presence=? AND seen>?",
          room,
          uid,
          member,
          lease,
          now - 90000,
        ).first()
      : null;
  const access = host
    ? "host"
    : active?.admission ||
      (linked
        ? "link"
        : me &&
            (await q(
              "SELECT 1 FROM invitations WHERE room=? AND recipient=? AND sent>?",
              room,
              me.username,
              now - 600000,
            ).first())
          ? "friend"
          : null);
  if (
    !access &&
    !(await q(
      "SELECT 1 FROM listings WHERE room=? UNION ALL SELECT 1 FROM former_guests WHERE room=? AND member=?",
      room,
      room,
      device,
    ).first())
  )
    return deny();
  const boundary = host
    ? "0"
    : "COALESCE((SELECT chat_after FROM guests WHERE room=? AND uid=? AND member=? AND presence=? AND seen>?),9223372036854775807)";
  const bounds = host ? [] : [room, uid, member, lease, now - 90000];
  if (action === "screen") {
    if (
      typeof video !== "string" ||
      !/^https:\/\/screen\.invalid\/[a-f0-9]{24}$/.test(video) ||
      typeof target !== "string" ||
      !/^[a-f0-9-]{36}$/.test(target) ||
      !(await q(
        "SELECT 1 FROM rooms WHERE id=? AND video=? AND finished=0",
        room,
        video,
      ).first())
    )
      return deny();
    if (
      publicKey != null &&
      (typeof publicKey !== "string" || !/^[A-Za-z0-9+/]{87}=$/.test(publicKey))
    )
      return deny();
    if (host && packets) {
      if (
        !publicKey ||
        !Array.isArray(packets) ||
        packets.length > 12 ||
        packets.some(
          (p) =>
            typeof p?.id !== "string" ||
            typeof p.data !== "string" ||
            p.data.length > 65000,
        )
      )
        return deny();
      if (packets.length)
        await db.batch(
          packets.map((p) =>
            q(
              "UPDATE screen_peers SET frame=?,sender_key=?,frame_at=? WHERE room=? AND broadcast=? AND peer=? AND viewer_key IS NOT NULL AND " +
                guard,
              p.data,
              publicKey,
              now,
              room,
              video,
              p.id,
              ...auth,
            ),
          ),
        );
      return Response.json({ ok: true });
    }
    if (
      body != null &&
      (typeof body !== "string" ||
        body.length > 40000 ||
        !body.startsWith("v=0"))
    )
      return deny();
    if (host) {
      if (body)
        await q(
          "UPDATE screen_peers SET answer=? WHERE room=? AND broadcast=? AND peer=? AND " +
            guard,
          body,
          room,
          video,
          target,
          ...auth,
        ).run();
      else await q("DELETE FROM screen_peers WHERE seen<?", now - 20000).run();
      return Response.json({
        peers: (
          await q(
            "SELECT peer,offer,viewer_key FROM screen_peers WHERE room=? AND broadcast=? AND seen>? ORDER BY seen DESC LIMIT 12",
            room,
            video,
            now - 17000,
          ).all()
        ).results,
      });
    }
    if (body)
      await q(
        "INSERT OR IGNORE INTO screen_peers(room,broadcast,peer,offer,answer,seen) VALUES(?,?,?,?,NULL,?)",
        room,
        video,
        target,
        body,
        now,
      ).run();
    else
      await q(
        "UPDATE screen_peers SET seen=?,viewer_key=? WHERE room=? AND broadcast=? AND peer=?",
        now,
        publicKey || null,
        room,
        video,
        target,
      ).run();
    return Response.json(
      (await q(
        "SELECT answer,sender_key,CASE WHEN frame_at>? THEN frame END AS frame FROM screen_peers WHERE room=? AND broadcast=? AND peer=?",
        now - 6000,
        room,
        video,
        target,
      ).first()) || {},
    );
  }
  if (host && ["finish", "control", "transfer"].includes(action))
    await q(
      "DELETE FROM screen_peers WHERE room=? AND " + guard,
      room,
      ...auth,
    ).run();
  if (["transfer", "silence", "unsilence"].includes(action)) {
    const fail = (error: string) => Response.json({ error }, { status: 409 });
    if (
      typeof target !== "string" ||
      target === member ||
      !(await q(
        "SELECT 1 FROM guests WHERE room=? AND member=? AND seen>? AND isHost=0",
        room,
        target,
        now - 60000,
      ).first())
    )
      return fail("Участник уже вышел или сменил роль");
    if (action === "transfer") {
      const user = target.startsWith("u:") ? target.slice(2) : null;
      if (!user && !target.startsWith("g:"))
        return fail("Попросите участника обновить страницу");
      const changes = await db.batch([
        q(
          "UPDATE hosts SET username=?,secret=? WHERE room=? AND secret IS ? AND username IS ? AND EXISTS(SELECT 1 FROM guests WHERE room=? AND member=? AND seen>?) RETURNING room",
          user,
          user ? null : target,
          ...auth,
          room,
          target,
          now - 60000,
        ),
        q(
          "INSERT OR IGNORE INTO former_guests SELECT ?,? WHERE changes()=1 AND ? IS NULL",
          room,
          device,
          record.username,
        ),
        ...(record.username
          ? [
              q(
                "INSERT OR IGNORE INTO invitations SELECT ?,?,?,? WHERE EXISTS(SELECT 1 FROM hosts WHERE room=? AND username IS ? AND secret IS ?)",
                room,
                record.username,
                user || "Владелец",
                now,
                room,
                user,
                user ? null : target,
              ),
            ]
          : []),
        ...["guests", "speakers", "messages"].map((table) =>
          q(
            "UPDATE " +
              table +
              " SET isHost=CASE WHEN member=? THEN 1 ELSE 0 END WHERE room=? AND EXISTS(SELECT 1 FROM hosts WHERE room=? AND username IS ? AND secret IS ?)",
            target,
            room,
            room,
            user,
            user ? null : target,
          ),
        ),
        q(
          "DELETE FROM room_mutes WHERE room=? AND member=? AND EXISTS(SELECT 1 FROM hosts WHERE room=? AND username IS ? AND secret IS ?)",
          room,
          target,
          room,
          user,
          user ? null : target,
        ),
      ]);
      if (!changes[0].results.length) return fail("Владелец уже сменился");
      host = false;
    } else if (action === "silence") {
      await db.batch([
        q(
          "INSERT OR IGNORE INTO room_mutes SELECT ?,? WHERE " + guard,
          room,
          target,
          ...auth,
        ),
        q(
          "UPDATE speakers SET muted=1,volume=0 WHERE room=? AND member=? AND " +
            guard,
          room,
          target,
          ...auth,
        ),
        q(
          "DELETE FROM voice_packets WHERE room=? AND sender IN (SELECT peer FROM speakers WHERE room=? AND member=?) AND " +
            guard,
          room,
          room,
          target,
          ...auth,
        ),
      ]);
    } else
      await q(
        "DELETE FROM room_mutes WHERE room=? AND member=? AND " + guard,
        room,
        target,
        ...auth,
      ).run();
  }
  if (action === "chatDelta") {
    if (!Number.isSafeInteger(cursor) || cursor < 0) return deny();
    const rows = await q(
      "SELECT m.id,m.client_id,m.name,m.member,m.isHost,m.body,m.sent,m.gif,p.revision,CASE WHEN m.author IS NULL THEN m.uid=? ELSE m.author=? END AS mine FROM messages m LEFT JOIN portraits p ON p.username=m.author WHERE m.room=? AND m.sent>? AND m.id>? AND m.id>" +
        boundary +
        " ORDER BY m.id DESC LIMIT 80",
      uid,
      me?.username || null,
      room,
      now - 86400000,
      cursor,
      ...bounds,
    ).all();
    return Response.json(
      { messages: rows.results.reverse() },
      { headers: { "Cache-Control": "no-store" } },
    );
  }
  const silenced =
    !host &&
    !!(await q(
      "SELECT 1 FROM room_mutes WHERE room=? AND member=?",
      room,
      member,
    ).first());
  if (action === "createPublic" || action === "publish")
    batch.push(
      q(
        "INSERT OR REPLACE INTO listings VALUES(?,?,?)",
        room,
        record.secret || "account",
        now,
      ),
    );
  if (action === "unlist")
    batch.push(
      q("DELETE FROM listings WHERE room=?", room),
      q("DELETE FROM guests WHERE room=?", room),
      q("DELETE FROM speakers WHERE room=?", room),
      q("DELETE FROM signals WHERE room=?", room),
    );
  if (action === "invite" || action === "revoke") {
    if (!me || typeof recipient !== "string") return deny();
    if (action === "revoke")
      await db.batch([
        q(
          "UPDATE guests SET admission=NULL WHERE room=? AND member=? AND admission='friend'",
          room,
          "u:" + recipient,
        ),
        q(
          "DELETE FROM invitations WHERE room=? AND recipient=?",
          room,
          recipient,
        ),
        q("DELETE FROM speakers WHERE room=?", room),
        q("DELETE FROM signals WHERE room=?", room),
      ]);
    else {
      const friend = await q(
        "SELECT 1 FROM ties WHERE accepted=1 AND ((sender=? AND recipient=?) OR (recipient=? AND sender=?))",
        me.username,
        recipient,
        me.username,
        recipient,
      ).first();
      if (!friend)
        return Response.json(
          { error: "Можно приглашать только друзей" },
          { status: 400 },
        );
      await q(
        "INSERT OR REPLACE INTO invitations VALUES(?,?,?,?)",
        room,
        recipient,
        me.username,
        now,
      ).run();
    }
    return Response.json({ ok: true, expires: now + 600000 });
  }
  if (action === "invited" && host)
    return Response.json({
      deadlines: (
        await q(
          "SELECT recipient,sent+600000 AS expires FROM invitations WHERE room=? AND sent>?",
          room,
          now - 600000,
        ).all()
      ).results,
      invited: (
        await q(
          "SELECT recipient FROM invitations WHERE room=? AND sent>?",
          room,
          now - 600000,
        ).all()
      ).results.map((x: any) => x.recipient),
    });
  const roster = () =>
    q(
      "SELECT s.peer,s.name,s.member,s.isHost,EXISTS(SELECT 1 FROM room_mutes rm WHERE rm.room=s.room AND rm.member=s.member) AS forced,s.muted,s.volume,p.revision FROM speakers s LEFT JOIN portraits p ON p.username=s.username WHERE s.room=? AND s.seen>? ORDER BY s.peer",
      room,
      now - 12000,
    );
  if (action === "portrait" && typeof target === "string") {
    const photo = await q(
      "SELECT p.photo FROM speakers s JOIN portraits p ON p.username=s.username WHERE s.room=? AND s.peer=? AND s.seen>?",
      room,
      target,
      now - 12000,
    ).first();
    return Response.json(
      { photo: photo?.photo || "" },
      { headers: { "Cache-Control": "no-store" } },
    );
  }
  if (
    action === "voice" ||
    action === "relay" ||
    action === "leaveVoice" ||
    action === "signal"
  ) {
    if (typeof mic !== "string" || !/^[a-f0-9]{48}$/.test(mic)) return deny();
    const peer = await digest(mic);
    if (action === "relay") {
      if (
        !Array.isArray(packets) ||
        packets.length > 16 ||
        !Number.isSafeInteger(cursor)
      )
        return new Response("", { status: 400 });
      const ops = [q("DELETE FROM voice_packets WHERE sent<?", now - 4500)];
      for (const item of silenced ? [] : packets) {
        if (
          typeof item?.target !== "string" ||
          typeof item?.data !== "string" ||
          item.data.length > 36000 ||
          item.target === peer
        )
          return deny();
        ops.push(
          q(
            "INSERT INTO voice_packets(room,sender,target,payload,sent) SELECT ?,?,?,?,? WHERE (SELECT COUNT(*) FROM speakers WHERE room=? AND peer IN (?,?) AND seen>?)=2",
            room,
            peer,
            item.target,
            item.data,
            now,
            room,
            peer,
            item.target,
            now - 12000,
          ),
        );
      }
      ops.push(
        q(
          "SELECT id,sender,payload,sent FROM voice_packets WHERE room=? AND target=? AND id>? AND sent>? ORDER BY id DESC LIMIT 48",
          room,
          peer,
          cursor,
          now - 650,
        ),
      );
      const result = await db.batch(ops);
      return Response.json(
        { packets: result.at(-1).results.reverse(), now: Date.now() },
        { headers: { "Cache-Control": "no-store" } },
      );
    }
    if (action === "signal") {
      if (
        typeof body !== "string" ||
        body.length > 20000 ||
        typeof target !== "string" ||
        !/^[a-f0-9]{64}$/.test(target)
      )
        return deny();
      await q(
        "INSERT OR REPLACE INTO signals SELECT ?,?,?,?,? WHERE (SELECT COUNT(*) FROM speakers WHERE room=? AND peer IN (?,?) AND seen>?)=2",
        room,
        peer,
        target,
        body,
        now,
        room,
        peer,
        target,
        now - 12000,
      ).run();
      return Response.json({ ok: true });
    }
    if (action === "leaveVoice") {
      await db.batch([
        q(
          "DELETE FROM voice_packets WHERE room=? AND (sender=? OR target=?)",
          room,
          peer,
          peer,
        ),
        q("DELETE FROM speakers WHERE room=? AND peer=?", room, peer),
        q(
          "DELETE FROM signals WHERE room=? AND (sender=? OR target=?)",
          room,
          peer,
          peer,
        ),
      ]);
      return Response.json({ ok: true });
    }
    const rows = await db.batch([
      q("DELETE FROM signals WHERE sent<?", now - 20000),
      q("DELETE FROM speakers WHERE seen<?", now - 12000),
      q(
        "INSERT OR REPLACE INTO speakers(room,peer,name,seen,muted,username,volume,publicKey,viaRelay,isHost,member) VALUES(?,?,?,?,?,?,?,?,?,?,?)",
        room,
        peer,
        name,
        now,
        muted || silenced ? 1 : 0,
        me?.username || null,
        muted || silenced || !Number.isFinite(volume)
          ? 0
          : Math.min(100, Math.max(0, Math.round(volume))),
        typeof publicKey === "string" && publicKey.length === 88
          ? publicKey
          : null,
        viaRelay ? 1 : 0,
        host ? 1 : 0,
        member,
      ),
      q(
        "SELECT s.peer,s.name,s.member,s.isHost,EXISTS(SELECT 1 FROM room_mutes rm WHERE rm.room=s.room AND rm.member=s.member) AS forced,s.muted,s.volume,s.publicKey,s.viaRelay,p.revision FROM speakers s LEFT JOIN portraits p ON p.username=s.username WHERE s.room=? AND s.seen>?",
        room,
        now - 12000,
      ),
      q("SELECT sender,sdp FROM signals WHERE room=? AND target=?", room, peer),
    ]);
    return Response.json(
      { peer, silenced, peers: rows[3].results, signals: rows[4].results },
      { headers: { "Cache-Control": "no-store" } },
    );
  }
  if (["join", "heartbeat", "createPublic", "createPrivate"].includes(action)) {
    if (host)
      batch.push(q("UPDATE listings SET refreshed=? WHERE room=?", now, room));
    batch.push(
      q(
        "INSERT OR REPLACE INTO guests(room,uid,name,seen,presence,isHost,member,admission,chat_after) SELECT ?,?,?,?,?,?,?,?,COALESCE((SELECT chat_after FROM guests WHERE room=? AND uid=? AND member=? AND presence=? AND seen>? AND ?=1),(SELECT COALESCE(MAX(id),0) FROM messages WHERE room=?)) WHERE EXISTS(SELECT 1 FROM rooms WHERE id=?)",
        room,
        uid,
        name,
        now,
        lease,
        host ? 1 : 0,
        member,
        host ? null : access,
        room,
        uid,
        member,
        lease,
        now - 90000,
        action === "heartbeat" ? 1 : 0,
        room,
        room,
      ),
    );
    if (action === "join")
      batch.push(
        q("DELETE FROM guests WHERE room=? AND seen<?", room, now - 90000),
        q("DELETE FROM messages WHERE room=? AND sent<?", room, now - 86400000),
      );
  }
  if (action === "chatMedia") {
    if (typeof target !== "string") return deny();
    const data = await q(
      "SELECT p.photo AS data FROM guests g JOIN portraits p ON p.username=substr(g.member,3) AND substr(g.member,1,2)=char(117,58) WHERE g.room=? AND p.revision=? AND g.seen>? UNION ALL SELECT p.photo AS data FROM messages m JOIN portraits p ON p.username=m.author WHERE m.room=? AND p.revision=? AND m.sent>? AND m.id>" +
        boundary +
        " UNION ALL SELECT f.data FROM chat_files f JOIN messages m ON m.room=f.room AND m.gif=f.token WHERE f.room=? AND f.token=? AND f.sent>? AND m.id>" +
        boundary +
        " LIMIT 1",
      room,
      target,
      now - 60000,
      room,
      target,
      now - 86400000,
      ...bounds,
      room,
      target,
      now - 86400000,
      ...bounds,
    ).first();
    return Response.json(
      { data: data?.data || "" },
      { headers: { "Cache-Control": "no-store" } },
    );
  }
  if (action === "message") {
    let attachment = null;
    if (file) {
      if (
        typeof file !== "string" ||
        file.length > 1398130 ||
        !/^data:image\/gif;base64,R0lGOD[dl]h[A-Za-z0-9+/]+=*$/.test(file)
      )
        return Response.json(
          { error: "Выберите GIF до 1 МБ." },
          { status: 400 },
        );
      const bytes = atob(file.slice(22, 38));
      const size = (n: number) =>
        bytes.charCodeAt(n) + 256 * bytes.charCodeAt(n + 1);
      if (!size(6) || !size(8) || size(6) > 1600 || size(8) > 1600)
        return Response.json(
          { error: "Максимальный размер GIF — 1600 × 1600." },
          { status: 400 },
        );
      attachment = crypto.randomUUID();
      batch.push(
        q("DELETE FROM chat_files WHERE sent<?", now - 86400000),
        q(
          "INSERT INTO chat_files VALUES(?,?,?,?)",
          attachment,
          room,
          file,
          now,
        ),
      );
    } else if (Number.isInteger(gif) && gif >= 0 && gif < 12)
      attachment = String(gif);
    if (
      attachment ||
      (typeof body === "string" && body.trim() && body.length <= 500)
    )
      batch.push(
        q(
          "INSERT INTO messages(room,uid,name,body,sent,author,gif,isHost,member,client_id) VALUES(?,?,?,?,?,?,?,?,?,?)",
          room,
          uid,
          name,
          attachment ? "" : body,
          now,
          me?.username || null,
          attachment,
          host ? 1 : 0,
          member,
          typeof clientId === "string" && /^[a-f0-9]{24}$/.test(clientId)
            ? clientId
            : null,
        ),
      );
  }
  if (host && action === "finish" && typeof video === "string") {
    const seed = crypto.getRandomValues(new Uint32Array(1))[0] || 1;
    batch.push(
      q(
        "UPDATE rooms SET finished=?,playing=0,position=0,changed=? WHERE id=? AND video=? AND finished=0 AND " +
          guard,
        seed,
        now,
        room,
        video,
        ...auth,
      ),
    );
  }
  if (
    host &&
    action === "control" &&
    typeof video === "string" &&
    video.length < 2048 &&
    /^(?:[\w-]{11}|https:\/\/[^\s]+)$/i.test(video) &&
    Number.isFinite(pos) &&
    typeof title === "string"
  )
    batch.push(
      q(
        "UPDATE rooms SET finished=0,video=?,title=?,position=?,playing=?,changed=? WHERE id=? AND " +
          guard,
        video,
        title.slice(0, 100),
        Math.max(0, pos),
        play ? 1 : 0,
        now,
        room,
        ...auth,
      ),
    );
  batch.push(
    q(
      "SELECT rooms.*,EXISTS(SELECT 1 FROM listings WHERE room=rooms.id) AS listed FROM rooms WHERE id=?",
      room,
    ),
    q(
      "SELECT g.uid,g.name,g.member,g.isHost,p.revision,EXISTS(SELECT 1 FROM room_mutes rm WHERE rm.room=g.room AND rm.member=g.member) AS forced FROM guests g LEFT JOIN portraits p ON p.username=substr(g.member,3) AND substr(g.member,1,2)=char(117,58) WHERE g.room=? AND g.seen>?",
      room,
      now - 60000,
    ),
    q(
      "SELECT m.id,m.client_id,m.name,m.member,m.isHost,m.body,m.sent,m.gif,p.revision,CASE WHEN m.author IS NULL THEN m.uid=? ELSE m.author=? END AS mine FROM messages m LEFT JOIN portraits p ON p.username=m.author WHERE m.room=? AND m.sent>? AND m.id>" +
        boundary +
        " ORDER BY m.id DESC LIMIT 80",
      uid,
      me?.username || null,
      room,
      now - 86400000,
      ...bounds,
    ),
  );
  batch.push(roster());
  let [a, b, c, voice] = (await db.batch(batch)).slice(-4);
  return Response.json(
    {
      host,
      silenced,
      member,
      speakers: voice.results,
      state: a.results[0],
      users: b.results,
      messages: c.results.reverse(),
      now: Date.now(),
    },
    { headers: { "Cache-Control": "no-store" } },
  );
}

export async function GET() {
  const now = Date.now();
  const { results } = await (env as any).DB.prepare(
    `SELECT r.id,r.title,r.video,r.playing,group_concat(g.name,char(31)) AS names
 FROM listings l JOIN rooms r ON r.id=l.room JOIN guests g ON g.room=l.room
 WHERE g.seen>? GROUP BY r.id ORDER BY l.refreshed DESC`,
  )
    .bind(now - 60000)
    .all();
  return Response.json(
    results.map((r: any) => ({
      ...r,
      names: r.names.split(String.fromCharCode(31)),
    })),
    { headers: { "Cache-Control": "no-store" } },
  );
}
