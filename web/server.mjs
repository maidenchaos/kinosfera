import { createServer } from "node:http";
import { createReadStream, statSync, readFileSync } from "node:fs";
import { resolve, extname } from "node:path";
import * as account from "./app/account/route.ts";
import * as api from "./app/api/route.ts";
import * as find from "./app/find/route.ts";
import * as web from "./app/web/route.ts";
const routes = new Map(
  Object.entries({
    "/account": account,
    "/api": api,
    "/web": web,
    "/find": find,
  }),
);
const types = {
  ".html": "text/html; charset=utf-8",
  ".css": "text/css",
  ".js": "text/javascript",
  ".svg": "image/svg+xml",
  ".jpg": "image/jpeg",
  ".webp": "image/webp",
  ".gif": "image/gif",
  ".mp4": "video/mp4",
  ".txt": "text/plain; charset=utf-8",
  ".json": "application/json",
  ".png": "image/png",
};
const port = Number(process.env.PORT || 3000);
const origin =
  process.env.PUBLIC_ORIGIN ||
  (process.env.RAILWAY_PUBLIC_DOMAIN
    ? "https://" + process.env.RAILWAY_PUBLIC_DOMAIN
    : "http://localhost:" + port);
if (
  process.env.NODE_ENV === "production" &&
  (!origin.startsWith("https://") || !process.env.DATA_DIR)
)
  throw Error("Set HTTPS PUBLIC_ORIGIN and DATA_DIR");
const root = resolve("public");
createServer(async (req, res) => {
  const fail = (code) => {
    res.writeHead(code);
    res.end();
  };
  try {
    const url = new URL(origin + req.url);
    if (url.origin !== origin || !req.url.startsWith("/")) return fail(400);
    const path = url.pathname;
    if (/^\/[a-zA-Z0-9_-]+[.]jpg$/.test(path)) {
      res.setHeader("content-type", "image/svg+xml");
      return res.end(readFileSync(resolve(root, "poster.svg")));
    }
    if (path === "/health") {
      res.end("ok");
      return;
    }
    if (routes.has(path)) {
      const method = req.method;
      if (!["GET", "POST"].includes(method) || !routes.get(path)[method])
        return fail(405);
      if (
        method === "POST" &&
        req.headers.origin &&
        req.headers.origin !== origin
      )
        return fail(403);
      const headers = new Headers();
      for (const key of [
        "content-type",
        "cookie",
        "sec-fetch-site",
        "user-agent",
      ])
        if (req.headers[key]) headers.set(key, req.headers[key]);
      headers.set(
        "x-client-address",
        (process.env.RAILWAY_PUBLIC_DOMAIN && req.headers["x-real-ip"]) ||
          req.socket.remoteAddress,
      );
      let n = 0,
        parts = [];
      for await (const part of req) {
        n += part.length;
        if (n > 2500000) return fail(413);
        parts.push(part);
      }
      const response = await routes
        .get(path)
        [
          method
        ](new Request(url, { method, headers, body: method === "POST" ? Buffer.concat(parts) : undefined }));
      res.writeHead(response.status, {
        ...Object.fromEntries(response.headers),
        "cache-control": "no-store",
      });
      res.end(Buffer.from(await response.arrayBuffer()));
      return;
    }
    if (!["GET", "HEAD"].includes(req.method)) return fail(405);
    const file = resolve(
      root,
      "." + (path === "/" ? "/index.html" : decodeURIComponent(path)),
    );
    if (!file.startsWith(root + "/")) return fail(404);
    const stat = statSync(file, { throwIfNoEntry: false });
    if (!stat?.isFile()) return fail(404);
    const size = stat.size;
    let start = 0,
      end = size - 1;
    res.setHeader(
      "content-type",
      types[extname(file)] || "application/octet-stream",
    );
    res.setHeader("accept-ranges", "bytes");
    res.setHeader("cache-control", "no-cache");
    if (req.headers.range) {
      const m = /^bytes=(\d+)-(\d*)$/.exec(req.headers.range);
      if (!m) return fail(416);
      start = +m[1];
      end = m[2] ? Math.min(+m[2], end) : end;
      if (start > end) return fail(416);
      res.statusCode = 206;
      res.setHeader("content-range", "bytes " + start + "-" + end + "/" + size);
    }
    res.setHeader("content-length", end - start + 1);
    if (req.method === "HEAD" || !size) return res.end();
    createReadStream(file, { start, end })
      .on("error", () => res.destroy())
      .pipe(res);
  } catch (e) {
    if (!res.headersSent) fail(e instanceof SyntaxError ? 400 : 500);
    else res.destroy();
  }
}).listen(port, process.env.BIND || "127.0.0.1", () =>
  console.log("Maidensoul ready", port),
);
