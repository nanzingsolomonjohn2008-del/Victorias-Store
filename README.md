# Victorias-Store
Business website

## Supabase setup

The storefront is a static site published from `victorias website` (configured in
`netlify.toml`). Product data, admin authentication, and new product images are managed
through Supabase.

1. Create a Supabase project.
2. In the Supabase SQL Editor, run
   [`victorias website/supabase/migrations/20261216000000_initial_schema.sql`](victorias%20website/supabase/migrations/20261216000000_initial_schema.sql).
   This creates the `products` table, public `product-images` bucket, row-level security
   policies, and imports all ten current sample listings (eight Pots and two Wrappers).
3. Replace the placeholder project URL and anon key in
   [`victorias website/supabase-config.js`](victorias%20website/supabase-config.js) with your
   Supabase project's **Project URL** and **anon/public key**. These values are intended to be
   public. Never put a `service_role` key in this file or any browser code.
4. In Supabase Authentication settings, enable email/password sign-in and disable public sign-ups.
   Create an account for each admin in the Supabase Dashboard. Then grant the admin role to the
   intended account from the SQL Editor, replacing the email:

   ```sql
   update auth.users
   set raw_app_meta_data =
     coalesce(raw_app_meta_data, '{}'::jsonb) || '{"role":"admin"}'::jsonb
   where email = 'admin@example.com';
   ```

   The role must be in `app_metadata`, which users cannot change themselves. Have the admin sign
   out and back in after setting/changing the role so the refreshed JWT contains the claim.
5. Deploy the site. Open `/admin/` to sign in and add, edit, or remove products. The storefront
   loads products and categories directly from Supabase; category filters are generated from
   categories in the catalog (for example `Pots` or `Wrappers`).

### Saved catalog

If Supabase is slow or unreachable, the storefront shows the products saved in
[`victorias website/content/products.json`](victorias%20website/content/products.json) instead of an
empty page. Products edited in `/admin/` are stored in Supabase only, so update this file too when the
catalog changes significantly.

## Access controls

The products table is publicly readable, but row-level security permits inserts, edits, and deletes
only when the authenticated JWT has `app_metadata.role = "admin"`. The product image bucket is
publicly readable so storefront images load; uploading, replacing, and deleting objects also
requires the admin role. Frontend checks only control the dashboard experience—the database
policies enforce access.

The original sample illustrations remain in `victorias website/uploads` and are referenced by the
seed products. New images are uploaded to Supabase Storage. Current sample listings are marked
**TEST** and use approximate prices; update them with actual stock, prices, and photos before
taking customer orders.
