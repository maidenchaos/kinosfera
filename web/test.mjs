import { mkdtempSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import test from "node:test";
import assert from "node:assert/strict";
test("Private links expire on revocation and do not grant host rights", async (t) => {
  const tmp = mkdtempSync(join(tmpdir(), "kinosfera-"));
  process.env.DATA_DIR = tmp;
  t.after(() => rmSync(tmp, { recursive: true, force: true }));
  const { POST } = await import("./app/api/route.ts");
  const room = crypto.randomUUID().replaceAll("-", "").slice(0, 24);
  async function send(action, x, pass, extra = {}) {
    let r = await POST(
      new Request("https://localhost/api", {
        method: "POST",
        headers: { "content-type": "application/json" },
        body: JSON.stringify({
          action,
          room,
          uid: x.repeat(24),
          owner: x.repeat(48),
          name: "Tester",
          pass,
          presence: x.repeat(48),
          ...extra,
        }),
      }),
    );
    console.log(action, r.status);
    return r.json();
  }
  await send("createPrivate", "a");
  let { token } = await send("makeLink", "a");
  assert(token);
  await send("message", "a", null, { body: "before" });
  await send("message", "a", null, { gif: 2 });
  assert.deepEqual((await send("join", "c", token)).messages, []);
  await send("message", "a", null, { body: "after" });
  const delta = await send("chatDelta", "c", token, { cursor: 0 });
  assert.deepEqual(delta.messages.map(m => m.body), ["after"]);
  assert.deepEqual((await send("chatDelta", "c", token, { cursor: delta.messages[0].id })).messages, []);
  assert.deepEqual(
    (await send("heartbeat", "c", token)).messages.map((m) => m.body),
    ["after"],
  );
  assert.deepEqual((await send("join", "c", token)).messages, []);
  const clock = Date.now();
  const mock = t.mock.method(Date, "now", () => clock + 599000);
  assert.equal((await send("join", "d", token)).host, false);
  mock.mock.mockImplementation(() => clock + 600001);
  assert((await send("join", "e", token)).locked);
  assert.equal((await send("heartbeat", "d", token)).host, false);
  assert.equal((await send("readLink", "a")).token, null);
  mock.mock.restore();
  const { env } = await import("./database.mjs");
  const { digest } = await import("./app/auth.ts");
  const { POST: account } = await import("./app/account/route.ts");
  const accountToken = crypto.randomUUID();
  const run = (sql, ...args) =>
    env.DB.prepare(sql)
      .bind(...args)
      .run();
  run(
    "INSERT INTO profiles VALUES(?,?,?,?,?)",
    "friend",
    "Friend",
    "",
    null,
    null,
  );
  run(
    "INSERT INTO logins VALUES(?,?,?)",
    await digest(accountToken),
    "friend",
    clock + 1000000,
  );
  run(
    "INSERT INTO invitations VALUES(?,?,?,?)",
    room,
    "friend",
    "owner",
    clock,
  );
  const inbox = async () =>
    (
      await account(
        new Request("https://localhost/account", {
          method: "POST",
          headers: {
            "content-type": "application/json",
            cookie: "__Host-kino=" + accountToken,
          },
          body: JSON.stringify({ action: "inbox" }),
        }),
      )
    ).json();
  assert.equal((await inbox()).rooms.length, 1);
  const expired = t.mock.method(Date, "now", () => clock + 600000);
  assert.equal((await inbox()).rooms.length, 0);
  expired.mock.restore();

  assert((await send("join", "b")).locked);
  assert((await send("join", "b", token)).host === false);
  assert((await send("makeLink", "b", token)).locked);
  assert((await send("control", "b", token)).forbidden);
  await send("dropLink", "a");
  assert((await send("join", "b", token)).locked);
});

test("Channel search returns channel names and excludes non-channel paths", async (t) => {
  const { GET } = await import("./app/find/route.ts");
  t.mock.method(globalThis, "fetch", async (url) => {
    if (url.includes("api.ivr.fi"))
      return Response.json([{ login: "DemoGame" }]);
    if (url.includes("kick.com/api"))
      return Response.json({ channels: [{ slug: "demo-live" }] });
    return new Response(
      "<link>https://www.twitch.tv/demo1</link><link>https://kick.com/videos</link>",
    );
  });
  for (const [platform, expected] of [
    ["Kick", ["demo-live"]],
    ["Twitch", ["demo1", "demogame"]],
  ]) {
    const res = await GET(
      new Request("https://localhost/find?platform=" + platform + "&q=demo"),
    );
    assert.deepEqual((await res.json()).sort(), expected);
  }
});
test("VK search returns public video links once and accepts clip links", async (t) => {
  const { GET } = await import("./app/find/route.ts");
  t.mock.method(
    globalThis,
    "fetch",
    async () =>
      new Response(
        '<a href="https://vkvideo.ru/video-52_21">Demo</a><a href="https://vk.com/clip23_77">Clip</a>',
      ),
  );
  const r = await GET(
    new Request("https://localhost/find?platform=vk&q=demo&page=1"),
  );
  const rows = await r.json();
  assert.equal(rows.length, 2);
  assert.match(rows[0][0], /oid=-52&id=21/);
  assert.equal(rows[1][1], "Clip");
});
