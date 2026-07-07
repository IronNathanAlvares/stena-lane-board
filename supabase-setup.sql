-- ============================================================
--  Stena Lane Board - Supabase setup (fresh install)
--  Run this once:  Supabase dashboard -> SQL Editor -> New query -> Run
--  (If you already ran an earlier version, run
--   supabase-migration-groups.sql instead to upgrade.)
-- ============================================================

-- 1) Table that holds one row per lane
create table if not exists public.lanes (
  id          int primary key,
  status      text not null default 'free',   -- 'free' | 'almost' | 'busy'
  group_key   text,                            -- 'lift'|'bus'|'prem'|'normal'|'vans'
  updated_by  text,
  client_id   text,
  updated_at  timestamptz not null default now()
);

-- In case the table already existed without group_key
alter table public.lanes add column if not exists group_key text;

-- 2) Seed the default 15 lanes (safe to re-run)
insert into public.lanes (id, status, group_key, updated_by) values
  (1,'free','lift',''),(2,'free','bus',''),
  (3,'free','prem',''),(4,'free','prem',''),(5,'free','prem',''),(6,'free','prem',''),
  (7,'free','normal',''),(8,'free','normal',''),(9,'free','normal',''),(10,'free','normal',''),
  (11,'free','normal',''),(12,'free','normal',''),(13,'free','normal',''),
  (14,'free','vans',''),(15,'free','vans','')
on conflict (id) do nothing;

-- 3) Row Level Security: allow the public (anon) key to read and write.
--    This is an internal terminal tool, so open access is intentional.
alter table public.lanes enable row level security;

drop policy if exists "anon read"   on public.lanes;
drop policy if exists "anon write"  on public.lanes;
drop policy if exists "anon update" on public.lanes;
drop policy if exists "anon delete" on public.lanes;

create policy "anon read"   on public.lanes for select using (true);
create policy "anon write"  on public.lanes for insert with check (true);
create policy "anon update" on public.lanes for update using (true) with check (true);
create policy "anon delete" on public.lanes for delete using (true);

-- 4) Broadcast row changes (add / move / remove / status) in real time
alter publication supabase_realtime add table public.lanes;
