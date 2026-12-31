-- Initial normalized catalog and inventory model.
-- Apply once through the migration runner; do not edit after release.
BEGIN;

CREATE SCHEMA commerce;

CREATE TABLE commerce.products (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  slug text NOT NULL UNIQUE,
  brand text NOT NULL DEFAULT 'Ledger',
  status text NOT NULL DEFAULT 'draft'
    CHECK (status IN ('draft', 'active', 'archived')),
  sort_order integer NOT NULL DEFAULT 0,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE commerce.product_translations (
  product_id uuid NOT NULL REFERENCES commerce.products(id) ON DELETE CASCADE,
  locale varchar(10) NOT NULL
    CHECK (locale IN ('en', 'zh-CN', 'th', 'vi', 'my', 'km', 'ms', 'id')),
  name text NOT NULL,
  short_description text,
  description text,
  seo_title text,
  seo_description text,
  updated_at timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (product_id, locale)
);

CREATE TABLE commerce.categories (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  slug text NOT NULL UNIQUE,
  parent_id uuid REFERENCES commerce.categories(id) ON DELETE SET NULL,
  sort_order integer NOT NULL DEFAULT 0,
  is_active boolean NOT NULL DEFAULT true,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE commerce.category_translations (
  category_id uuid NOT NULL REFERENCES commerce.categories(id) ON DELETE CASCADE,
  locale varchar(10) NOT NULL
    CHECK (locale IN ('en', 'zh-CN', 'th', 'vi', 'my', 'km', 'ms', 'id')),
  name text NOT NULL,
  description text,
  PRIMARY KEY (category_id, locale)
);

CREATE TABLE commerce.product_categories (
  product_id uuid NOT NULL REFERENCES commerce.products(id) ON DELETE CASCADE,
  category_id uuid NOT NULL REFERENCES commerce.categories(id) ON DELETE CASCADE,
  PRIMARY KEY (product_id, category_id)
);

CREATE TABLE commerce.product_variants (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  product_id uuid NOT NULL REFERENCES commerce.products(id) ON DELETE RESTRICT,
  sku text NOT NULL UNIQUE,
  option_values jsonb NOT NULL DEFAULT '{}'::jsonb
    CHECK (jsonb_typeof(option_values) = 'object'),
  price_minor bigint NOT NULL CHECK (price_minor >= 0),
  currency char(3) NOT NULL DEFAULT 'USD'
    CHECK (currency = upper(currency)),
  is_active boolean NOT NULL DEFAULT true,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE commerce.inventory_balances (
  variant_id uuid PRIMARY KEY REFERENCES commerce.product_variants(id) ON DELETE RESTRICT,
  on_hand bigint NOT NULL DEFAULT 0 CHECK (on_hand >= 0),
  reserved bigint NOT NULL DEFAULT 0 CHECK (reserved >= 0 AND reserved <= on_hand),
  version bigint NOT NULL DEFAULT 0 CHECK (version >= 0),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE commerce.inventory_movements (
  id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  variant_id uuid NOT NULL REFERENCES commerce.product_variants(id) ON DELETE RESTRICT,
  movement_type text NOT NULL
    CHECK (movement_type IN ('opening', 'receipt', 'adjustment', 'reservation', 'release', 'sale', 'return')),
  quantity_delta bigint NOT NULL CHECK (quantity_delta <> 0),
  reference_type text,
  reference_id text,
  actor_id uuid,
  reason text,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX products_status_sort_idx ON commerce.products(status, sort_order);
CREATE INDEX variants_product_active_idx ON commerce.product_variants(product_id, is_active);
CREATE INDEX inventory_movements_variant_created_idx
  ON commerce.inventory_movements(variant_id, created_at DESC);
CREATE INDEX product_categories_category_idx ON commerce.product_categories(category_id);

CREATE FUNCTION commerce.reject_inventory_movement_mutation()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  RAISE EXCEPTION 'inventory movements are append-only';
END;
$$;

CREATE TRIGGER inventory_movements_append_only
BEFORE UPDATE OR DELETE ON commerce.inventory_movements
FOR EACH ROW EXECUTE FUNCTION commerce.reject_inventory_movement_mutation();

COMMIT;
