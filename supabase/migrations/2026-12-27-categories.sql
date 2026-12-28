-- Dash Ledger update: spending categories for withdrawals.
-- Paste into Supabase > SQL Editor and press Run (one time only), BEFORE uploading the new index.html.

alter table public.entries
  add column if not exists category text
  check (category in ('gas', 'grocery', 'cash', 'restaurant', 'other'));

-- Older withdrawals had no category; file them under "Other".
update public.entries set category = 'other'
  where kind = 'withdrawal' and category is null;
