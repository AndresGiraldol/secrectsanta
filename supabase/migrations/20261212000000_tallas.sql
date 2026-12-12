-- Tallas opcionales por persona: {"camisa": "M", "pantalon": "32", "zapatos": "40"}
alter table public.santa_lists add column if not exists sizes jsonb not null default '{}'::jsonb;

drop policy if exists "editar regalos" on public.santa_lists;
create policy "editar regalos" on public.santa_lists for update to anon using (true)
  with check (
    cardinality(wishes) <= 10 and jsonb_array_length(items) <= 10 and length(note) <= 200
    and jsonb_typeof(sizes) = 'object' and length(sizes::text) <= 300
  );

grant update (sizes) on public.santa_lists to anon;
