# Ledger Wallet Store

A multilingual Ledger hardware-wallet storefront and Telegram ordering system. Website and bot share one commerce API, catalog, inventory, customer identity, order service, and payment-verification pipeline.

> Independent retailer project. Not an official Ledger website or service. Ledger is a trademark of its respective owner.

## Baseline
- Languages: English (default), Simplified Chinese, Thai, Vietnamese, Burmese, Khmer, Malay, Indonesian.
- Payments: USDT on TRON TRC20 first; server-side idempotent verification.
- Inventory: manually managed by administrators.
- Runtime: Docker Compose, PostgreSQL, Redis.
- Security: never request or store customer recovery phrases/private keys. Never put merchant wallet private keys in source, the application database, or web/Bot/API containers.

See `docs/architecture.md`, `docs/i18n.md`, and `docs/payment-safety.md`.

Copy `.env.example` to `.env`, set local values, then run `docker compose up -d`.

Mainnet payments remain disabled until isolated signing and operational security are reviewed.