-- v13: planilha de 2027 (layout novo) e imposto ajustado por mês.
alter table public.config add column if not exists planilha_2027_id text;

create table if not exists public.ajustes_mes (
  ano_mes text primary key,
  imposto numeric,
  atualizado_em timestamptz not null default now()
);
alter table public.ajustes_mes enable row level security;
drop policy if exists acesso_logado on public.ajustes_mes;
create policy acesso_logado on public.ajustes_mes for all to authenticated using (true) with check (true);
