create table public.profiles (
  id uuid primary key references auth.users on delete cascade,
  email text not null, nombre text,
  is_admin boolean not null default false,
  created_at timestamptz not null default now()
);
create table public.finance_data (
  user_id uuid primary key references auth.users on delete cascade,
  data jsonb not null, version int not null default 1
);
create function public.is_admin() returns boolean
language sql security definer stable set search_path = '' as
$$ select coalesce((select is_admin from public.profiles where id = auth.uid()), false) $$;

create function public.nuevo_usuario() returns trigger
language plpgsql security definer set search_path = '' as
$$ begin
  insert into public.profiles (id, email, nombre)
  values (new.id, new.email, left(new.raw_user_meta_data->>'nombre', 80));
  return new;
end $$;
create trigger al_registrarse after insert on auth.users
  for each row execute function public.nuevo_usuario();

alter table public.profiles enable row level security;
alter table public.finance_data enable row level security;
-- Cada quien ve su perfil; el admin ve todos. Nadie puede editarlos desde la app.
create policy ver_perfiles on public.profiles for select to authenticated
  using (id = auth.uid() or public.is_admin());
-- Las finanzas son privadas: ni el admin las lee desde la app.
create policy mis_datos on public.finance_data for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
grant select on public.profiles to authenticated;
grant select, insert, update on public.finance_data to authenticated;
