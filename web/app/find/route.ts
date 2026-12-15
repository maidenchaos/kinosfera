export async function GET(req: Request) {
  const query = new URL(req.url).searchParams.get("q")?.trim().slice(0, 100);
  if (!query) return Response.json([]);
  const platform = new URL(req.url).searchParams.get("platform");
  if (platform === "Twitch" || platform === "Kick")
    return channels(platform, query);
  try {
    const res = await fetch(
      "https://www.youtube.com/results?hl=ru&search_query=" +
        encodeURIComponent(query),
      {
        headers: { "Accept-Language": "ru" },
        signal: AbortSignal.timeout(7500),
      },
    );
    if (!res.ok) throw Error();
    const html = await res.text(),
      results: string[][] = [];
    for (const text of html.split('"videoRenderer":').slice(1, 36)) {
      let depth = 0,
        quoted = false;
      for (let i = 0; i < Math.min(text.length, 180000); i++) {
        const ch = text[i];
        if (quoted && ch === "\\") {
          i++;
          continue;
        }
        if (ch === '"') quoted = !quoted;
        if (quoted) continue;
        if (ch === "{") depth++;
        if (ch === "}" && --depth === 0) {
          try {
            const v = JSON.parse(text.slice(0, i + 1)),
              name = v.title?.runs?.[0]?.text;
            if (
              name &&
              /^[\w-]{11}$/.test(v.videoId) &&
              !results.some((x) => x[0] === v.videoId)
            )
              results.push([
                v.videoId,
                name,
                v.ownerText?.runs?.[0]?.text || "YouTube",
                v.lengthText?.simpleText || "",
              ]);
          } catch {}
          break;
        }
      }
    }
    if (!results.length) throw Error();
    return Response.json(results, {
      headers: { "cache-control": "public,max-age=600" },
    });
  } catch {
    return Response.json([], { status: 503 });
  }
}

async function channels(platform: string, query: string) {
  const twitch = platform === "Twitch",
    site = twitch ? "twitch.tv" : "kick.com";
  const results = new Set<string>();
  function add(value: any) {
    const n = String(value || "").toLowerCase();
    if (
      /^[a-z0-9_-]{2,40}$/.test(n) &&
      ![
        "directory",
        "videos",
        "search",
        "settings",
        "clips",
        "downloads",
        "login",
        "signup",
        "jobs",
        "about",
        "browse",
        "categories",
        "following",
      ].includes(n)
    )
      results.add(n);
  }
  const search = encodeURIComponent(
    "site:" + site + " " + query.replace(/[^\p{L}\p{N} _-]/gu, " "),
  );
  async function read(url: string) {
    const r = await fetch(url, { signal: AbortSignal.timeout(4200) });
    if (!r.ok) throw Error();
    return r.text();
  }
  const matches = (text: string) => {
    const re = new RegExp(
      "https?://(?:www[.])?" +
        site.replace(".", "[.]") +
        '/([a-z0-9_-]{2,40})/?(?=[?#"\\s<])',
      "ig",
    );
    for (const m of text.matchAll(re)) add(m[1]);
  };
  await Promise.allSettled([
    read("https://www.bing.com/search?format=rss&q=" + search).then(matches),
    read("https://html.duckduckgo.com/html/?q=" + search).then((html) =>
      matches(
        html
          .replace(/%3A/gi, ":")
          .replace(/%2F/gi, "/")
          .replace(/&amp;rut=/g, "?"),
      ),
    ),
    twitch
      ? /^[a-z0-9_]{2,25}$/i.test(query)
        ? read(
            "https://api.ivr.fi/v2/twitch/user?login=" +
              encodeURIComponent(query),
          ).then((s) => add(JSON.parse(s)[0]?.login))
        : null
      : read(
          "https://kick.com/api/search?searched_word=" +
            encodeURIComponent(query),
        ).then((s) => {
          for (const c of JSON.parse(s).channels || [])
            add(c.slug || c.user?.username);
        }),
  ]);
  return Response.json([...results].slice(0, 18), {
    headers: { "Cache-Control": "public,max-age=300" },
  });
}
