alter table plans add column if not exists status text default 'draft', add column if not exists signed_path text, add column if not exists signed_name text, add column if not exists admin_note text;
create table if not exists notes(id uuid primary key default gen_random_uuid(), plan_id uuid references plans(id) on delete cascade, kind text not null, target text, label text, text text, resolved boolean default false, created_at timestamptz default now());
create index if not exists notes_plan on notes(plan_id);
alter table notes enable row level security;
grant all on table public.notes to service_role;
grant all on table public.plans, public.schools to service_role;
