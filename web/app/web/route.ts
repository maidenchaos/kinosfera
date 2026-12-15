export async function GET(req: Request) {
  const query = new URL(req.url).searchParams.get("q")?.trim().slice(0, 100);
  if (!query) return Response.json([]);
  const q = encodeURIComponent(query);
  async function json(url: string): Promise<any> {
    const res = await fetch(url, { signal: AbortSignal.timeout(9000) });
    if (!res.ok) throw Error();
    return res.json();
  }
  const time = (duration: number) =>
    Math.floor(duration / 60) + ":" + String(duration % 60).padStart(2, "0");
  const results = await Promise.allSettled([
    json("https://rutube.ru/api/search/video/?format=json&query=" + q).then(
      (data) =>
        data.results
          .filter(
            (x: any) =>
              !x.is_hidden &&
              !x.is_adult &&
              !x.is_paid &&
              /^[a-f0-9]{32}$/.test(x.id),
          )
          .slice(0, 16)
          .map((x: any) => [
            "https://rutube.ru/play/embed/" + x.id,
            x.title,
            "RUTUBE",
            time(x.duration),
            x.thumbnail_url,
          ]),
    ),
    json(
      "https://api.dailymotion.com/videos?fields=id,title,thumbnail_360_url,duration&limit=12&search=" +
        q,
    ).then((data) =>
      data.list
        .filter((x: any) => /^[a-zA-Z0-9]+$/.test(x.id))
        .map((x: any) => [
          "https://www.dailymotion.com/embed/video/" + x.id,
          x.title,
          "Dailymotion",
          time(x.duration),
          x.thumbnail_360_url,
        ]),
    ),
    json(
      "https://archive.org/advancedsearch.php?q=" +
        encodeURIComponent(
          "collection:feature_films AND title:(" +
            query.replace(/[^\p{L}\p{N} ]/gu, " ") +
            ') AND format:"MPEG4"',
        ) +
        "&fl%5B%5D=identifier,title&rows=10&output=json",
    ).then((data) =>
      data.response.docs
        .filter((x: any) => /^[\w.-]+$/.test(x.identifier))
        .map((x: any) => [
          "https://archive.org/embed/" + x.identifier,
          x.title,
          "Internet Archive",
          "",
          "https://archive.org/services/img/" + x.identifier,
        ]),
    ),
  ]);
  const rows = results.flatMap((r) =>
    r.status === "fulfilled" ? r.value : [],
  );
  return Response.json(rows, {
    headers: { "Cache-Control": "public,max-age=600" },
  });
}
