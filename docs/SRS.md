# Software requirements specification
## MVP
- FR-01 OIDC login, MFA for orders, account recovery, roles and tenant isolation.
- FR-02 Private watchlists, search for supported US stocks and ETFs.
- FR-03 Entitled live quotes, OHLCV charts, timestamps and stale status.
- FR-04 Intraday/swing/long-term indicators, horizon-specific signals, evidence/risk/expiry.
- FR-05 Price and signal alerts, notification preferences.
- FR-06 Approved brokerage sandbox connection, holdings, buying power.
- FR-07 Manual market/limit preview, confirmation, submission, status, partial fills and cancellation.
- FR-08 Reproducible backtesting and paper execution.
- FR-09 Audit logs, administrative disable switches, model history and monitoring.
## Exclusions
Automated orders, shorting, leverage, derivatives, crypto, embedded custody, multiple brokers, unlicensed data redistribution.
## Quality
Bounded resources, measurable tail latency, tenant isolation, idempotency and correct monetary rounding; targets in PERFORMANCE.md. Public release depends on COMPLIANCE.md.
