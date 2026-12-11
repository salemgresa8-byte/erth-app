# ERT | إرث — Libyan heritage platform

Flutter web app (installable PWA) for Libya's archaeological sites and
museum pieces, with two AI guides (Septimius Severus and Medusa), voice
narration, an artifact-condition scanner and tools for conservators.

Live: https://www.ert.ly

## Layout

- `lib/` — the app (`main.dart` plus `part` files: catalog, narratives,
  photos, guides, grounding, admin, i18n…).
- `web/` — `index.html` (splash, voice-narration JS), Cloudflare Pages
  `_headers` / `_redirects`, guide portraits.
- `supabase/functions/` — Edge Functions: `chat` (AI guide, OpenRouter
  free models, answer cache), `tts` (ElevenLabs voices, audio cache,
  monthly character cap), `diagnose` (photo condition report). All three
  share an Origin allow-list and per-IP rate limits.
- `supabase/migrations/` — database schema, RLS policies, rate-limit and
  cache tables.

## Build and deploy

- Pushing to `main` builds the web app in GitHub Actions and deploys it to
  Cloudflare Pages (www.ert.ly) and Surge.
- Edge Functions are deployed separately (Supabase dashboard or
  `supabase functions deploy <name> --no-verify-jwt`); secret names are in
  `supabase/functions/.env.example`.
- Local run: `flutter run -d chrome --dart-define-from-file=.env.local`.
