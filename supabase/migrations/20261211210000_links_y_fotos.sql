-- Links y fotos opcionales en cada regalo.
-- Pega todo esto en Supabase > SQL Editor > New query > Run (una sola vez).
-- No borra nada: las listas que ya existen pasan al nuevo formato.

-- 1) Cada regalo ahora es {t: texto, link: url opcional, img: url de foto opcional}
alter table public.santa_lists add column if not exists items jsonb not null default '[]'::jsonb;

update public.santa_lists
set items = (select coalesce(jsonb_agg(jsonb_build_object('t', w)), '[]'::jsonb) from unnest(wishes) as w)
where items = '[]'::jsonb and cardinality(wishes) > 0;

drop policy if exists "editar regalos" on public.santa_lists;
create policy "editar regalos" on public.santa_lists for update to anon using (true)
  with check (cardinality(wishes) <= 10 and jsonb_array_length(items) <= 10 and length(note) <= 200);

grant update (items) on public.santa_lists to anon;

-- 2) Carpeta pública para las fotos: solo imágenes, máximo 5 MB cada una
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('regalos', 'regalos', true, 5242880, array['image/jpeg', 'image/png', 'image/webp'])
on conflict (id) do update
  set public = true, file_size_limit = 5242880, allowed_mime_types = array['image/jpeg', 'image/png', 'image/webp'];

-- La página (sin login) puede SUBIR fotos a esa carpeta, pero no borrarlas ni reemplazarlas.
drop policy if exists "subir fotos de regalos" on storage.objects;
create policy "subir fotos de regalos" on storage.objects for insert to anon
  with check (bucket_id = 'regalos');
