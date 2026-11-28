-- Run this once in Supabase → SQL Editor.
-- No logins: anyone who opens the planner's web address can view and edit it.

create table if not exists public.planner (
  id          text primary key,
  data        jsonb not null,
  updated_at  timestamptz not null default now(),
  updated_by  text
);

-- Let the web page (anon key) use the table.
grant select, insert, update on public.planner to anon, authenticated;

alter table public.planner enable row level security;

create policy "anyone can read"   on public.planner for select to anon using (true);
create policy "anyone can add"    on public.planner for insert to anon with check (true);
create policy "anyone can update" on public.planner for update to anon using (true) with check (true);

-- Live updates: when one of you saves, the other's screen refreshes.
alter publication supabase_realtime add table public.planner;
