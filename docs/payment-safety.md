# TRC20 payment safety baseline

- First milestone is TRON Nile testnet only. Mainnet settlement is disabled by default.
- Verify network, canonical USDT TRC20 contract for that network, successful receipt, destination, exact token amount, confirmation policy, payment window and unique transaction/event identity.
- Use integer token units, never floating point for money.
- Make ingestion and settlement idempotent under retries and concurrent workers.
- Route underpayments, overpayments, late payments, wrong-chain transfers and duplicate claims to manual review.
- Never store merchant signing keys in source, PostgreSQL, Redis, web, bot or API containers. The chain observer is read-only. Future signing must be isolated and independently reviewed.
- Never request or store customer Ledger recovery phrases or private keys.
