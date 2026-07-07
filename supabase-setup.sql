-- ============================================================
--  Stena Lane Board — Supabase setup
--  Run this once:  Supabase dashboard → SQL Editor → New query → Run
-- ============================================================

-- 1) Table that holds one row per lane
create table if not exists public.lanes (
  id          int primary key,
  status      text not null default 'free',   -- 'free' | 'almost' | 'busy'
  updated_by  text,
  client_id   text,
  updated_at  timestamptz not null default now()
);

-- 2) Seed the 15 lanes (safe to re-run)
insert into public.lanes (id, status, updated_by)
values
  (1,'free','—'),(2,'free','—'),(3,'free','—'),(4,'free','—'),(5,'free','—'),
  (6,'free','—'),(7,'free','—'),(8,'free','—'),(9,'free','—'),(10,'free','—'),
  (11,'free','—'),(12,'free','—'),(13,'free','—'),(14,'free','—'),(15,'free','—')
on conflict (id) do nothing;

-- 3) Enable Row Level Security, then allow the anon (public) key to
--    read and write. This is an internal terminal tool, so open access
--    over the anon key is intentional and fine.
alter table public.lanes enable row level security;

drop policy if exists "anon read"  on public.lanes;
drop policy if exists "anon write" on public.lanes;

create policy "anon read"  on public.lanes for select using (true);
create policy "anon write" on public.lanes for insert with check (true);
create policy "anon update" on public.lanes for update using (true) with check (true);

-- 4) Broadcast row changes to connected clients in real time
alter publication supabase_realtime add table public.lanes;
