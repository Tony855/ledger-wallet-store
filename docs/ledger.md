# Delivery ledger

| Workstream | Status | Acceptance gate |
|---|---|---|
| Repository baseline and project rules | Complete | README and architecture/security docs committed |
| Storefront shell and locale routes | CI passed | Next.js 16.5.3, React 19.3.1, TypeScript 7.1.2; typecheck and production build passed on commit 4d127b3 |
| Dependency/supply-chain hardening | In progress | Exact direct dependency versions, Actions pinned by SHA, Dependabot weekly, npm audit in CI; package-lock.json is still absent |
| PostgreSQL and Redis Compose | CI passed | PostgreSQL 19.0 and Redis 8.12.2 startup, healthchecks and Redis AOF assertion passed on commit 310afc7 |
| Product/catalog administration | Pending | API-backed localized catalog and admin CRUD |
| Cart and checkout | Pending | Server pricing, stock reservation and order tests |
| NestJS commerce API | Pending | Auth, RBAC, validation, audit and integration tests |
| Telegram ordering bot | Pending | Shared API and locale parity |
| TRC20 testnet observer | Pending | Network verification and idempotency tests |
| Local deployment secret handling | In progress | Compose requires explicit database password; documentation and CI validation added in this batch |
| Security and production readiness | Pending | Independent review; mainnet disabled until approved |

Batch related work. Validate before merging to main. Never claim tests or merges that have not run.
