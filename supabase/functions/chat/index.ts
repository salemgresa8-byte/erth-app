// ERT — AI guide chat proxy (Supabase Edge Function, Deno).
//
// POST { messages: [{ role: "system"|"user"|"assistant", content: string }] }
// → 200 { content: string }
//
// Keeps the OpenRouter key server-side (Supabase secret OPENROUTER_API_KEY).
// Optional CHAT_MODELS: comma-separated OpenRouter models, tried in order.

const OPENROUTER_URL = "https://openrouter.ai/api/v1/chat/completions";
// Free models only (the account has no credits). openrouter/free routes to
// whichever free model is available; the rest are explicit fallbacks.
const DEFAULT_MODELS = [
  "openrouter/free",
  "google/gemma-4-31b-it:free",
  "nvidia/nemotron-3-ultra-550b-a55b:free",
];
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
  const started = Date.now();
  for (const model of models.length ? models : DEFAULT_MODELS) {
    if (Date.now() - started > 40_000) break; // stay under the ~60 s cut-off
    try {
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
          max_tokens: 1500,
          reasoning: { exclude: true },
        }),
        signal: AbortSignal.timeout(18_000), // 3 models fit the app's 60 s wait
      });
      if (!r.ok) {
        console.error("chat:", model, r.status);
        continue;
      }
      const data = await r.json();
      const content = data?.choices?.[0]?.message?.content;
      if (typeof content === "string" && content.trim()) {
        return json({ content: content.trim() });
      }
    } catch (e) {
      console.error("chat:", model, e);
    }
  }
  return json({ error: "upstream_error" }, 502);
});
