export const publicOrigin = "https://kinosfera.maidenchaos.workers.dev";
export const legacyOrigin = "https://kinosfera-8vm42.ambercouch32.chatgpt.site";
export function invitation(room: string) {
  return location.origin + "/?room=" + room;
}
export function moveToPublicSite() {
  if (
    location.origin !== legacyOrigin ||
    navigator.userAgent.includes("Kinosfera/")
  )
    return false;
  const room = new URLSearchParams(location.search).get("room");
  // Preserve the local ownership key for legacy guest-created sessions.
  if (
    room &&
    /^[a-f0-9]{24}$/.test(room) &&
    (localStorage.getItem("host-" + room) ||
      sessionStorage.getItem("host-" + room))
  )
    return false;
  location.replace(publicOrigin + "/" + location.search + location.hash);
  return true;
}
