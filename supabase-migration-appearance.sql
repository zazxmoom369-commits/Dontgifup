-- Run once for the existing Supabase project.
alter table public.site_settings add column if not exists text_color text not null default '#161515';
alter table public.site_settings add column if not exists entry_image text default '';
alter table public.site_settings add column if not exists logo_url text default '';
alter table public.site_settings add column if not exists entry_logo_url text default '';
