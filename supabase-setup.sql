-- Vier Ecken: Tabelle für das Live-Spiel (einmal im Supabase SQL Editor ausführen)
create table if not exists public.kv (
  room text not null,
  path text not null,
  value jsonb,
  updated_at timestamptz not null default now(),
  primary key (room, path)
);

-- Bei Löschungen alle Spalten mitschicken (damit die Tablets wissen, welche Klasse betroffen ist)
alter table public.kv replica identity full;

-- Zugriff mit dem öffentlichen Schlüssel erlauben – aber nur auf diese eine Tabelle
grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on public.kv to anon, authenticated;

alter table public.kv enable row level security;
drop policy if exists "kv lesen" on public.kv;
drop policy if exists "kv anlegen" on public.kv;
drop policy if exists "kv aendern" on public.kv;
drop policy if exists "kv loeschen" on public.kv;
create policy "kv lesen"    on public.kv for select to anon, authenticated using (true);
create policy "kv anlegen"  on public.kv for insert to anon, authenticated with check (true);
create policy "kv aendern"  on public.kv for update to anon, authenticated using (true) with check (true);
create policy "kv loeschen" on public.kv for delete to anon, authenticated using (true);

-- Live-Updates einschalten
do $$
begin
  if not exists (select 1 from pg_publication_tables where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = 'kv') then
    alter publication supabase_realtime add table public.kv;
  end if;
end $$;
