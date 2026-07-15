-- ============================================================
-- Chained Brothers Event Planner - Database Setup
-- Voer dit uit in de Supabase SQL Editor
-- ============================================================

create extension if not exists "uuid-ossp";

-- Evenementen (bijv. "Weekend Uitje 2025")
create table events (
  id uuid default uuid_generate_v4() primary key,
  name text not null,
  location text,
  date_start date,
  date_end date,
  description text,
  created_at timestamptz default now()
);

-- Leden
create table members (
  id uuid default uuid_generate_v4() primary key,
  name text not null,
  is_committee boolean default false,
  notes text,
  created_at timestamptz default now()
);

-- Aanmeldingen per evenement
create table event_registrations (
  id uuid default uuid_generate_v4() primary key,
  event_id uuid references events(id) on delete cascade,
  member_id uuid references members(id) on delete cascade,
  is_coming boolean default false,
  bring_partner boolean default false,
  children_count integer default 0,
  notes text,
  registered_at timestamptz default now(),
  unique(event_id, member_id)
);

-- Activiteiten
create table activities (
  id uuid default uuid_generate_v4() primary key,
  event_id uuid references events(id) on delete cascade,
  name text not null,
  description text,
  day_number integer default 1,
  time_start time,
  time_end time,
  location text,
  responsible_id uuid references members(id),
  color text default '#e94560',
  created_at timestamptz default now()
);

-- Taken (per activiteit)
create table tasks (
  id uuid default uuid_generate_v4() primary key,
  activity_id uuid references activities(id) on delete cascade,
  event_id uuid references events(id) on delete cascade,
  description text not null,
  responsible_id uuid references members(id),
  is_done boolean default false,
  done_at timestamptz,
  notes text,
  created_at timestamptz default now()
);

-- Materialen / Spullen
create table materials (
  id uuid default uuid_generate_v4() primary key,
  activity_id uuid references activities(id) on delete cascade,
  event_id uuid references events(id) on delete cascade,
  name text not null,
  quantity text,
  bring_by_id uuid references members(id),
  is_ready boolean default false,
  notes text,
  created_at timestamptz default now()
);

-- Kosten / Uitgaven
create table expenses (
  id uuid default uuid_generate_v4() primary key,
  event_id uuid references events(id) on delete cascade,
  activity_id uuid references activities(id),
  description text not null,
  amount decimal(10,2) not null,
  paid_by_id uuid references members(id),
  category text default 'overig',
  expense_date date default current_date,
  created_at timestamptz default now()
);

-- Row Level Security (open toegang voor intern gebruik)
alter table events enable row level security;
alter table members enable row level security;
alter table event_registrations enable row level security;
alter table activities enable row level security;
alter table tasks enable row level security;
alter table materials enable row level security;
alter table expenses enable row level security;

create policy "open" on events for all using (true) with check (true);
create policy "open" on members for all using (true) with check (true);
create policy "open" on event_registrations for all using (true) with check (true);
create policy "open" on activities for all using (true) with check (true);
create policy "open" on tasks for all using (true) with check (true);
create policy "open" on materials for all using (true) with check (true);
create policy "open" on expenses for all using (true) with check (true);
