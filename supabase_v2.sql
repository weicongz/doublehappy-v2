-- Double Happy v2 schema

create table if not exists reservations (
  id bigserial primary key,
  store text not null,
  name text not null,
  phone text not null,
  guests int not null,
  reservation_time text not null,
  notes text,
  created_at timestamptz not null default now()
);

create table if not exists menu_categories (
  id bigserial primary key,
  name text not null,
  sort_order int not null default 10,
  active boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists menu_items (
  id bigserial primary key,
  store text not null default 'all', -- 'all' or store slug
  category_id bigint not null references menu_categories(id),
  name text not null,
  description text,
  price_cents int not null,
  image_url text,
  active boolean not null default true,
  sort_order int not null default 10,
  created_at timestamptz not null default now()
);

create table if not exists orders (
  id bigserial primary key,
  store text not null,
  order_type text not null default 'pickup',
  customer_name text,
  customer_phone text,
  amount_cents int not null,
  status text not null default 'pending',
  stripe_session_id text,
  created_at timestamptz not null default now()
);

-- Seed categories if empty
insert into menu_categories (name, sort_order)
select * from (values
  ('Signature', 10),
  ('Skewers', 20),
  ('Drinks', 30)
) as v(name, sort_order)
where not exists (select 1 from menu_categories);

-- Seed a few items if empty
insert into menu_items (store, category_id, name, description, price_cents, image_url, sort_order)
select
  'all',
  (select id from menu_categories where name='Signature' limit 1),
  'Hotpot Chicken (Signature)',
  'Classic spicy hotpot chicken, rich broth.',
  4990,
  null,
  10
where not exists (select 1 from menu_items where name='Hotpot Chicken (Signature)');
