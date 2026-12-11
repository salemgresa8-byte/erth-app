// ERT — AI guide chat proxy (Supabase Edge Function, Deno).
//
// POST { messages: [{ role: "system"|"user"|"assistant", content: string }] }
// → 200 { content: string }
//
// Keeps the OpenRouter key server-side (Supabase secret OPENROUTER_API_KEY).
// Optional CHAT_MODELS: comma-separated OpenRouter models, tried in order.

const OPENROUTER_URL = "https://openrouter.ai/api/v1/chat/completions";
// Groq (free tier, ~1 s answers) is tried first when GROQ_API_KEY is set;
// the OpenRouter free models below are the fallback. Qwen keeps closest to
// the reference text in Arabic; gpt-oss-120b is the second choice.
const GROQ_URL = "https://api.groq.com/openai/v1/chat/completions";
const GROQ_MODELS = ["qwen/qwen3.8-27b", "openai/gpt-oss-120b"];
// Free models only (the account has no credits). Measured 2026-12-11 with
// reasoning disabled: nemotron-3-ultra and openrouter/free answer Arabic in
// ~3 s; the Gemma free pool is often rate-limited (429).
const DEFAULT_MODELS = [
  "nvidia/nemotron-3-ultra-550b-a55b:free",
  "openrouter/free",
  "meta/muse-ember-1.1:free",
  "google/gemma-4-31b-it:free",
];
// Start the next model if the current one has not answered by then; the
// first usable answer wins and the rest are aborted.
const HEDGE_MS = 5_000;
// Answers are cached for a week: the quick-question chips and repeated
// demo questions come back instantly instead of using a free-model request.
const CACHE_TTL_MS = 7 * 24 * 3600 * 1000;
const REFERS_BACK =
  /\b(more|that|this|it|them|those|again)\b|ذلك|ذلكم|هذا|هذه|تلك|هؤلاء|أكثر|اكثر|المزيد|عنه|عنها|عنهم/i;
const MODEL_TIMEOUT_MS = 30_000;
const TOTAL_BUDGET_MS = 45_000; // under the app's 60 s wait
const MAX_MESSAGES = 12;
const MAX_CHARS = 6000;
const ROLES = new Set(["system", "user", "assistant"]);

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

async function cachedAnswer(k: string): Promise<string | null> {
  if (!SB_URL || !SB_KEY) return null;
  try {
    const r = await fetch(`${SB_URL}/rest/v1/chat_cache?key=eq.${k}&select=content,created_at`, {
      headers: sbHeaders(),
      signal: AbortSignal.timeout(2500),
    });
    if (!r.ok) return null;
    const rows = await r.json();
    const row = Array.isArray(rows) ? rows[0] : null;
    if (!row || typeof row.content !== "string") return null;
    if (Date.now() - Date.parse(row.created_at) > CACHE_TTL_MS) return null;
    return row.content;
  } catch {
    return null;
  }
}

async function storeAnswer(k: string, content: string): Promise<void> {
  if (!SB_URL || !SB_KEY) return;
  try {
    const r = await fetch(`${SB_URL}/rest/v1/chat_cache`, {
      method: "POST",
      headers: sbHeaders({
        "Content-Type": "application/json",
        Prefer: "resolution=merge-duplicates,return=minimal",
      }),
      body: JSON.stringify({ key: k, content, created_at: new Date().toISOString() }),
      signal: AbortSignal.timeout(2500),
    });
    if (!r.ok) console.error("chat: cache put", r.status);
  } catch (e) {
    console.error("chat: cache put", String(e));
  }
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  if (req.method !== "POST") return json({ error: "method_not_allowed" }, 405);

  const key = Deno.env.get("OPENROUTER_API_KEY") ?? "";
  const groqKey = Deno.env.get("GROQ_API_KEY") ?? "";
  if (!key && !groqKey) return json({ error: "not_configured" }, 503);

  const refused = await guard(req, "chat", 30, 300);
  if (refused) return refused;

  let body: { messages?: unknown };
  try {
    body = await req.json();
  } catch {
    return json({ error: "bad_request" }, 400);
  }
  if (!Array.isArray(body.messages) || body.messages.length === 0) {
    return json({ error: "bad_request" }, 400);
  }
  const messages = body.messages
    .slice(-MAX_MESSAGES)
    .map((m) => m as { role?: unknown; content?: unknown })
    .filter((m) => typeof m.role === "string" && ROLES.has(m.role) && typeof m.content === "string")
    .map((m) => ({ role: m.role as string, content: (m.content as string).slice(0, MAX_CHARS) }));
  if (messages.length === 0) return json({ error: "bad_request" }, 400);

  const models = (Deno.env.get("CHAT_MODELS") || "")
    .split(",")
    .map((s) => s.trim())
    .filter(Boolean);
  const list = models.length ? models : DEFAULT_MODELS;
  // Cache by (system prompt + latest question): the system prompt already
  // holds the reference text for that question, so the answer does not
  // depend on earlier turns, except for follow-ups that point back at them
  // ("tell me more", "what about that?"), which are never cached.
  const last = messages[messages.length - 1];
  const system = messages.find((m) => m.role === "system")?.content ?? "";
  const cacheable = last.role === "user" && !REFERS_BACK.test(last.content);
  const cacheKey = cacheable
    ? (await sha256Hex(JSON.stringify([list, system, last.content.trim()]))).slice(0, 40)
    : "";
  if (cacheKey) {
    const hit = await cachedAnswer(cacheKey);
    if (hit) return json({ content: hit, cached: true });
  }
  const content =
    (groqKey ? await viaGroq(messages, groqKey) : null) ??
    (key ? await race(list, messages, key) : null);
  if (content) {
    if (cacheKey) await storeAnswer(cacheKey, content);
    return json({ content });
  }
  return json({ error: "upstream_error" }, 502);
});

