-- v11: metas do ano (editaveis no painel) e mentorados ativos mes a mes
create table if not exists public.objetivos (
  id uuid primary key default gen_random_uuid(),
  ano integer not null,
  ordem integer not null default 0,
  titulo text not null,
  tipo text not null default 'feito' check (tipo in ('valor','numero','feito')),
  alvo numeric,
  atual numeric,
  auto text check (auto in ('reserva','mentorados','meses_meta')),
  prazo date,
  feito boolean not null default false,
  obs text,
  created_at timestamptz not null default now()
);
create table if not exists public.mentorados_mes (
  ano_mes text primary key,
  ativos integer not null,
  atualizado_em timestamptz not null default now()
);
alter table public.objetivos enable row level security;
alter table public.mentorados_mes enable row level security;
drop policy if exists acesso_logado on public.objetivos;
drop policy if exists acesso_logado on public.mentorados_mes;
create policy acesso_logado on public.objetivos for all to authenticated using (true) with check (true);
create policy acesso_logado on public.mentorados_mes for all to authenticated using (true) with check (true);
