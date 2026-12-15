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
