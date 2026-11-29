-- Geolocalización aproximada para public.profiles
-- Seguro para ejecutar varias veces: usa ADD COLUMN IF NOT EXISTS.
-- No modifica RLS ni políticas existentes.

alter table public.profiles add column if not exists continente text;
alter table public.profiles add column if not exists pais text;
alter table public.profiles add column if not exists region text;
alter table public.profiles add column if not exists ciudad text;
alter table public.profiles add column if not exists codigo_postal text;
alter table public.profiles add column if not exists zona_horaria text;
alter table public.profiles add column if not exists idioma text;
alter table public.profiles add column if not exists latitud double precision;
alter table public.profiles add column if not exists longitud double precision;
alter table public.profiles add column if not exists fuente_ubicacion text;
alter table public.profiles add column if not exists ubicacion_actualizada_en timestamptz;
