-- Run this once in Supabase SQL Editor.
create table if not exists public.homework_tasks (
  id uuid primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  task_date date not null,
  subject text not null,
  details text not null default '',
  status text not null check (status in ('todo', 'pending', 'done')),
  created_at timestamptz not null default now()
);

create index if not exists homework_tasks_user_date_idx
  on public.homework_tasks (user_id, task_date);

alter table public.homework_tasks enable row level security;

create policy "Users can read their own homework"
  on public.homework_tasks for select to authenticated
  using ((select auth.uid()) = user_id);

create policy "Users can add their own homework"
  on public.homework_tasks for insert to authenticated
  with check ((select auth.uid()) = user_id);

create policy "Users can edit their own homework"
  on public.homework_tasks for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

create policy "Users can delete their own homework"
  on public.homework_tasks for delete to authenticated
  using ((select auth.uid()) = user_id);

-- Enable live updates between signed-in devices.
alter publication supabase_realtime add table public.homework_tasks;
