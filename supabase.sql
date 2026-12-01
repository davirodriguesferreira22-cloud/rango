-- Tabela usada pelo app (já aplicada no projeto Supabase "rango")
create table public.kv (
  user_id uuid not null references auth.users(id) on delete cascade default auth.uid(),
  key text not null,
  value jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, key)
);
alter table public.kv enable row level security;
create policy "kv_select_own" on public.kv for select to authenticated using ((select auth.uid()) = user_id);
create policy "kv_insert_own" on public.kv for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "kv_update_own" on public.kv for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "kv_delete_own" on public.kv for delete to authenticated using ((select auth.uid()) = user_id);
