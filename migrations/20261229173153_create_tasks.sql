create table public.tasks (
  id bigint generated always as identity primary key,
  owner_id text not null default auth.uid(),
  title text not null,
  created_at timestamptz not null default now()
);

create index tasks_owner_idx on public.tasks (owner_id);

alter table public.tasks enable row level security;

create policy "tasks_select_own" on public.tasks
  for select to authenticated
  using ((select auth.uid()) = owner_id);

create policy "tasks_insert_own" on public.tasks
  for insert to authenticated
  with check ((select auth.uid()) = owner_id);

create policy "tasks_update_own" on public.tasks
  for update to authenticated
  using ((select auth.uid()) = owner_id)
  with check ((select auth.uid()) = owner_id);

create policy "tasks_delete_own" on public.tasks
  for delete to authenticated
  using ((select auth.uid()) = owner_id);

grant select, insert, update, delete on public.tasks to authenticated;
