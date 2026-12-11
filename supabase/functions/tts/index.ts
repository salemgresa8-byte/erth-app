// ERT — voice-narration proxy (Supabase Edge Function, Deno).
//
// POST { text: string, lang?: string, persona?: string }
// -> 200 { audio: "<base64 mp3>", voice: string, cached: boolean }
//
// ElevenLabs text-to-speech (eleven_multilingual_v2) with one native-Arabic
// voice per guide persona. The key stays server-side (Supabase secret
// ELEVENLABS_API_KEY). Every generated clip is cached in the private
// Storage bucket "tts-cache" (key = SHA-256 of voice + model + text), so a
// repeated sentence (greetings, popular answers) costs no credits again.
//
// Earlier attempts: Microsoft Edge "Read Aloud" voices over WebSocket hung in
// Supabase's Deno runtime; the user's own instant-clone voice is refused by
// the API on the account's plan (401 subscription_required).

const cors = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

function json(body: unknown, status = 200): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...cors, "Content-Type": "application/json" },
  });
}

// ── Abuse guard (same block in chat / tts / diagnose) ───────────────────────
// 1) Browsers on other websites are refused (Origin allow-list). Requests
//    without an Origin (scripts, native apps) still go through 2).
// 2) Per-IP limits: a cheap in-memory burst check per isolate, then an
//    hourly counter in Postgres (public.fn_rate_hit, service role only).
//    IPs are stored only as a truncated SHA-256 hash.
// The guard fails open if the database is unreachable, so an outage of the
// counter never takes the feature down.
const ALLOWED_ORIGINS = [
  /^https:\/\/(www\.)?ert\.ly$/,
  /^https:\/\/([a-z0-9-]+\.)?ert-ly\.pages\.dev$/,
  /^https:\/\/erth-app\.surge\.sh$/,
  /^http:\/\/(localhost|127\.0\.0\.1)(:\d+)?$/,
];
const SB_URL = Deno.env.get("SUPABASE_URL") ?? "";
const SB_KEY = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "";
const burst = new Map<string, { t: number; n: number }>();

function originOk(req: Request): boolean {
  const o = req.headers.get("origin");
  return !o || ALLOWED_ORIGINS.some((r) => r.test(o));
}

function clientIp(req: Request): string {
  return (
    req.headers.get("cf-connecting-ip") ||
    req.headers.get("x-forwarded-for")?.split(",")[0] ||
    "unknown"
  ).trim();
}

async function sha256Hex(s: string): Promise<string> {
  const d = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(s));
  return [...new Uint8Array(d)].map((b) => b.toString(16).padStart(2, "0")).join("");
}

function sbHeaders(extra: Record<string, string> = {}): Record<string, string> {
  return { apikey: SB_KEY, Authorization: `Bearer ${SB_KEY}`, ...extra };
}

/** Increments and returns the counter for [bucket] in the current window. */
async function rateHit(bucket: string, windowSecs: number, inc = 1): Promise<number> {
  if (!SB_URL || !SB_KEY) return 0;
  try {
    const r = await fetch(`${SB_URL}/rest/v1/rpc/fn_rate_hit`, {
      method: "POST",
      headers: sbHeaders({ "Content-Type": "application/json" }),
      body: JSON.stringify({ p_bucket: bucket, p_window_secs: windowSecs, p_inc: inc }),
      signal: AbortSignal.timeout(2500),
    });
    if (!r.ok) {
      console.error("guard: rate rpc", r.status);
      return 0;
    }
    const n = await r.json();
    return typeof n === "number" ? n : 0;
  } catch (e) {
    console.error("guard:", String(e));
    return 0;
  }
}

/** null when the request may proceed, otherwise the refusal to send. */
async function guard(
  req: Request,
  fn: string,
  perMinute: number,
  perHour: number,
): Promise<Response | null> {
  if (!originOk(req)) return json({ error: "forbidden_origin" }, 403);
  const ip = clientIp(req);
  const now = Date.now();
  const b = burst.get(ip);
  if (!b || now - b.t > 60_000) {
    if (burst.size > 5000) burst.clear();
    burst.set(ip, { t: now, n: 1 });
  } else if (++b.n > perMinute) {
    return json({ error: "rate_limited" }, 429);
  }
  const n = await rateHit(`${fn}:${(await sha256Hex(ip)).slice(0, 24)}`, 3600);
  if (n > perHour) return json({ error: "rate_limited" }, 429);
  return null;
}
// ─────────────────────────────────────────────────────────────────────────────

const MAX_CHARS = 1200;
const MODEL = "eleven_multilingual_v2";
const ELEVEN_URL = "https://api.elevenlabs.io/v1/text-to-speech";
// ElevenLabs bills per character and the account is close to its monthly
// allowance: cap the characters sent per 30-day window so it never runs into
// paid overage. Past the cap the app falls back to the browser voice.
// Cache hits cost nothing and are not counted.
const MONTHLY_CHARS = Number(Deno.env.get("TTS_MONTHLY_CHARS") ?? "7000");

