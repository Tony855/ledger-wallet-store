# Delivery ledger

| Workstream | Status | Acceptance gate |
|---|---|---|
| Repository baseline and project rules | Complete | README and docs committed |
| Local database/cache compose | In progress | PostgreSQL 19.0-alpine3.25 and Redis 8.12.2-alpine pinned; runtime and persistence checks pending |
| Storefront shell and locale routes | CI passed | Next.js 16.5.3, React 19.3.1, TypeScript 7.1.2, Node.js 26.15.1; typecheck and production build passed on commit b581710 |
| Product/catalog administration | Pending | API-backed localized catalog and admin CRUD |
| Cart and checkout | Pending | Server pricing, stock reservation and order tests |
| NestJS commerce API | Pending | Auth, RBAC, validation, audit and integration tests |
| Telegram ordering bot | Pending | Shared API and locale parity |
| TRC20 testnet observer | Pending | Network verification and idempotency tests |
| Dependency/supply-chain hardening | In progress | GitHub Actions pinned by SHA; npm audit added; Dependabot weekly; package-lock.json still missing |\n| Security and production readiness | Pending | Independent review; mainnet disabled until approved |

Batch related work. Validate before merging to main. Never claim tests or merges that have not run.
