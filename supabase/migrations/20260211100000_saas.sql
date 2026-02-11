-- Nook: a small studio workspace. Notes, not a second brain.

create extension if not exists "pgcrypto";

create table public.profiles (
  id uuid primary key references auth.users on delete cascade,
  full_name text not null,
  email text,
  role text not null default 'member' check (role in ('member', 'owner')),
  created_at timestamptz not null default now()
);

create table public.notes (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles (id) on delete cascade,
  title text not null,
  body text not null,
  created_at timestamptz not null default now()
);

create index notes_user_idx on public.notes (user_id);

alter table public.profiles enable row level security;
alter table public.notes enable row level security;

create or replace function public.is_owner()
returns boolean language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.profiles where id = auth.uid() and role = 'owner');
$$;

create policy "profiles self or owner" on public.profiles for select using (id = auth.uid() or public.is_owner());
create policy "profiles self update" on public.profiles for update using (id = auth.uid());
create policy "notes readable in studio" on public.notes for select using (true);
create policy "notes insert self" on public.notes for insert with check (user_id = auth.uid());

create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, full_name, email, role)
  values (
    new.id,
    coalesce(new.raw_user_meta_data->>'full_name', split_part(new.email, '@', 1)),
    new.email,
    coalesce(new.raw_user_meta_data->>'role', 'member')
  );
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
  for each row execute procedure public.handle_new_user();

create or replace function public.add_note(
  title text,
  body text
) returns uuid language plpgsql security definer set search_path = public as $$
declare
  uid uuid := auth.uid();
  nid uuid;
begin
  if uid is null then raise exception 'Not signed in'; end if;
  if length(trim(title)) < 2 then raise exception 'Title is short'; end if;
  insert into public.notes (user_id, title, body)
  values (uid, trim(title), trim(body))
  returning id into nid;
  return nid;
end;
$$;

grant execute on function public.add_note(text, text) to authenticated;
grant execute on function public.is_owner() to authenticated;
