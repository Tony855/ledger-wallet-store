# Database integrity test coverage

Run `db/tests/catalog_inventory.sql` after applying migrations to a disposable database.

The transaction-scoped test verifies:
- supported locale constraint and rejection of unsupported locale identifiers;
- unique SKU enforcement;
- inventory balance invariant `0 <= reserved <= on_hand`;
- inventory movement append-only behavior for both UPDATE and DELETE;
- a valid balance version increment.

The test rolls back its fixtures. It does not replace service-level tests for concurrent reservations, idempotency keys, row locking, or movement/balance atomicity; those require the commerce API transaction layer.
