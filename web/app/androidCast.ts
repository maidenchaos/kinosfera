export const hasProjection = () =>
  Number(navigator.userAgent.match(/Kinosfera\/(\d+)/)?.[1]) >= 15;
export function androidScreen(): Promise<MediaStream> {
  const w = window as any;
  return new Promise((resolve, reject) => {
    if (w.kinoFrame) return reject(Error("Busy"));
    const canvas = document.createElement("canvas"),
      ctx = canvas.getContext("2d")!;
    let track: MediaStreamTrack | undefined,
      busy = false;
    const timer = setTimeout(() => end(true), 90000);
    function end(notify: boolean) {
      if (w.kinoFrame !== frame) return;
      clearTimeout(timer);
      delete w.kinoFrame;
      window.removeEventListener("pagehide", leave);
      if (notify) location.assign("kinosfera://screen/stop");
      if (!track) reject(Error("Cancelled"));
      else if (track.readyState !== "ended") {
        track.stop();
        track.dispatchEvent(new Event("ended"));
      }
    }
    function leave() {
      end(true);
    }
    function frame(jpg: string | null) {
      if (!jpg) {
        end(false);
        return false;
      }
      if (busy) return true;
      const img = new Image();
      busy = true;
      img.onload = () => {
        busy = false;
        if (w.kinoFrame !== frame) return;
        if (canvas.width !== img.width || canvas.height !== img.height) {
          canvas.width = img.width;
          canvas.height = img.height;
        }
        ctx.drawImage(img, 0, 0);
        if (!track) {
          try {
            const media = canvas.captureStream(20);
            track = media.getVideoTracks()[0];
            const stop = track.stop.bind(track);
            track.stop = () => {
              stop();
              end(true);
            };
            clearTimeout(timer);
            resolve(media);
          } catch {
            end(true);
          }
        }
      };
      img.onerror = () => end(true);
      img.src = "data:image/jpeg;base64," + jpg;
      return true;
    }
    w.kinoFrame = frame;
    window.addEventListener("pagehide", leave);
    location.assign("kinosfera://screen/start");
  });
}
