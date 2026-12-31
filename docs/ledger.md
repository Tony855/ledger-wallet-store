# Delivery ledger

| Workstream | Status | Acceptance gate |
|---|---|---|
| Repository baseline and project rules | Complete | README and docs committed |
| Local database/cache compose | Complete | PostgreSQL and Redis services defined |
| Storefront shell and locale routes | In progress | Next.js 16.5.3 + React/React DOM 19.3.1 upgrade committed; build, typecheck, route and mobile checks pending |
| Product/catalog administration | Pending | API-backed localized catalog and admin CRUD |
| Cart and checkout | Pending | Server pricing, stock reservation and order tests |
| NestJS commerce API | Pending | Auth, RBAC, validation, audit and integration tests |
| Telegram ordering bot | Pending | Shared API and locale parity |
| TRC20 testnet observer | Pending | Network verification and idempotency tests |
| Security and production readiness | Pending | Independent review; mainnet disabled until approved |

Batch related work. Validate before merging to main. Never claim tests or merges that have not run.
