export async function GET(req: Request) {
  const query = new URL(req.url).searchParams.get("q")?.trim().slice(0, 100);
  if (!query) return Response.json([]);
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
