# Catalog and inventory data model

The first migration is `db/migrations/0001_catalog_inventory.sql`.

- `commerce.products` stores language-neutral product identity and publication state.
- `product_translations` stores the eight supported locales independently. The API must resolve the requested locale, then fall back to `en`; it must not fabricate missing translations.
- Categories use the same language-neutral + translation split.
- `product_variants` owns unique SKUs, structured option values, and integer minor-unit prices. Never use floating point for prices.
- `inventory_balances` is the transactional current balance. `on_hand` includes reserved units; available stock is `on_hand - reserved`.
- `inventory_movements` is append-only and records every stock change. Corrections must be compensating movements, never edits/deletes.

Inventory writes must run in one database transaction: lock the balance row, validate the requested quantity, update the balance with a version increment, and append the matching movement. Use a unique business reference/idempotency key in the service layer before enabling order-driven reservations. Do not expose direct database writes to the storefront or Telegram bot.

This migration establishes the catalog and manual inventory foundation only. It does not yet implement admin authentication/RBAC, stock reservation APIs, order checkout, or fulfillment.
