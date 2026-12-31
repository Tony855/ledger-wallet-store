# Dependency and supply-chain policy

## Version policy
- Use stable releases only. Never use alpha, beta, rc, preview, canary, nightly, or development tags in production.
- Pin direct npm dependencies to exact versions; do not use caret, tilde, wildcard, or latest ranges.
- Pin Docker images to explicit patch and distro tags. Before production deployment, pin multi-platform image digests and update them through reviewed pull requests.
- Pin GitHub Actions to full commit SHAs and retain a comment with the corresponding release tag.
- Node.js must use an actively supported LTS release.

## Continuous maintenance
- Dependabot checks npm packages, GitHub Actions, and Docker images weekly.
- CI runs npm audit with a high-severity threshold, TypeScript checks, and a production build.
- Dependency updates must pass CI and compatibility review before merge.

## Lockfile gate
- `package-lock.json` is currently absent. CI still uses `npm install`, so transitive dependency resolution is not yet fully reproducible.
- Before switching CI to `npm ci`, generate and commit a complete lockfile using the pinned Node/npm toolchain.
- Do not hand-author or partially synthesize a lockfile.
