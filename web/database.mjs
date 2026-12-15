import { DatabaseSync } from "node:sqlite";
import { mkdirSync, readFileSync, readdirSync } from "node:fs";
const root = process.env.DATA_DIR || "./data";
mkdirSync(root, { recursive: true });
const db = new DatabaseSync(root + "/kino.sqlite");
db.exec("PRAGMA journal_mode=WAL; PRAGMA busy_timeout=5000;");
function transaction(action) {
  db.exec("BEGIN IMMEDIATE");
  try {
    const result = action();
    db.exec("COMMIT");
    return result;
  } catch (e) {
    db.exec("ROLLBACK");
    throw e;
  }
}
transaction(() => {
  db.exec(
    "CREATE TABLE IF NOT EXISTS applied_migrations(name TEXT PRIMARY KEY)",
  );
  for (const file of readdirSync("drizzle")
    .filter((f) => f.endsWith(".sql"))
    .sort()) {
    if (db.prepare("SELECT 1 FROM applied_migrations WHERE name=?").get(file))
      continue;
    db.exec(readFileSync("drizzle/" + file, "utf8"));
    db.prepare("INSERT INTO applied_migrations VALUES(?)").run(file);
  }
});
function statement(sql, args = []) {
  const q = db.prepare(sql);
  return {
    bind: (...v) => statement(sql, v),
    first: () => q.get(...args) ?? null,
    run: () => ({ meta: q.run(...args) }),
    all: () => ({ results: q.all(...args) }),
  };
}
export const env = {
  GOOGLE_CLIENT_ID: process.env.GOOGLE_CLIENT_ID,
  DB: {
    prepare: statement,
    batch: (items) => transaction(() => items.map((q) => q.all())),
  },
};
