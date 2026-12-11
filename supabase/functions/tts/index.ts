// ERT — free voice-narration proxy (Supabase Edge Function, Deno).
//
// POST { text: string, lang?: string, persona?: string }
// -> 200 { audio: "<base64 mp3>", voice: string }
//
// Uses Microsoft Edge's free "Read Aloud" neural voices via the
// edge-tts-universal package — no API key, no account, no cost. This
// replaces ElevenLabs (paid, credit-limited) for Medusa/Septimius narration
// and gives far fewer Arabic mispronunciations than the on-device browser
// voice the app falls back to when this function is unreachable.

import { EdgeTTS } from "npm:edge-tts-universal@1.4.0";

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

// One Edge neural voice pair (female/male) per app language. Medusa reads
// female; every other current guide (Septimius Severus, future ones) reads
// male. Arabic uses Saudi voices: clear Modern Standard Arabic, the
// register the guides' answers are written in.
const VOICES: Record<string, { female: string; male: string }> = {
  ar: { female: "ar-SA-ZariyahNeural", male: "ar-SA-HamedNeural" },
  en: { female: "en-US-AriaNeural", male: "en-US-GuyNeural" },
  fr: { female: "fr-FR-DeniseNeural", male: "fr-FR-HenriNeural" },
  it: { female: "it-IT-ElsaNeural", male: "it-IT-DiegoNeural" },
  tr: { female: "tr-TR-EmelNeural", male: "tr-TR-AhmetNeural" },
  zh: { female: "zh-CN-XiaoxiaoNeural", male: "zh-CN-YunxiNeural" },
  ru: { female: "ru-RU-SvetlanaNeural", male: "ru-RU-DmitryNeural" },
  ja: { female: "ja-JP-NanamiNeural", male: "ja-JP-KeitaNeural" },
};

function pickVoice(lang: string, persona: string): string {
  const v = VOICES[lang] ?? VOICES.en;
  return persona.toLowerCase().includes("medusa") ? v.female : v.male;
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

  let body: { text?: unknown; lang?: unknown; persona?: unknown };
  try {
    body = await req.json();
  } catch {
    return json({ error: "bad_request" }, 400);
  }
  if (typeof body.text !== "string") return json({ error: "bad_request" }, 400);
  const text = clean(body.text).slice(0, MAX_CHARS);
  if (!text) return json({ error: "bad_request" }, 400);
  const lang = typeof body.lang === "string" ? body.lang.slice(0, 2).toLowerCase() : "ar";
  const persona = typeof body.persona === "string" ? body.persona : "";
  const voice = pickVoice(lang, persona);

  try {
    const tts = new EdgeTTS(text, voice);
    const result = await tts.synthesize();
    const buf = new Uint8Array(await result.audio.arrayBuffer());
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
