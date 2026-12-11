// ERT — voice-narration proxy (Supabase Edge Function, Deno).
//
// POST { text: string, lang?: string, persona?: string }
// -> 200 { audio: "<base64 mp3>", voice: string }
//
// Uses ElevenLabs text-to-speech (eleven_multilingual_v2, handles Arabic
// well) with two curated voices from the project's ElevenLabs account:
// one per guide persona. Key is held server-side (Supabase secret
// ELEVENLABS_API_KEY) — never compiled into the app.
//
// Earlier attempt used Microsoft Edge's free "Read Aloud" voices
// (edge-tts-universal over WebSocket), but Supabase's Deno Edge Runtime
// doesn't fully support the Node http internals that package needs
// (confirmed live: requests hung, logs showed "ClientRequest.options.
// createConnection" not implemented), so that path never actually worked.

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

const MAX_CHARS = 2000;
const ELEVEN_URL = "https://api.elevenlabs.io/v1/text-to-speech";

// One ElevenLabs voice per guide persona (picked from the project's "My
// Voices" library). Medusa reads "Raven Ashcroft — Mysterious and strong".
// Septimius Severus (and any other/future persona) reads "Brad — Confident,
// Calm and Commanding": the user's own cloned "سيبتيموس" voice would have
// been the first choice, but ElevenLabs blocks instant-cloned voices on the
// Text-to-Speech API for this account's current plan (confirmed live: 401
// subscription_required) — usable in their web UI, not via the API.
const VOICE_MEDUSA = "Df0A8fHl2LOO7kDNIlpg";
const VOICE_SEVERUS = "d7KZ4gJXiEWKJV0PMsGG";

function pickVoice(persona: string): string {
  return persona.toLowerCase().includes("medusa") ? VOICE_MEDUSA : VOICE_SEVERUS;
}

// Strip the same markdown/emoji/link noise the old browser-TTS path
// stripped, so numbers/symbols aren't read aloud letter by letter.
function clean(raw: string): string {
  return raw
    .replace(/```[\s\S]*?```/g, " ")
    .replace(/https?:\/\/\S+/g, " ")
    .replace(/^\s*(?:[-*+•▪●◦]|\d+[.)])\s+/gm, "")
    .replace(/[*#_`~>|[\]{}]+/g, " ")
    .replace(/\s+/g, " ")
    .trim();
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  if (req.method !== "POST") return json({ error: "method_not_allowed" }, 405);

  const key = Deno.env.get("ELEVENLABS_API_KEY");
  if (!key) return json({ error: "not_configured" }, 503);

  let body: { text?: unknown; persona?: unknown };
  try {
    body = await req.json();
  } catch {
    return json({ error: "bad_request" }, 400);
  }
  if (typeof body.text !== "string") return json({ error: "bad_request" }, 400);
  const text = clean(body.text).slice(0, MAX_CHARS);
  if (!text) return json({ error: "bad_request" }, 400);
  const persona = typeof body.persona === "string" ? body.persona : "";
  const voice = pickVoice(persona);

  try {
    const r = await fetch(`${ELEVEN_URL}/${voice}`, {
      method: "POST",
      headers: {
        "xi-api-key": key,
        "Content-Type": "application/json",
        Accept: "audio/mpeg",
      },
      body: JSON.stringify({
        text,
        model_id: "eleven_multilingual_v2",
        voice_settings: { stability: 0.5, similarity_boost: 0.75 },
      }),
    });
    if (!r.ok) {
      const t = await r.text();
      console.error("tts: elevenlabs", r.status, t.slice(0, 300));
      return json({ error: "upstream_error" }, 502);
    }
    const buf = new Uint8Array(await r.arrayBuffer());
    let bin = "";
    const CHUNK = 0x8000;
    for (let i = 0; i < buf.length; i += CHUNK) {
      bin += String.fromCharCode(...buf.subarray(i, i + CHUNK));
    }
    return json({ audio: btoa(bin), voice });
  } catch (e) {
    console.error("tts:", String(e));
    return json({ error: "upstream_error" }, 502);
  }
});
