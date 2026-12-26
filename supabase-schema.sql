-- Execute este SQL no SQL Editor do seu projeto Supabase.
create table if not exists public.adao_app_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.adao_app_state enable row level security;

drop policy if exists "Cada usuario le seu proprio estado" on public.adao_app_state;
create policy "Cada usuario le seu proprio estado"
on public.adao_app_state for select to authenticated
using (auth.uid() = user_id);

drop policy if exists "Cada usuario grava seu proprio estado" on public.adao_app_state;
create policy "Cada usuario grava seu proprio estado"
on public.adao_app_state for insert to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Cada usuario atualiza seu proprio estado" on public.adao_app_state;
create policy "Cada usuario atualiza seu proprio estado"
on public.adao_app_state for update to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);
