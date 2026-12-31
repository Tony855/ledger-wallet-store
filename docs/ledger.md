# Delivery ledger

| Workstream | Status | Acceptance gate |
|---|---|---|
| Repository baseline and project rules | Complete | README and architecture/security docs committed |
| Storefront shell and locale routes | CI passed | Next.js 16.5.3, React 19.3.1, TypeScript 7.1.2; typecheck and production build passed on commit 91e471a |
| Dependency/supply-chain hardening | In progress | Exact direct dependency versions, Actions pinned by SHA, Dependabot weekly, npm audit in CI; package-lock.json is still absent |
| PostgreSQL and Redis Compose | CI passed | PostgreSQL/Redis startup, healthchecks and Redis AOF assertion passed |
| Catalog and inventory schema | Implemented; CI passed on 91e471a | Eight-locale translation model, SKU variants, integer minor-unit pricing, balance constraints, append-only stock movements; migration and schema assertions passed |
| Catalog/inventory integrity tests | Added; CI pending | Test fixtures exercise supported locales, duplicate SKU, stock constraints, append-only movement update/delete; CI executes SQL test in a rollback transaction |
| Product/catalog administration | Pending | API-backed localized catalog and admin CRUD with RBAC |
| Cart and checkout | Pending | Server pricing, transactional stock reservation and order idempotency tests |
| NestJS commerce API | Pending | Auth, RBAC, validation, audit and integration tests |
| Telegram ordering bot | Pending | Shared API and locale parity |
| TRC20 testnet observer | Pending | Nile-only network verification and idempotency tests; mainnet disabled |
| Local deployment secret handling | In progress | Compose requires explicit database password; documentation and CI validation added |
| Security and production readiness | Pending | Independent review; signing-key isolation and operational controls before mainnet |

Batch related work. Validate before merging to main. Never claim tests or merges that have not run.
