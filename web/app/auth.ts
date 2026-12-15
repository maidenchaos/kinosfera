const enc = new TextEncoder();
export const hex = (bytes: ArrayBuffer) =>
  Array.from(new Uint8Array(bytes), (b) =>
    b.toString(16).padStart(2, "0"),
  ).join("");
export async function digest(value: string) {
  return hex(await crypto.subtle.digest("SHA-256", enc.encode(value)));
}
export function cookie(req: Request, key: string) {
  return (
    req.headers
      .get("cookie")
      ?.split(/;\s*/)
      .find((x) => x.startsWith(key + "="))
      ?.slice(key.length + 1) || ""
  );
}
export async function identity(req: Request, q: any) {
  const token = cookie(req, "__Host-kino");
  if (!token) return null;
  return q(
    "SELECT p.name,p.username FROM profiles p JOIN logins l USING(username) WHERE digest=? AND expires>?",
    await digest(token),
    Date.now(),
  ).first();
}
export async function derive(password: string, salt: string) {
  const key = await crypto.subtle.importKey(
    "raw",
    enc.encode(password),
    "PBKDF2",
    false,
    ["deriveBits"],
  );
  return hex(
    await crypto.subtle.deriveBits(
      {
        name: "PBKDF2",
        hash: "SHA-256",
        salt: enc.encode(salt),
        iterations: 100000,
      },
      key,
      256,
    ),
  );
}
export async function googleId(jwt: string, client: string, nonce: string) {
  if (!client || !nonce || !jwt || jwt.length > 8192) return null;
  const [head, body, sig] = jwt.split(".");
  const decode = (v: string) =>
    Uint8Array.from(atob(v.replace(/-/g, "+").replace(/_/g, "/")), (c) =>
      c.charCodeAt(0),
    );
  const parse = (v: string) => JSON.parse(new TextDecoder().decode(decode(v)));
  const h = parse(head),
    p = parse(body);
  if (
    h.alg !== "RS256" ||
    p.aud !== client ||
    !["accounts.google.com", "https://accounts.google.com"].includes(p.iss) ||
    !(p.exp > Date.now() / 1000) ||
    p.nonce !== nonce ||
    !p.sub
  )
    return null;
  const certs: any = await (
    await fetch("https://www.googleapis.com/oauth2/v3/certs")
  ).json();
  const jwk = certs.keys.find((k: any) => k.kid === h.kid);
  const key = await crypto.subtle.importKey(
    "jwk",
    jwk,
    { name: "RSASSA-PKCS1-v1_5", hash: "SHA-256" },
    false,
    ["verify"],
  );
  return (await crypto.subtle.verify(
    "RSASSA-PKCS1-v1_5",
    key,
    decode(sig),
    enc.encode(head + "." + body),
  ))
    ? p.sub
    : null;
}
