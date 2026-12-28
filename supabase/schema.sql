-- Dash Ledger database setup
-- Paste this whole file into Supabase > SQL Editor and press Run (one time only).

create table if not exists public.entries (
  id            uuid primary key default gen_random_uuid(),
  user_id       uuid not null default auth.uid() references auth.users(id) on delete cascade,
  person        text not null,                                   -- display name, e.g. "Ash"
  kind          text not null check (kind in ('dash', 'withdrawal')),
  entry_date    date not null default current_date,
  earnings      numeric(10,2) not null default 0 check (earnings >= 0),
  reimbursement numeric(10,2) not null default 0 check (reimbursement >= 0),
  withdrawal    numeric(10,2) not null default 0 check (withdrawal >= 0),
  hours         numeric(5,2)  check (hours >= 0),
  miles         numeric(7,1)  check (miles >= 0),
  category      text check (category in ('gas', 'grocery', 'cash', 'restaurant', 'other')),
  note          text check (char_length(note) <= 200),
  created_at    timestamptz not null default now()
);

create index if not exists entries_date_idx on public.entries (entry_date desc);

-- Security: only signed-in users can see anything,
-- and each person can only add/edit/delete their OWN entries.
alter table public.entries enable row level security;

drop policy if exists "Signed-in users can read all entries" on public.entries;
create policy "Signed-in users can read all entries"
  on public.entries for select to authenticated
  using (true);

drop policy if exists "Users add their own entries" on public.entries;
create policy "Users add their own entries"
  on public.entries for insert to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users edit their own entries" on public.entries;
create policy "Users edit their own entries"
  on public.entries for update to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Users delete their own entries" on public.entries;
create policy "Users delete their own entries"
  on public.entries for delete to authenticated
  using (auth.uid() = user_id);