// Native Modern-Standard-Arabic voices from the ElevenLabs library:
// Septimius Severus — "Abdullah - Dramatic Bass" (deep, heavy male voice);
// Medusa — "Wiam - Confident" (warm, clear MSA articulation).
const VOICE_SEVERUS = Deno.env.get("TTS_VOICE_SEVERUS") ?? "XdoLPWNt7ytn6BtU4FBf";
const VOICE_MEDUSA = Deno.env.get("TTS_VOICE_MEDUSA") ?? "R5kMoWNNTn84ezIJA53m";

function pickVoice(persona: string): { id: string; settings: Record<string, number> } {
  return persona.toLowerCase().includes("medusa")
    ? { id: VOICE_MEDUSA, settings: { stability: 0.55, similarity_boost: 0.8, style: 0.15 } }
    : { id: VOICE_SEVERUS, settings: { stability: 0.6, similarity_boost: 0.85, style: 0.2 } };
}

// Strip markdown, links, list markers and emoji so nothing is read out
// symbol by symbol.
function clean(raw: string): string {
  return raw
    .replace(/```[\s\S]*?```/g, " ")
    .replace(/https?:\/\/\S+/g, " ")
    .replace(/^\s*(?:[-*+•▪●◦]|\d+[.)])\s+/gm, "")
    .replace(/[*#_`~>|[\]{}]+/g, " ")
    .replace(/\p{Extended_Pictographic}/gu, " ")
    .replace(/\s+/g, " ")
    .trim();
}

function toBase64(buf: Uint8Array): string {
  let bin = "";
  const CHUNK = 0x8000;
  for (let i = 0; i < buf.length; i += CHUNK) {
    bin += String.fromCharCode(...buf.subarray(i, i + CHUNK));
  }
  return btoa(bin);
}

async function cacheGet(path: string): Promise<Uint8Array | null> {
  if (!SB_URL || !SB_KEY) return null;
  try {
    const r = await fetch(`${SB_URL}/storage/v1/object/tts-cache/${path}`, {
      headers: sbHeaders(),
      signal: AbortSignal.timeout(4000),
    });
    if (!r.ok) {
      await r.body?.cancel();
      return null;
    }
    return new Uint8Array(await r.arrayBuffer());
  } catch {
    return null;
  }
}

async function cachePut(path: string, audio: ArrayBuffer): Promise<void> {
  if (!SB_URL || !SB_KEY) return;
  try {
    const r = await fetch(`${SB_URL}/storage/v1/object/tts-cache/${path}`, {
      method: "POST",
      headers: sbHeaders({ "Content-Type": "audio/mpeg", "x-upsert": "true" }),
      body: audio,
      signal: AbortSignal.timeout(6000),
    });
    if (!r.ok) console.error("tts: cache put", r.status, (await r.text()).slice(0, 200));
  } catch (e) {
    console.error("tts: cache put", String(e));
  }
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  if (req.method !== "POST") return json({ error: "method_not_allowed" }, 405);

  const key = Deno.env.get("ELEVENLABS_API_KEY");
  if (!key) return json({ error: "not_configured" }, 503);

  const refused = await guard(req, "tts", 20, 150);
  if (refused) return refused;

  let body: { text?: unknown; persona?: unknown };
  try {
    body = await req.json();
  } catch {
    return json({ error: "bad_request" }, 400);
  }
  if (typeof body.text !== "string") return json({ error: "bad_request" }, 400);
  const text = clean(body.text).slice(0, MAX_CHARS);
  if (!text) return json({ error: "bad_request" }, 400);
  const voice = pickVoice(typeof body.persona === "string" ? body.persona : "");

  const path = `${(await sha256Hex(`${voice.id}|${MODEL}|${text}`)).slice(0, 40)}.mp3`;
  const hit = await cacheGet(path);
  if (hit) return json({ audio: toBase64(hit), voice: voice.id, cached: true });

  const used = await rateHit("tts:chars", 2_592_000, text.length);
  if (used > MONTHLY_CHARS) return json({ error: "budget_exhausted" }, 429);

  try {
    const r = await fetch(`${ELEVEN_URL}/${voice.id}?output_format=mp3_44100_64`, {
      method: "POST",
      headers: {
        "xi-api-key": key,
        "Content-Type": "application/json",
        "Accept": "audio/mpeg",
      },
      body: JSON.stringify({
        text,
        model_id: MODEL,
        voice_settings: { ...voice.settings, use_speaker_boost: true },
      }),
      signal: AbortSignal.timeout(25_000),
    });
    if (!r.ok) {
      const t = await r.text();
      console.error("tts: elevenlabs", r.status, t.slice(0, 300));
      return json({ error: "upstream_error" }, 502);
    }
    const raw = await r.arrayBuffer();
    await cachePut(path, raw);
    const audio = new Uint8Array(raw);
    return json({ audio: toBase64(audio), voice: voice.id, cached: false });
  } catch (e) {
    console.error("tts:", String(e));
    return json({ error: "upstream_error" }, 502);
  }
});
