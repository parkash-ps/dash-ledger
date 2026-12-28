# Dash Ledger

A small phone-friendly web app for two roommates sharing one DoorDash account. Each person logs their dashes (earnings + DoorDash reimbursements) and money out (Gas, Grocery, Cash, Restaurants, Other). The page shows each person's balance and the account total, weekly/monthly summaries, spending by category, and Excel downloads.

- **App:** `public/index.html` (single file, no build step), hosted as a Cloudflare Worker (static assets)
- **Backend:** Supabase (Postgres + email login), protected by row-level security
- **Setup:** see [SETUP.md](SETUP.md)
