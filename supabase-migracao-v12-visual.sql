-- v12: visual do painel escolhido em Configurações (Noite, Papel ou Framework).
alter table public.config
  add column if not exists visual text not null default 'noite'
  check (visual in ('noite','papel','framework'));
