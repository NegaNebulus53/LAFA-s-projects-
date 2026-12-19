-- MiKaja · esquema inicial Supabase
-- Ejecutar completo en Supabase > SQL Editor > New query.
-- Modelo: una cuenta de acceso por bodega; cada cuenta solo ve su propia bodega.
-- Los datos operativos se guardan como un documento JSON por bodega para conectar
-- el prototipo actual sin perder su estructura. La evolución a tablas normalizadas
-- puede hacerse después sin cambiar el aislamiento RLS.

create table if not exists public.businesses (
  id uuid primary key default gen_random_uuid(),
  name text not null check (length(trim(name)) between 2 and 120),
  created_at timestamptz not null default now()
);

create table if not exists public.profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  business_id uuid not null unique references public.businesses(id) on delete restrict,
  role text not null default 'admin' check (role = 'admin'),
  created_at timestamptz not null default now()
);

create table if not exists public.business_data (
  business_id uuid primary key references public.businesses(id) on delete cascade,
  products jsonb not null default '[]'::jsonb check (jsonb_typeof(products) = 'array'),
  cash jsonb not null default '[]'::jsonb check (jsonb_typeof(cash) = 'array'),
  updated_at timestamptz not null default now()
);

create index if not exists profiles_business_id_idx on public.profiles(business_id);

-- Función interna: devuelve únicamente la bodega asociada al usuario autenticado.
create or replace function public.my_business_id()
returns uuid
language sql
stable
security definer
set search_path = public
as $$
  select p.business_id
  from public.profiles p
  where p.user_id = auth.uid()
  limit 1;
$$;

revoke all on function public.my_business_id() from public;
grant execute on function public.my_business_id() to authenticated;

alter table public.businesses enable row level security;
alter table public.profiles enable row level security;
alter table public.business_data enable row level security;

drop policy if exists "Users read their own business" on public.businesses;
create policy "Users read their own business"
on public.businesses for select to authenticated
using (id = public.my_business_id());

drop policy if exists "Users read their own profile" on public.profiles;
create policy "Users read their own profile"
on public.profiles for select to authenticated
using (user_id = auth.uid());

drop policy if exists "Users read their own business data" on public.business_data;
create policy "Users read their own business data"
on public.business_data for select to authenticated
using (business_id = public.my_business_id());

-- No se permite escribir directamente en las tablas desde el navegador.
revoke all on public.businesses from anon, authenticated;
revoke all on public.profiles from anon, authenticated;
revoke all on public.business_data from anon, authenticated;
grant select on public.businesses to authenticated;
grant select on public.profiles to authenticated;
grant select on public.business_data to authenticated;

-- Carga segura de la información de la bodega del usuario.
create or replace function public.load_my_business_data()
returns jsonb
language plpgsql
stable
security definer
set search_path = public
as $$
declare
  v_business_id uuid;
  v_result jsonb;
begin
  v_business_id := public.my_business_id();
  if v_business_id is null then
    raise exception 'Tu cuenta todavía no está vinculada a una bodega.';
  end if;

  select jsonb_build_object(
    'products', d.products,
    'cash', d.cash,
    'updated_at', d.updated_at
  )
  into v_result
  from public.business_data d
  where d.business_id = v_business_id;

  return coalesce(v_result, jsonb_build_object(
    'products', '[]'::jsonb,
    'cash', '[]'::jsonb,
    'updated_at', null
  ));
end;
$$;

-- Guarda productos y movimientos en una sola operación.
-- La función determina la bodega desde la sesión: el navegador no puede elegir otra.
create or replace function public.save_my_business_data(
  p_products jsonb,
  p_cash jsonb
)
returns timestamptz
language plpgsql
security definer
set search_path = public
as $$
declare
  v_business_id uuid;
  v_updated_at timestamptz;
begin
  v_business_id := public.my_business_id();
  if v_business_id is null then
    raise exception 'Tu cuenta todavía no está vinculada a una bodega.';
  end if;

  if jsonb_typeof(p_products) <> 'array' or jsonb_typeof(p_cash) <> 'array' then
    raise exception 'Los productos y movimientos deben enviarse como listas.';
  end if;

  insert into public.business_data (business_id, products, cash, updated_at)
  values (v_business_id, p_products, p_cash, now())
  on conflict (business_id) do update
    set products = excluded.products,
        cash = excluded.cash,
        updated_at = now()
  returning updated_at into v_updated_at;

  return v_updated_at;
end;
$$;

revoke all on function public.load_my_business_data() from public;
revoke all on function public.save_my_business_data(jsonb, jsonb) from public;
grant execute on function public.load_my_business_data() to authenticated;
grant execute on function public.save_my_business_data(jsonb, jsonb) to authenticated;

-- No se crean usuarios ni bodegas ficticias automáticamente.
-- Para dar de alta una bodega:
-- 1) Authentication > Users > Add user: crear email y contraseña.
-- 2) Copiar el UUID del usuario creado.
-- 3) Ejecutar el bloque de alta de SUPABASE_SETUP.md reemplazando los datos.
