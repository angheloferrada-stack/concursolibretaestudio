-- Pega todo esto en Supabase → SQL Editor → Run.

-- 1) Tablas
create table if not exists dances (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  cuadro text default '',
  subtype text default '',
  country text not null default 'Chile',
  region text default '',
  lat double precision,
  lng double precision,
  description text default '',
  lyrics text default '',
  translation text default '',
  created_at timestamptz default now()
);

create table if not exists media (
  id uuid primary key default gen_random_uuid(),
  dance_id uuid references dances(id) on delete cascade,
  kind text not null check (kind in ('video','audio','photo','link')),
  category text,              -- 'ensayo' | 'presentacion' (solo videos)
  title text default '',
  url text not null,
  path text,                  -- ruta dentro del bucket de Storage
  created_at timestamptz default now()
);

-- 2) Rol admin: código guardado en una tabla que nadie puede leer directo
create table if not exists app_config (key text primary key, value text not null);
alter table app_config enable row level security;   -- sin políticas = inaccesible desde la app
insert into app_config values ('admin_code', 'huilen') on conflict do nothing;  -- ¡cámbialo!

create or replace function check_admin(code text) returns boolean
language sql security definer set search_path = public as
$$ select exists (select 1 from app_config where key = 'admin_code' and value = code) $$;
grant execute on function check_admin(text) to anon;

-- 3) Acceso abierto (sin usuarios): todos leen y escriben; el admin se controla en la app
alter table dances enable row level security;
alter table media  enable row level security;
create policy "dances abierto" on dances for all to anon using (true) with check (true);
create policy "media abierto"  on media  for all to anon using (true) with check (true);

-- 4) Storage: bucket público para videos, audios y fotos
insert into storage.buckets (id, name, public, file_size_limit)
values ('media', 'media', true, 524288000)   -- 500 MB (el plan gratis limita a 50 MB por archivo)
on conflict (id) do nothing;

create policy "media storage lectura"  on storage.objects for select to anon using (bucket_id = 'media');
create policy "media storage subir"    on storage.objects for insert to anon with check (bucket_id = 'media');
create policy "media storage borrar"   on storage.objects for delete to anon using (bucket_id = 'media');

-- 5) Tiempo real
alter publication supabase_realtime add table dances, media;

-- 6) Datos de ejemplo
insert into dances (name, cuadro, country, region, lat, lng, description) values
('Cueca', 'Chile', 'Chile', 'Norte', -20.2, -70.1, 'Baile nacional de Chile. Representa el cortejo entre el huaso y la china.'),
('Morenada', 'Bolivia', 'Bolivia', 'Oruro', -17.97, -67.1, 'Baile del Carnaval de Oruro.'),
('Jarabe tapatío', 'México', 'México', 'Jalisco', 20.67, -103.35, 'Baile tradicional mexicano de cortejo.');
