create table if not exists public.financas_docs (
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  doc_id text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, doc_id)
);

alter table public.financas_docs enable row level security;

create policy "cada um ve os seus" on public.financas_docs
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "cada um cria os seus" on public.financas_docs
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "cada um altera os seus" on public.financas_docs
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "cada um apaga os seus" on public.financas_docs
  for delete to authenticated using ((select auth.uid()) = user_id);

-- Usada pelo workflow que evita a pausa do plano gratuito: faz uma consulta real no banco sem expor dados.
create or replace function public.keepalive()
returns integer
language sql
security invoker
set search_path = ''
as $$ select 1 $$;

revoke execute on function public.keepalive() from public, authenticated;
grant execute on function public.keepalive() to anon;
