# Architecture baseline

The Next.js storefront and Telegram bot are presentation channels. A shared NestJS API owns identity, catalog, localized content, cart, checkout, orders, stock reservations, payment intents, fulfillment and audit events. PostgreSQL is the system of record; Redis supports rate limiting, short-lived state and background jobs. A dedicated read-only chain observer verifies TRC20 transfers and emits idempotent payment events; it never signs or broadcasts transactions.

Order lifecycle: draft -> pending_payment -> paid -> processing -> shipped -> delivered. Alternative terminal/review states include expired, cancelled, refunded and payment_review. Stock updates must be transactional and idempotent. Client callbacks are never proof of payment.

The store must identify itself as an independent retailer and must not imply official Ledger affiliation. Product imagery, trademarks, warranty and sourcing claims require review before launch.
