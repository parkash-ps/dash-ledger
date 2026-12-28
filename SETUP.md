# Dash Ledger – Setup (about 15 minutes, all free)

Repo layout: `public/index.html` is the app, `supabase/schema.sql` is the full database setup, and `supabase/migrations/` holds one-time updates.

## Try it first (optional)
Open `public/index.html` in your browser. It runs in **demo mode** with sample data saved only on your device.

## 1. Create the database (Supabase)
1. Go to https://supabase.com and sign up (free).
2. Click **New project**, give it a name (e.g. `dash-ledger`), set a database password, pick a US East region, and create it.
3. Open the **SQL Editor**, paste everything from `schema.sql`, and click **Run**. You should see "Success".

## 2. Turn on simple email login
In **Authentication** settings, under the **Email** provider:
- Keep Email enabled.
- Optional, for simplicity: turn **off** "Confirm email" so you can sign in right away without clicking a confirmation link.

## 3. Connect the app to your database
1. In **Project Settings → API** (may be labeled "API Keys"), copy:
   - the **Project URL** (starts with `https://`)
   - the **anon / publishable key**
2. Open `public/index.html` in any text editor and paste them near the top of the script:
   ```js
   const SUPABASE_URL = "https://xxxx.supabase.co";
   const SUPABASE_ANON_KEY = "eyJ...";
   ```
   The anon key is meant to be public. Your data is protected by login plus the database rules in `schema.sql`.

## 4. Put it online (Cloudflare Worker, auto-deploys from GitHub)
The app runs as the Cloudflare Worker **rapid-forest-69e4** at https://rapid-forest-69e4.psinghlahore.workers.dev, configured by `wrangler.jsonc`.
1. In Cloudflare, go to **Workers & Pages → rapid-forest-69e4 → Settings → Build → Connect** and pick this GitHub repo.
2. Branch `main`, build command empty, deploy command `npx wrangler deploy`, root directory `/`.
3. Every push to `main` redeploys automatically.

## 4b. Make password reset links work
In Supabase **Authentication → URL Configuration**, set **Site URL** to your Cloudflare link and add the same link under **Redirect URLs**. Without this, reset emails point to `localhost`.

## 5. Create your two accounts
- You and your roommate each open the link, tap **Create an account**, and enter a name, email, and password.

## 6. Lock it down (important)
Once both accounts exist, go to Supabase **Authentication** settings and turn **off "Allow new users to sign up."** Now nobody else can create an account, even if they find the link.

## 7. Put it on your phone's home screen
- **iPhone (Safari):** Share → Add to Home Screen
- **Android (Chrome):** ⋮ menu → Add to Home screen

## How to use it
- **+ Log dash:** after dashing, enter earnings and the reimbursement DoorDash added. Hours and miles are optional; hours give you a $/hour figure.
- **− Money out:** log money you spend or take out, and pick a category (Gas, Grocery, Cash, Restaurants, Other). The summary shows spending by category.
- **Download Excel file:** pick a month, or download all time. The file has Summary, Dashes, and Withdrawals sheets.
- **Forgot password?** on the sign-in screen emails a reset link.
- The top shows **your money**, **your roommate's money**, and the **total in the account**: earned + reimbursed − taken out.
- Tap one of your own entries to edit or delete it. You can see your roommate's entries but can't change them.

## Updating the app later
- If an update adds a file in `supabase/migrations/`, run it in the Supabase SQL Editor **before** the new app version goes live.

## Good to know
- Free Supabase projects pause after about a week with no activity. If the app stops loading, open your Supabase dashboard and click **Restore**.
