create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  price numeric(12, 2) not null check (price >= 0),
  category text not null,
  description text not null default '',
  image_url text not null,
  in_stock boolean not null default true,
  created_at timestamptz not null default now()
);

grant select on public.products to anon, authenticated;
grant insert, update, delete on public.products to authenticated;

alter table public.products enable row level security;

drop policy if exists "Products are publicly readable" on public.products;
create policy "Products are publicly readable"
  on public.products for select
  using (true);

drop policy if exists "Admins can insert products" on public.products;
create policy "Admins can insert products"
  on public.products for insert
  to authenticated
  with check ((auth.jwt() -> 'app_metadata' ->> 'role') = 'admin');

drop policy if exists "Admins can update products" on public.products;
create policy "Admins can update products"
  on public.products for update
  to authenticated
  using ((auth.jwt() -> 'app_metadata' ->> 'role') = 'admin')
  with check ((auth.jwt() -> 'app_metadata' ->> 'role') = 'admin');

drop policy if exists "Admins can delete products" on public.products;
create policy "Admins can delete products"
  on public.products for delete
  to authenticated
  using ((auth.jwt() -> 'app_metadata' ->> 'role') = 'admin');

insert into storage.buckets (id, name, public)
values ('product-images', 'product-images', true)
on conflict (id) do update set public = excluded.public;

drop policy if exists "Product images are publicly readable" on storage.objects;
create policy "Product images are publicly readable"
  on storage.objects for select
  using (bucket_id = 'product-images');

drop policy if exists "Admins can upload product images" on storage.objects;
create policy "Admins can upload product images"
  on storage.objects for insert
  to authenticated
  with check (
    bucket_id = 'product-images'
    and (auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
  );

drop policy if exists "Admins can update product images" on storage.objects;
create policy "Admins can update product images"
  on storage.objects for update
  to authenticated
  using (
    bucket_id = 'product-images'
    and (auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
  )
  with check (
    bucket_id = 'product-images'
    and (auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
  );

drop policy if exists "Admins can delete product images" on storage.objects;
create policy "Admins can delete product images"
  on storage.objects for delete
  to authenticated
  using (
    bucket_id = 'product-images'
    and (auth.jwt() -> 'app_metadata' ->> 'role') = 'admin'
  );

insert into public.products (id, name, price, category, description, image_url, in_stock)
values
  ('00000000-0000-4000-8000-000000000001', 'TEST - Stainless Steel 5-Piece Pot Set', 35000, 'Pots', '', '/uploads/stainless-pot-demo.svg', true),
  ('00000000-0000-4000-8000-000000000002', 'TEST - Non-Stick 7-Piece Cookware Set', 48000, 'Pots', '', '/uploads/nonstick-pot-demo.svg', true),
  ('00000000-0000-4000-8000-000000000003', 'TEST - Aluminium Cooking Pot Set', 22000, 'Pots', '', '/uploads/aluminium-pot-demo.svg', true),
  ('00000000-0000-4000-8000-000000000004', 'TEST - Large Aluminium Stock Pot', 19000, 'Pots', '', '/uploads/stock-pot-demo.svg', true),
  ('00000000-0000-4000-8000-000000000005', 'TEST - 3-Piece Stainless Steel Saucepan Set', 32000, 'Pots', '', '/uploads/saucepan-set-demo.svg', true),
  ('00000000-0000-4000-8000-000000000006', 'TEST - Granite-Coated Cooking Pot', 45000, 'Pots', '', '/uploads/granite-pot-demo.svg', true),
  ('00000000-0000-4000-8000-000000000007', 'TEST - Stainless Steel Casserole Set', 58000, 'Pots', '', '/uploads/casserole-set-demo.svg', true),
  ('00000000-0000-4000-8000-000000000008', 'TEST - Aluminium Saucepan Set', 27000, 'Pots', '', '/uploads/aluminium-saucepan-demo.svg', true),
  ('00000000-0000-4000-8000-000000000009', 'Stack', 1000, 'Wrappers', '', '/uploads/untitled23.jpg', true),
  ('00000000-0000-4000-8000-000000000010', 'TWO pice', 1000, 'Wrappers', '', '/uploads/image_243c4851.jpg', true)
on conflict (id) do nothing;
