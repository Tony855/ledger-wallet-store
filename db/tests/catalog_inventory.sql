-- Database-level integrity tests for catalog and inventory.
-- The entire test runs in a transaction and leaves no fixture data behind.
BEGIN;

DO $$
DECLARE
  product_id uuid;
  variant_id uuid;
  rejected boolean;
BEGIN
  INSERT INTO commerce.products (slug, status)
  VALUES ('ci-inventory-integrity-fixture', 'active')
  RETURNING id INTO product_id;

  INSERT INTO commerce.product_translations (product_id, locale, name)
  VALUES
    (product_id, 'en', 'CI inventory fixture'),
    (product_id, 'zh-CN', 'CI 库存测试商品');

  INSERT INTO commerce.product_variants (product_id, sku, option_values, price_minor, currency)
  VALUES (product_id, 'CI-INV-001', '{"color":"black"}', 12900, 'USD')
  RETURNING id INTO variant_id;

  INSERT INTO commerce.inventory_balances (variant_id, on_hand, reserved)
  VALUES (variant_id, 5, 0);

  INSERT INTO commerce.inventory_movements
    (variant_id, movement_type, quantity_delta, reference_type, reference_id, reason)
  VALUES (variant_id, 'opening', 5, 'ci_test', 'catalog-inventory-001', 'Initial CI stock');

  UPDATE commerce.inventory_balances AS balance
  SET reserved = 2, version = version + 1, updated_at = now()
  WHERE balance.variant_id = variant_id;

  IF NOT EXISTS (
    SELECT 1 FROM commerce.inventory_balances
    WHERE inventory_balances.variant_id = variant_id
      AND on_hand = 5 AND reserved = 2 AND version = 1
  ) THEN
    RAISE EXCEPTION 'inventory balance update assertion failed';
  END IF;

  rejected := false;
  BEGIN
    UPDATE commerce.inventory_movements
    SET reason = 'tampered'
    WHERE reference_id = 'catalog-inventory-001';
  EXCEPTION WHEN raise_exception THEN
    rejected := (SQLERRM = 'inventory movements are append-only');
  END;
  IF NOT rejected THEN
    RAISE EXCEPTION 'inventory movement UPDATE was not rejected';
  END IF;

  rejected := false;
  BEGIN
    DELETE FROM commerce.inventory_movements
    WHERE reference_id = 'catalog-inventory-001';
  EXCEPTION WHEN raise_exception THEN
    rejected := (SQLERRM = 'inventory movements are append-only');
  END;
  IF NOT rejected THEN
    RAISE EXCEPTION 'inventory movement DELETE was not rejected';
  END IF;

  rejected := false;
  BEGIN
    UPDATE commerce.inventory_balances
    SET reserved = 6
    WHERE inventory_balances.variant_id = variant_id;
  EXCEPTION WHEN check_violation THEN
    rejected := true;
  END;
  IF NOT rejected THEN
    RAISE EXCEPTION 'reserved stock greater than on-hand was not rejected';
  END IF;

  rejected := false;
  BEGIN
    INSERT INTO commerce.product_translations (product_id, locale, name)
    VALUES (product_id, 'fr', 'Unsupported locale');
  EXCEPTION WHEN check_violation THEN
    rejected := true;
  END;
  IF NOT rejected THEN
    RAISE EXCEPTION 'unsupported locale was not rejected';
  END IF;

  rejected := false;
  BEGIN
    INSERT INTO commerce.product_variants (product_id, sku, price_minor, currency)
    VALUES (product_id, 'CI-INV-001', 100, 'USD');
  EXCEPTION WHEN unique_violation THEN
    rejected := true;
  END;
  IF NOT rejected THEN
    RAISE EXCEPTION 'duplicate SKU was not rejected';
  END IF;
END;
$$;

ROLLBACK;
