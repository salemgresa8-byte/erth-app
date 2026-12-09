-- =====================================================================
-- ERT — initial schema (from supabase_schema.sql + supabase/delete_user.sql,
-- reconciled with the queries the app makes in lib/main.dart).
--
-- Changes vs supabase_schema.sql:
--  * artifacts.name (unique) added: the app reads/matches artifacts by `name`.
--    name_ar / name_en / qr_code_ref become optional.
--  * restoration_logs.artifact_id and expert_id are nullable: the app may log
--    a report for a site with no artifacts row, and delete_user() sets
--    expert_id to null (it failed on the NOT NULL column before).
--  * Trigger creates a profiles row on sign-up, always as 'tourist'. The app's
--    self-declared role in user metadata is never trusted server-side;
--    promote experts manually (SQL editor / service role).
-- =====================================================================

create table public.profiles (
  id              uuid primary key references auth.users (id) on delete cascade,
  role            text not null default 'tourist' check (role in ('tourist', 'expert')),
  full_name       text,
  professional_id text
);

create table public.artifacts (
  id          uuid primary key default gen_random_uuid(),
  name        text not null unique,
  name_ar     text,
  name_en     text,
  story_ar    text,
  video_url   text,
  qr_code_ref text unique
);

create table public.restoration_logs (
  id                 uuid primary key default gen_random_uuid(),
  artifact_id        uuid references public.artifacts (id) on delete cascade,
  expert_id          uuid references public.profiles (id) on delete set null,
  chemical_materials text,
  technical_report   text,
  created_at         timestamptz not null default now()
);

create index restoration_logs_artifact_id_idx on public.restoration_logs (artifact_id);
create index restoration_logs_expert_id_idx   on public.restoration_logs (expert_id);

-- ---------------------------------------------------------------------
-- Profile on sign-up (always 'tourist'; name/licence from metadata)
-- ---------------------------------------------------------------------
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id, role, full_name, professional_id)
  values (
    new.id,
    'tourist',
    nullif(new.raw_user_meta_data ->> 'full_name', ''),
    nullif(new.raw_user_meta_data ->> 'license', '')
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

revoke all on function public.handle_new_user() from public, anon, authenticated;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- ---------------------------------------------------------------------
-- Helper: is the current user an expert? (SECURITY DEFINER: no RLS recursion)
-- ---------------------------------------------------------------------
create or replace function public.is_expert()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.profiles
    where id = (select auth.uid()) and role = 'expert'
  );
$$;

revoke all on function public.is_expert() from public, anon;
grant execute on function public.is_expert() to authenticated;

-- ---------------------------------------------------------------------
-- Row Level Security (enabled on every table)
-- ---------------------------------------------------------------------
alter table public.profiles         enable row level security;
alter table public.artifacts        enable row level security;
alter table public.restoration_logs enable row level security;

create policy "profiles: read own"
  on public.profiles for select to authenticated
  using (id = (select auth.uid()));

create policy "profiles: insert own as tourist"
  on public.profiles for insert to authenticated
  with check (id = (select auth.uid()) and role = 'tourist');

create policy "profiles: update own"
  on public.profiles for update to authenticated
  using (id = (select auth.uid()))
  with check (id = (select auth.uid()));

-- Users may edit their name / professional id but never their role.
revoke update on public.profiles from authenticated;
grant  update (full_name, professional_id) on public.profiles to authenticated;

-- artifacts: read-only for signed-in users; only the service role writes.
create policy "artifacts: read for authenticated"
  on public.artifacts for select to authenticated
  using (true);

-- restoration_logs: experts only, read + insert own (no update/delete).
create policy "restoration_logs: experts read"
  on public.restoration_logs for select to authenticated
  using (public.is_expert());

create policy "restoration_logs: experts insert own"
  on public.restoration_logs for insert to authenticated
  with check (public.is_expert() and expert_id = (select auth.uid()));

-- ---------------------------------------------------------------------
-- In-app account deletion: deletes ONLY the calling user.
-- ---------------------------------------------------------------------
create or replace function public.delete_user()
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  uid uuid := auth.uid();
begin
  if uid is null then
    raise exception 'not authenticated';
  end if;
  update public.restoration_logs set expert_id = null where expert_id = uid;
  delete from auth.users where id = uid;
end;
$$;

revoke all on function public.delete_user() from public, anon;
grant execute on function public.delete_user() to authenticated;
