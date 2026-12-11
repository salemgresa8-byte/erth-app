-- Abuse guard for the Edge Functions (chat / tts / diagnose) and the
-- narration audio cache. Applied to production on 2026-12-12.

-- Per-window counters. Only the service role (inside the functions) can use
-- them; RLS is on with no policies, and the table grants are revoked.
create table if not exists public.fn_rate (
  bucket text not null,
  window_start timestamptz not null,
  hits integer not null default 0,
  primary key (bucket, window_start)
);
alter table public.fn_rate enable row level security;
revoke all on public.fn_rate from anon, authenticated;

-- Adds p_inc to the counter for p_bucket in the current window (aligned to
-- p_window_secs) and returns the new total. tts uses p_inc for characters.
drop function if exists public.fn_rate_hit(text, integer);
create or replace function public.fn_rate_hit(p_bucket text, p_window_secs integer, p_inc integer default 1)
returns integer
language plpgsql
security definer
set search_path = ''
as $$
declare
  w timestamptz := to_timestamp(floor(extract(epoch from now()) / p_window_secs) * p_window_secs);
  n integer;
begin
  insert into public.fn_rate as r (bucket, window_start, hits)
  values (p_bucket, w, greatest(p_inc, 0))
  on conflict (bucket, window_start) do update set hits = r.hits + greatest(p_inc, 0)
  returning r.hits into n;
  if random() < 0.01 then
    delete from public.fn_rate where window_start < now() - interval '40 days';
  end if;
  return n;
end;
$$;
revoke execute on function public.fn_rate_hit(text, integer, integer) from public, anon, authenticated;
grant execute on function public.fn_rate_hit(text, integer, integer) to service_role;

-- Defence in depth: anonymous visitors never write to the app tables
-- (RLS already refuses them; this removes the grants too).
revoke insert, update, delete, truncate on public.artifacts, public.profiles, public.restoration_logs from anon;

-- Private cache for generated narration audio (saves ElevenLabs credits).
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('tts-cache', 'tts-cache', false, 2097152, array['audio/mpeg'])
on conflict (id) do nothing;

-- Answer cache for the AI guide's first questions (chat function, service
-- role only): repeated questions come back instantly.
create table if not exists public.chat_cache (
  key text primary key,
  content text not null,
  created_at timestamptz not null default now()
);
alter table public.chat_cache enable row level security;
revoke all on public.chat_cache from anon, authenticated;

-- Anonymous visitors never need these (both act on the signed-in user).
revoke execute on function public.delete_user() from public, anon;
revoke execute on function public.is_expert() from public, anon;
grant execute on function public.delete_user() to authenticated;
grant execute on function public.is_expert() to authenticated;
