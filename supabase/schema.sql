-- Esquema para la guía de recuperación Ubisoft.
-- Ejecutar en Supabase -> SQL Editor -> New query -> Run.
-- El plan Free incluye Auth, Postgres y RLS sin costo.

create table if not exists public.profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  email text not null,
  nombre text not null,
  celular text not null,
  documento text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.checklists (
  user_id uuid primary key references auth.users(id) on delete cascade,
  items integer[] not null default '{}',
  updated_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.checklists enable row level security;

-- Perfiles: cada usuario solo accede a su propia fila.
drop policy if exists "profiles_select_own" on public.profiles;
create policy "profiles_select_own"
  on public.profiles for select to authenticated
  using (auth.uid() = user_id);

drop policy if exists "profiles_insert_own" on public.profiles;
create policy "profiles_insert_own"
  on public.profiles for insert to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "profiles_update_own" on public.profiles;
create policy "profiles_update_own"
  on public.profiles for update to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- Checklist: cada usuario solo lee y guarda su propio progreso.
drop policy if exists "checklists_select_own" on public.checklists;
create policy "checklists_select_own"
  on public.checklists for select to authenticated
  using (auth.uid() = user_id);

drop policy if exists "checklists_insert_own" on public.checklists;
create policy "checklists_insert_own"
  on public.checklists for insert to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "checklists_update_own" on public.checklists;
create policy "checklists_update_own"
  on public.checklists for update to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
