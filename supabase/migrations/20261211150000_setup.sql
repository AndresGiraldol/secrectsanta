-- Secret Santa en familia — pega todo esto en Supabase > SQL Editor > New query > Run

-- 1) Listas de regalos (una fila por persona)
create table if not exists public.santa_lists (
  id         text primary key,
  name       text not null,
  wishes     text[] not null default '{}',
  note       text not null default '',
  updated_at timestamptz not null default now()
);

-- 2) Datos del intercambio (una sola fila)
create table if not exists public.santa_settings (
  id      int primary key default 1 check (id = 1),
  title   text not null default 'Secret Santa en familia',
  date    text not null default '',
  budget  text not null default '',
  place   text not null default ''
);

-- 3) Participantes y datos del intercambio
insert into public.santa_lists (id, name) values
  ('alma-lucia','Alma Lucia'),
  ('ana-maria','Ana Maria'),
  ('andres','Andres'),
  ('daniel','Daniel'),
  ('isabela','Isabela'),
  ('juanita','Juanita'),
  ('juliana','Juliana')
on conflict (id) do nothing;

insert into public.santa_settings (id, title, date, budget, place)
values (1, 'Secret Santa en familia', 'Algun Dia de Dic', '150000', 'Casa De Isa o Alma')
on conflict (id) do nothing;

-- 4) Seguridad: la página (sin login) puede LEER todo y CAMBIAR solo los regalos.
--    No puede crear personas, borrarlas, cambiar nombres ni tocar los datos del intercambio.
alter table public.santa_lists    enable row level security;
alter table public.santa_settings enable row level security;

drop policy if exists "leer listas" on public.santa_lists;
create policy "leer listas" on public.santa_lists for select to anon using (true);

drop policy if exists "editar regalos" on public.santa_lists;
create policy "editar regalos" on public.santa_lists for update to anon using (true)
  with check (cardinality(wishes) <= 10 and length(note) <= 200);

drop policy if exists "leer ajustes" on public.santa_settings;
create policy "leer ajustes" on public.santa_settings for select to anon using (true);

revoke all on public.santa_lists, public.santa_settings from anon;
grant select on public.santa_lists, public.santa_settings to anon;
grant update (wishes, note, updated_at) on public.santa_lists to anon;

-- Para cambiar fecha, presupuesto, lugar o participantes después:
-- Supabase > Table Editor > santa_settings / santa_lists (editas como en una hoja de cálculo).
