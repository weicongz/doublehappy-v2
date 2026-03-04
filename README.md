# Double Happy v2 (Full Menu + Cart + Admin)
## Features
- Two stores (South Brisbane / Underwood)
- Full menu from Supabase (categories + items)
- Cart (localStorage) + Stripe Checkout (Card / WeChat Pay / Alipay)
- Reservations saved to Supabase
- Admin dashboard (simple ADMIN_KEY): manage menu, view orders/reservations

## Env vars
- PUBLIC_SITE_URL=http://localhost:3000 (local) or https://www.doublehappy.com.au (prod)
- SUPABASE_URL=...
- SUPABASE_SERVICE_ROLE_KEY=...
- STRIPE_SECRET_KEY=sk_test_... or sk_live_...
- STRIPE_WEBHOOK_SECRET=whsec_...
- ADMIN_KEY=long-random-string

## Supabase
Run `supabase_v2.sql` in Supabase SQL Editor.

## Admin
- /admin?key=ADMIN_KEY
- /admin/menu?key=ADMIN_KEY
