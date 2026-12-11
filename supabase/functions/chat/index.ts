// ERT — AI guide chat proxy (Supabase Edge Function, Deno).
//
// POST { messages: [{ role: "system"|"user"|"assistant", content: string }] }
// → 200 { content: string }
//
// Keeps the OpenRouter key server-side (Supabase secret OPENROUTER_API_KEY).
// Optional CHAT_MODELS: comma-separated OpenRouter models, tried in order.

const OPENROUTER_URL = "https://openrouter.ai/api/v1/chat/completions";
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
const HEDGE_MS = 7_000;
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

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  if (req.method !== "POST") return json({ error: "method_not_allowed" }, 405);

  const key = Deno.env.get("OPENROUTER_API_KEY");
  if (!key) return json({ error: "not_configured" }, 503);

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
  const content = await race(list, messages, key);
  if (content) return json({ content });
  return json({ error: "upstream_error" }, 502);
});

type Msg = { role: string; content: string };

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
