export function vkUrl(text: string) {
  const key = text.match(/^vk:(-?\d+)_(\d+)$/);
  let id = key?.[2],
    oid = key?.[1],
    hash = "";
  if (!key) {
    const u = new URL(text);
    if (
      !/^(?:(?:www|m)\.)?(vk\.com|vk\.ru|vkvideo\.ru|vkvideo\.com)$/.test(
        u.hostname,
      )
    )
      return "";
    const m = (u.searchParams.get("z") || u.pathname).match(
      /(?:video|clip)(-?\d+)_(\d+)/,
    );
    oid = m?.[1] || u.searchParams.get("oid") || "";
    id = m?.[2] || u.searchParams.get("id") || "";
    hash = u.searchParams.get("hash") || "";
  }
  if (!/^-?\d+$/.test(oid || "") || !/^\d+$/.test(id || "")) throw Error();
  return (
    "https://vkvideo.ru/video_ext.php?oid=" +
    oid +
    "&id=" +
    id +
    "&js_api=1" +
    (hash ? "&hash=" + encodeURIComponent(hash) : "")
  );
}
export function liveUrl(input: string, service = "") {
  let raw = input.trim();
  if (service && !raw.includes("/"))
    raw =
      (service === "Twitch" ? "https://twitch.tv/" : "https://kick.com/") + raw;
  if (/^(www[.])?(twitch[.]tv|kick[.]com)\//i.test(raw)) raw = "https://" + raw;
  const u = new URL(raw);
  const site = u.hostname.replace(/^(www|m)[.]/, "");
  if (!["kick.com", "twitch.tv"].includes(site)) return "";
  const ch = u.pathname.replace(/^\/|\/$/g, "").toLowerCase();
  if (
    !/^[a-z0-9_-]{1,40}$/.test(ch) ||
    ["videos", "directory", "clips", "settings", "search"].includes(ch)
  )
    throw Error();
  return "https://" + site + "/" + ch;
}
export const live = (v: string) =>
  /^https:\/\/(twitch[.]tv|kick[.]com)\/[a-z0-9_-]{1,40}$/.test(v);
export const isEmbed = (url: string) =>
  live(url) ||
  /^https:\/\/(?:vkvideo\.ru\/video_ext\.php\?|rutube\.ru\/play\/embed\/[a-f0-9]{32}$|www\.dailymotion\.com\/embed\/video\/[a-zA-Z0-9]+$|archive\.org\/embed\/[\w.-]+$)/.test(
    url,
  );
export function source(url: string) {
  if (live(url)) return url.includes("twitch.tv/") ? "Twitch" : "Kick";
  if (url.length === 11) return "YouTube";
  if (!isEmbed(url)) return "Видео по ссылке";
  return url.includes("vkvideo.ru/")
    ? "VK Видео"
    : url.includes("rutube.ru/")
      ? "RUTUBE"
      : url.includes("dailymotion.com/")
        ? "Dailymotion"
        : "Internet Archive";
}
export function sharedVideo(key: string) {
  if (/^vk:-?\d+_\d+$/.test(key)) return vkUrl(key);
  if (/^ru:[a-f0-9]{32}$/.test(key))
    return "https://rutube.ru/play/embed/" + key.slice(3);
  if (/^dm:[a-zA-Z0-9]+$/.test(key))
    return "https://www.dailymotion.com/embed/video/" + key.slice(3);
  if (/^ia:[\w.-]+$/.test(key))
    return "https://archive.org/embed/" + key.slice(3);
  return /^[\w-]{11}$/.test(key) ? key : "";
}
export function normalizeVideo(text: string) {
  const u = new URL(text.trim());
  if (u.protocol !== "https:") throw Error();
  const channel = liveUrl(u.href);
  if (channel) return channel;
  const vk = vkUrl(u.href);
  if (vk) return vk;
  const host = u.hostname.replace(/^(www|m)\./, "");
  const parts = u.pathname.split("/").filter(Boolean);
  if (["youtube.com", "youtu.be", "youtube-nocookie.com"].includes(host)) {
    const key = u.searchParams.get("v") || parts.at(-1) || "";
    if (!/^[\w-]{11}$/.test(key)) throw Error();
    return key;
  }
  if (isEmbed(u.href)) return u.href;
  let v = "";
  if (host === "rutube.ru") v = sharedVideo("ru:" + parts.at(-1));
  else if (host === "dailymotion.com" || host === "dai.ly")
    v = sharedVideo("dm:" + parts.at(-1)?.split("_")[0]);
  else if (host === "archive.org") v = sharedVideo("ia:" + parts[1]);
  else if (
    /\.(mp4|webm|mov|m4v)$/i.test(u.pathname) ||
    ![
      "google.com",
      "google.ru",
      "ivi.ru",
      "kinopoisk.ru",
      "okko.tv",
      "wink.ru",
    ].includes(host)
  )
    return u.href;
  if (!v) throw Error();
  return v;
}
export function searchService(provider: string, q: string) {
  const query = encodeURIComponent(q.trim());
  const native = navigator.userAgent.includes("Kinosfera/6");
  const routes: Record<string, string> = {
    Google: "google",
    YouTube: "yt",
    "VK Видео": "vk",
  };
  if (native) {
    location.assign("/search-" + routes[provider] + "?q=" + query);
    return;
  }
  const links: Record<string, string> = {
    Google: "https://www.google.com/search?hl=ru&tbm=vid&q=",
    YouTube: "https://www.youtube.com/results?search_query=",
    "VK Видео": "https://vkvideo.ru/?q=",
  };
  window.open(links[provider] + query, "_blank", "noopener,noreferrer");
}
