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
  async function send(action, x, pass) {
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
        }),
      }),
    );
    console.log(action, r.status);
    return r.json();
  }
  await send("createPrivate", "a");
  let { token } = await send("makeLink", "a");
  assert(token);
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