type Msg = { role: string; content: string };

// One Groq call: reasoning off (Qwen) or minimal and hidden (gpt-oss), so
// the whole budget goes to the answer.
async function askGroq(model: string, messages: Msg[], key: string): Promise<string> {
  const extra = model.startsWith("qwen/")
    ? { reasoning_effort: "none" }
    : model.startsWith("openai/gpt-oss")
    ? { reasoning_effort: "low", include_reasoning: false }
    : {};
  const r = await fetch(GROQ_URL, {
    method: "POST",
    headers: { Authorization: `Bearer ${key}`, "Content-Type": "application/json" },
    body: JSON.stringify({ model, messages, temperature: 0.2, max_tokens: 900, ...extra }),
    signal: AbortSignal.timeout(12_000),
  });
  if (!r.ok) throw new Error(`groq ${model} ${r.status} ${(await r.text()).slice(0, 150)}`);
  const data = await r.json();
  const raw = data?.choices?.[0]?.message?.content;
  const content = typeof raw === "string" ? raw.replace(/<think>[\s\S]*?<\/think>/g, "").trim() : "";
  if (content) return content;
  throw new Error(`groq ${model} empty (${data?.choices?.[0]?.finish_reason})`);
}

async function viaGroq(messages: Msg[], key: string): Promise<string | null> {
  for (const model of GROQ_MODELS) {
    try {
      return await askGroq(model, messages, key);
    } catch (e) {
      console.error("chat:", String(e));
    }
  }
  return null;
}

// One model call. Reasoning is switched off: with it on, free reasoning
// models spent the whole token budget thinking and returned content: null,
// or ran past the timeout. Models that refuse to disable it get a retry
// with reasoning hidden instead.
async function ask(model: string, messages: Msg[], key: string, signal: AbortSignal): Promise<string> {
  const modes: { enabled?: boolean; exclude?: boolean }[] = [{ enabled: false }, { exclude: true }];
  for (const reasoning of modes) {
    const r = await fetch(OPENROUTER_URL, {
      method: "POST",
      headers: {
        Authorization: `Bearer ${key}`,
        "Content-Type": "application/json",
        "X-Title": "ERT Libyan Heritage",
      },
      body: JSON.stringify({
        model,
        messages,
        temperature: 0.2, // grounded answers: stay close to the reference
        max_tokens: reasoning.exclude ? 4000 : 1500,
        reasoning,
      }),
      signal,
    });
    if (r.status === 400 && reasoning.enabled === false) {
      const t = await r.text();
      if (/reasoning/i.test(t)) continue; // mandatory reasoning: retry
      throw new Error(`${model} 400 ${t.slice(0, 200)}`);
    }
    if (!r.ok) throw new Error(`${model} ${r.status}`);
    const data = await r.json();
    const content = data?.choices?.[0]?.message?.content;
    if (typeof content === "string" && content.trim()) return content.trim();
    throw new Error(`${model} empty (${data?.choices?.[0]?.finish_reason})`);
  }
  throw new Error(`${model} no usable mode`);
}

// Staggered race: model i starts when model i-1 fails or after HEDGE_MS.
function race(models: string[], messages: Msg[], key: string): Promise<string | null> {
  return new Promise((resolve) => {
    const ctrls: AbortController[] = [];
    let next = 0, running = 0, done = false;
    let hedge: number | undefined;
    const finish = (v: string | null) => {
      if (done) return;
      done = true;
      clearTimeout(hedge);
      clearTimeout(budget);
      ctrls.forEach((c) => c.abort());
      resolve(v);
    };
    const budget = setTimeout(() => finish(null), TOTAL_BUDGET_MS);
    const launch = () => {
      if (done) return;
      clearTimeout(hedge);
      if (next >= models.length) {
        if (running === 0) finish(null);
        return;
      }
      const model = models[next++];
      const c = new AbortController();
      ctrls.push(c);
      const t = setTimeout(() => c.abort(), MODEL_TIMEOUT_MS);
      running++;
      ask(model, messages, key, c.signal)
        .then(finish)
        .catch((e) => {
          if (!done) console.error("chat:", String(e));
          running--;
          launch(); // failed: start the next one now
        })
        .finally(() => clearTimeout(t));
      hedge = setTimeout(launch, HEDGE_MS);
    };
    launch();
  });
}
