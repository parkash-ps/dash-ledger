# Notes for Claude

- The whole app is `public/index.html`: HTML, CSS and JS in one file, no build step. Keep it that way.
- Hosted as the Cloudflare Worker `rapid-forest-69e4` (https://rapid-forest-69e4.psinghlahore.workers.dev). `wrangler.jsonc` serves `public/` as static assets; Workers Builds runs `npx wrangler deploy` on every push to `main`. Keep the `name` in `wrangler.jsonc` matching the Worker.
- Backend is Supabase. The URL and **publishable** key in `index.html` are meant to be public. Never commit the Supabase secret/service key.
- Table `public.entries`: kind is `dash` or `withdrawal`; withdrawals have `category` in (gas, grocery, cash, restaurant, other). RLS: signed-in users read all rows, edit only their own.
- Any database change: add a new dated SQL file in `supabase/migrations/`, update `supabase/schema.sql` to match, and tell the user to run the migration in the Supabase SQL Editor **before** pushing the app change that depends on it.
- Opening `index.html` with the placeholder keys runs demo mode (data saved only on that device), handy for testing.
