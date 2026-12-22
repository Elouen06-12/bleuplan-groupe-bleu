create table if not exists public.bleuplan_state (
  id integer primary key check (id = 1),
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.bleuplan_state enable row level security;

revoke all on public.bleuplan_state from anon;
grant select, insert, update on public.bleuplan_state to authenticated;

drop policy if exists "Signed-in users can read BleuPlan data" on public.bleuplan_state;
create policy "Signed-in users can read BleuPlan data"
  on public.bleuplan_state for select to authenticated
  using (true);

drop policy if exists "Signed-in users can create BleuPlan data" on public.bleuplan_state;
create policy "Signed-in users can create BleuPlan data"
  on public.bleuplan_state for insert to authenticated
  with check (true);

drop policy if exists "Signed-in users can update BleuPlan data" on public.bleuplan_state;
create policy "Signed-in users can update BleuPlan data"
  on public.bleuplan_state for update to authenticated
  using (true)
  with check (true);
