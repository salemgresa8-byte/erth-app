// ERT — artifact condition diagnosis (Supabase Edge Function, Deno).
//
// POST { image: <base64>, mime: "image/jpeg", lang: "ar" | "en" }
// → 200 { status, material, damages[], overall_severity, overall_confidence,
//         summary, first_aid[], avoid[] }
//
// The vision-model key never ships to the browser. Set it from a local,
// gitignored env file:
//   supabase secrets set --env-file supabase/functions/.env
//   supabase functions deploy diagnose
// Optional: DIAGNOSE_MODEL (any OpenRouter vision model).

const OPENROUTER_URL = "https://openrouter.ai/api/v1/chat/completions";
// Free vision models, tried in order after DIAGNOSE_MODEL (comma-separated):
// providers retire or rate-limit free models, so one failure must not take
// the whole service down.
const DEFAULT_MODELS = [
  "openrouter/free",
  "nvidia/nemotron-3.5-super-vl:free",
  "google/gemma-4-31b-it:free",
];
const MAX_IMAGE_BYTES = 5 * 1024 * 1024;
const ALLOWED_MIME = new Set(["image/jpeg", "image/png", "image/webp"]);

const DAMAGE_TYPES = [
  "cracks",
  "erosion",
  "salt",
  "missing_parts",
  "biological_growth",
  "discoloration",
  "other",
] as const;
const SEVERITIES = ["low", "medium", "critical"] as const;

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
async function rateHit(bucket: string, windowSecs: number): Promise<number> {
  if (!SB_URL || !SB_KEY) return 0;
  try {
    const r = await fetch(`${SB_URL}/rest/v1/rpc/fn_rate_hit`, {
      method: "POST",
      headers: sbHeaders({ "Content-Type": "application/json" }),
      body: JSON.stringify({ p_bucket: bucket, p_window_secs: windowSecs }),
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

function systemPrompt(lang: "ar" | "en"): string {
  const language = lang === "ar" ? "Modern Standard Arabic" : "English";
  return `You are a cultural-heritage conservation assistant. You look at ONE photo of an artifact or monument and write a short, practical condition report for a restorer.
Reply with a single JSON object only, no prose, using exactly this shape:
{
  "status": "ok" | "unclear" | "not_artifact",
  "unclear_reason": string,               // only when status != "ok"
  "material": { "name": string, "confidence": number },   // 0..1
  "damages": [ { "type": ${DAMAGE_TYPES.map((t) => `"${t}"`).join(" | ")},
                 "label": string, "location": string,
                 "severity": "low" | "medium" | "critical",
                 "confidence": number } ],
  "overall_severity": "low" | "medium" | "critical",
  "overall_confidence": number,
  "summary": string,                      // max 2 sentences
  "first_aid": [string],                  // 2-5 safe, reversible first-aid steps
  "avoid": [string]                       // 2-4 things NOT to do
}
Rules:
- All human-readable strings in ${language}.
- Use "unclear" if the photo is blurry, too dark, too far, or the surface is not visible; use "not_artifact" if no artifact/monument is shown.
- Only report damage you can actually see; lower the confidence when unsure.
- Recommend minimal, reversible, non-invasive first aid (documentation, stabilisation, shelter, gentle dry cleaning). Never recommend irreversible chemical treatment without a conservator.`;
}

function clamp01(v: unknown): number {
  const n = typeof v === "number" ? v : Number(v);
  return Number.isFinite(n) ? Math.min(1, Math.max(0, n)) : 0;
}

function str(v: unknown, max = 400): string {
  return typeof v === "string" ? v.trim().slice(0, max) : "";
}

function strList(v: unknown, maxItems: number): string[] {
  return Array.isArray(v) ? v.map((x) => str(x, 300)).filter(Boolean).slice(0, maxItems) : [];
}

function pick<T extends string>(v: unknown, allowed: readonly T[], fallback: T): T {
  return allowed.includes(v as T) ? (v as T) : fallback;
}

/** Validates the model output into a fixed shape (never trust raw output). */
function normalize(raw: Record<string, unknown>) {
  const status = pick(raw.status, ["ok", "unclear", "not_artifact"] as const, "unclear");
  const material = (raw.material ?? {}) as Record<string, unknown>;
  const damages = Array.isArray(raw.damages) ? raw.damages : [];
  return {
    status,
    unclear_reason: str(raw.unclear_reason),
    material: { name: str(material.name, 120), confidence: clamp01(material.confidence) },
    damages: damages.slice(0, 8).map((d) => {
      const o = (d ?? {}) as Record<string, unknown>;
      return {
        type: pick(o.type, DAMAGE_TYPES, "other"),
        label: str(o.label, 120),
        location: str(o.location, 160),
        severity: pick(o.severity, SEVERITIES, "medium"),
        confidence: clamp01(o.confidence),
      };
    }),
    overall_severity: pick(raw.overall_severity, SEVERITIES, "medium"),
    overall_confidence: clamp01(raw.overall_confidence),
    summary: str(raw.summary, 600),
    first_aid: strList(raw.first_aid, 6),
    avoid: strList(raw.avoid, 5),
  };
}

function extractJson(text: string): Record<string, unknown> | null {
  const start = text.indexOf("{");
  const end = text.lastIndexOf("}");
  if (start < 0 || end <= start) return null;
  try {
    return JSON.parse(text.slice(start, end + 1));
  } catch {
    return null;
  }
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  if (req.method !== "POST") return json({ error: "method_not_allowed" }, 405);

  const key = Deno.env.get("OPENROUTER_API_KEY");
  if (!key) return json({ error: "not_configured" }, 503);

  const refused = await guard(req, "diagnose", 10, 60);
  if (refused) return refused;

  let body: { image?: unknown; mime?: unknown; lang?: unknown };
  try {
    body = await req.json();
  } catch {
    return json({ error: "bad_request" }, 400);
  }
  const image = typeof body.image === "string" ? body.image : "";
  const mime = typeof body.mime === "string" && ALLOWED_MIME.has(body.mime) ? body.mime : "image/jpeg";
  const lang = body.lang === "en" ? "en" : "ar";
  if (!image || !/^[A-Za-z0-9+/=]+$/.test(image)) return json({ error: "bad_image" }, 400);
  if (image.length * 0.75 > MAX_IMAGE_BYTES) return json({ error: "image_too_large" }, 413);

  const models = [
    ...(Deno.env.get("DIAGNOSE_MODEL") || "").split(",").map((m) => m.trim()).filter(Boolean),
    ...DEFAULT_MODELS,
  ];
  // Requests are cut at ~60 s upstream: cap each model and the whole loop.
  const started = Date.now();
  let reached = false;
  for (const model of [...new Set(models)]) {
    if (Date.now() - started > 40_000) break;
    let r: Response;
    try {
      r = await fetch(OPENROUTER_URL, {
        method: "POST",
        headers: {
          Authorization: `Bearer ${key}`,
          "Content-Type": "application/json",
          "X-Title": "ERT Heritage Diagnosis",
        },
        body: JSON.stringify({
          model,
          temperature: 0.2,
          max_tokens: 2500,
          reasoning: { exclude: true },
          response_format: { type: "json_object" },
          messages: [
            { role: "system", content: systemPrompt(lang) },
            {
              role: "user",
              content: [
                { type: "text", text: "Diagnose the condition of this artifact." },
                { type: "image_url", image_url: { url: `data:${mime};base64,${image}` } },
              ],
            },
          ],
        }),
        signal: AbortSignal.timeout(20_000),
      });
    } catch (e) {
      console.error("diagnose: upstream unreachable", model, e);
      continue;
    }
    reached = true;
    if (!r.ok) {
      console.error("diagnose: upstream status", model, r.status, await r.text().catch(() => ""));
      continue;
    }
    const data = await r.json().catch(() => null);
    const content = data?.choices?.[0]?.message?.content;
    const parsed = typeof content === "string" ? extractJson(content) : null;
    if (parsed) return json(normalize(parsed));
    console.error("diagnose: unparseable output", model);
  }
  return json({ error: reached ? "upstream_error" : "upstream_unreachable" }, 502);
});
