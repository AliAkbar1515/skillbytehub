create extension if not exists pgcrypto;
create table if not exists public.clients(id uuid primary key default gen_random_uuid(),name text not null,email text,company text,status text default 'Active',created_at timestamptz default now());
create table if not exists public.websites(id uuid primary key default gen_random_uuid(),domain text not null,client text,platform text,status text default 'In progress',created_at timestamptz default now());
create table if not exists public.backlinks(id uuid primary key default gen_random_uuid(),target_url text not null,source_url text,type text,status text default 'Pending',created_at timestamptz default now());
create table if not exists public.keywords(id uuid primary key default gen_random_uuid(),keyword text not null,domain text,rank text,volume text,created_at timestamptz default now());
create table if not exists public.tasks(id uuid primary key default gen_random_uuid(),title text not null,assignee text,due_date date,status text default 'To do',created_at timestamptz default now());
create table if not exists public.reports(id uuid primary key default gen_random_uuid(),title text not null,client text,period text,url text,created_at timestamptz default now());
create table if not exists public.team(id uuid primary key default gen_random_uuid(),name text not null,email text,role text,status text default 'Active',created_at timestamptz default now());
-- Starter security model: one trusted agency workspace; all authenticated users share its data.
-- Do not use for unrelated tenants without workspace-scoped RLS and membership tables.
do $$ declare t text; begin foreach t in array array['clients','websites','backlinks','keywords','tasks','reports','team'] loop
execute format('alter table public.%I enable row level security',t);
execute format('drop policy if exists "Authenticated workspace access" on public.%I',t);
execute format('create policy "Authenticated workspace access" on public.%I for all to authenticated using (true) with check (true)',t);
end loop; end $$;