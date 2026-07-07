-- ============================================================
--  Stena Lane Board - migration: add editable lane groups
--  Run this ONCE if you set up the board before lanes were editable.
--  Supabase dashboard -> SQL Editor -> New query -> paste -> Run.
-- ============================================================

-- 1) Add the group column (which row each lane belongs to)
alter table public.lanes add column if not exists group_key text;

-- 2) Backfill existing lanes 1-15 with their original rows
update public.lanes set group_key = case
  when id = 1 then 'lift'
  when id = 2 then 'bus'
  when id between 3 and 6 then 'prem'
  when id between 7 and 13 then 'normal'
  when id between 14 and 15 then 'vans'
  else 'normal'
end
where group_key is null;

-- 3) Allow deleting lanes over the public key (needed for "remove lane")
drop policy if exists "anon delete" on public.lanes;
create policy "anon delete" on public.lanes for delete using (true);
