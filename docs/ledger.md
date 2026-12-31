# Delivery ledger

| Workstream | Status | Acceptance gate |
|---|---|---|
| Repository baseline and project rules | Complete | README and docs committed |
| Local database/cache compose | In progress | PostgreSQL 19 and Redis 8.12 images configured; clean-volume startup and compatibility checks pending |
| Storefront shell and locale routes | In progress | Latest stable dependency versions pinned: Next.js 16.5.3, React 19.3.1, TypeScript 7.1.2, Node.js 26.15.1; CI/build verification pending |
| Product/catalog administration | Pending | API-backed localized catalog and admin CRUD |
| Cart and checkout | Pending | Server pricing, stock reservation and order tests |
| NestJS commerce API | Pending | Auth, RBAC, validation, audit and integration tests |
| Telegram ordering bot | Pending | Shared API and locale parity |
| TRC20 testnet observer | Pending | Network verification and idempotency tests |
| Security and production readiness | Pending | Independent review; mainnet disabled until approved |

Batch related work. Validate before merging to main. Never claim tests or merges that have not run.
