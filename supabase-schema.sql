-- Run this entire file once in Supabase Dashboard > SQL Editor.
create type public.app_role as enum ('owner', 'admin', 'viewer');

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  email text not null,
  role public.app_role not null default 'viewer',
  created_at timestamptz not null default now()
);

create table public.members (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(name) between 1 and 40),
  role text,
  avatar text,
  facebook text,
  tiktok text,
  kick text,
  status text not null default 'active' check (status in ('active', 'inactive')),
  created_at timestamptz not null default now()
);

create table public.site_settings (
  id boolean primary key default true check (id),
  theme text not null default 'cream' check (theme in ('cream', 'dark', 'red')),
  background_image text default '',
  text_color text not null default '#161515',
  entry_image text default '',
  logo_url text default '',
  entry_logo_url text default ''
);
insert into public.site_settings (id) values (true) on conflict (id) do nothing;

create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, email) values (new.id, new.email);
  return new;
end;
$$;
create trigger on_auth_user_created after insert on auth.users for each row execute procedure public.handle_new_user();

create or replace function public.is_owner()
returns boolean language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.profiles where id = auth.uid() and role = 'owner');
$$;
create or replace function public.is_editor()
returns boolean language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.profiles where id = auth.uid() and role in ('owner', 'admin'));
$$;

alter table public.profiles enable row level security;
alter table public.members enable row level security;
alter table public.site_settings enable row level security;

create policy "users read own profile; owners read all" on public.profiles for select to authenticated using (id = auth.uid() or public.is_owner());
create policy "only owners change access roles" on public.profiles for update to authenticated using (public.is_owner()) with check (public.is_owner());
create policy "anyone can view members" on public.members for select to anon, authenticated using (true);
create policy "editors create members" on public.members for insert to authenticated with check (public.is_editor());
create policy "editors update members" on public.members for update to authenticated using (public.is_editor()) with check (public.is_editor());
create policy "editors delete members" on public.members for delete to authenticated using (public.is_editor());
create policy "anyone can view site settings" on public.site_settings for select to anon, authenticated using (true);
create policy "editors change site settings" on public.site_settings for update to authenticated using (public.is_editor()) with check (public.is_editor());

grant usage on schema public to anon, authenticated;
grant select on public.members, public.site_settings to anon, authenticated;
grant select, update on public.profiles to authenticated;
grant insert, update, delete on public.members to authenticated;

-- After you have registered your first account through the website, run this once.
-- Replace the email address with the creator's account email.
-- update public.profiles set role = 'owner' where email = 'your-zazxmoom369@gmail.com';
update public.profiles
set role = 'owner'
where email = 'zazxmoom369@gmail.com';
