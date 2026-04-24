-- ================================================================
--  DouglasCRM — Schema v2 (fresh start)
--  Execute este script no Supabase SQL Editor
--  ATENÇÃO: apaga tudo e recria do zero
-- ================================================================

-- 1. Drop tudo (ordem importa por FKs)
drop table if exists contracts    cascade;
drop table if exists interactions  cascade;
drop table if exists contacts      cascade;
drop table if exists companies     cascade;
drop table if exists publications  cascade;
drop table if exists config        cascade;
drop table if exists profiles      cascade;

-- 2. Profiles (espelha auth.users)
create table profiles (
  id    uuid primary key references auth.users(id) on delete cascade,
  name  text,
  email text,
  role  text default 'vendedor'   -- 'admin' | 'vendedor'
);

-- 3. Publications
create table publications (
  id          uuid primary key default gen_random_uuid(),
  name        text not null,
  short       text,
  type        text default 'anuario',   -- 'anuario' | 'revista'
  edition     text,
  deadline    date,
  slots_total integer,
  benefits    jsonb,                    -- lista de benefícios/ações p/ contrato
  created_at  timestamptz default now()
);

-- 4. Companies (simplificado — sem ad_formats/pub_history)
create table companies (
  id           uuid primary key default gen_random_uuid(),
  company_name text not null,
  fantasy_name text,
  cnpj         text,
  state_reg    text,
  cep          text,
  address      text,
  bairro       text,
  city         text,
  state        text,
  segment      text,
  website      text,
  status       text default 'prospect',   -- prospect|em_negociacao|fechado|negativado
  followup_date date,
  renewal_date  date,
  notes        text,
  created_by   uuid references auth.users(id),
  created_at   timestamptz default now()
);

-- 5. Contacts
create table contacts (
  id           uuid primary key default gen_random_uuid(),
  company_id   uuid references companies(id) on delete cascade,
  name         text not null,
  contact_type text default 'executivo',  -- 'autorizante' | 'executivo' | 'influenciador'
  role         text,
  department   text,
  phone        text,
  whatsapp     text,
  email        text,
  created_at   timestamptz default now()
);

-- 6. Interactions
create table interactions (
  id         uuid primary key default gen_random_uuid(),
  company_id uuid references companies(id) on delete cascade,
  type       text,      -- ligacao|email|reuniao|nota|status_change
  date       date,
  notes      text,
  user_id    uuid references auth.users(id),
  created_at timestamptz default now()
);

-- 7. Contracts  ← NOVO
create table contracts (
  id             uuid primary key default gen_random_uuid(),
  company_id     uuid references companies(id) on delete cascade,
  publication_id uuid references publications(id),

  -- Anuário: formato único (radio)
  ad_format      text,   -- 'quarta_capa'|'terceira_capa'|'segunda_capa'|
                         --  'pagina_dupla'|'pagina'|'meia_pagina'|'ficha_tecnica'

  -- Financeiro (usado por anuário e como totais de revista)
  price_table    numeric,
  price_gross    numeric,
  price_net      numeric,
  installments   integer,
  due_date       text,

  -- Produção do anúncio
  ad_produced_by text,    -- 'public' | 'cliente'
  ad_has_agency  boolean,
  ad_agency_cost boolean, -- false = sem custo p/ Public; true = com custo

  -- Revista: tabela de edições
  -- [{edition_num, space, price_gross, price_net}]
  editions       jsonb,

  -- Metadados
  signed_at      date,
  notes          text,     -- Observações (aparece no documento abaixo das tabelas)
  spec_text      text,     -- Especificação Técnica (rich text HTML, aparece no documento)
  created_by     uuid references auth.users(id),
  created_at     timestamptz default now()
);

-- Para bancos já existentes (sem recriar do zero), execute:
-- alter table contracts add column if not exists spec_text text;
-- alter table companies add column if not exists publication_ids jsonb default '[]';
-- alter table contracts add column if not exists commission_pct numeric;
-- alter table contracts add column if not exists commission_value numeric;
-- alter table contracts add column if not exists commission_paid boolean default false;
-- alter table contracts add column if not exists commission_paid_at date;
-- alter table contacts add column if not exists contact_type text default 'executivo';

-- 8. Config
create table config (
  id            integer primary key default 1,
  name          text,
  cnpj          text,
  addr          text,
  tel           text,
  email         text,
  rep           text,
  sign          text,
  contract_text text,
  email_sig     text,
  meta_mensal   text,
  meta_anual    text
);

-- 9. Row Level Security
alter table profiles     enable row level security;
alter table companies    enable row level security;
alter table contacts     enable row level security;
alter table interactions enable row level security;
alter table publications enable row level security;
alter table contracts    enable row level security;
alter table config       enable row level security;

-- Política única: usuário autenticado pode tudo
create policy "auth_all" on profiles     for all to authenticated using (true) with check (true);
create policy "auth_all" on companies    for all to authenticated using (true) with check (true);
create policy "auth_all" on contacts     for all to authenticated using (true) with check (true);
create policy "auth_all" on interactions for all to authenticated using (true) with check (true);
create policy "auth_all" on publications for all to authenticated using (true) with check (true);
create policy "auth_all" on contracts    for all to authenticated using (true) with check (true);
create policy "auth_all" on config       for all to authenticated using (true) with check (true);

-- Fim do schema v2
