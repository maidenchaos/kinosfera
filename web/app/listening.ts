export function audible(v: any, p: any) {
  return !!p && !p.forced && !v.ignored?.has(p.member);
}
export function updateListening(v: any, ignored: Set<string>) {
  v.ignored = ignored;
  for (const p of v.others || []) {
    const enabled = audible(v, p);
    const link = v.links.get(p.peer);
    link?.remote?.getAudioTracks().forEach((track: MediaStreamTrack) => {
      track.enabled = enabled;
    });
    if (!enabled) {
      if (link) link.silent = 0;
      v.bridge?.discard(p.peer);
    }
  }
}
