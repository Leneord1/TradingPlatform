# Data model (proposed)
PostgreSQL; use migrations, transactions, UTC timestamps and NUMERIC for money.
- Identity: users, roles, user_roles, preferences, data_entitlements.
- Watchlists: assets, watchlists, watchlist_items (unique list + asset).
- Data: market_bars (unique asset + interval + start + source), corporate_actions, fundamentals, etf_holdings, licensed news references.
- Analysis: strategies, model_versions, recommendations, recommendation_factors, backtests, model_metrics.
- Trading: broker_connections (encrypted token reference), broker_accounts, positions, order_confirmations, orders (unique account + client order ID), order_events, executions (unique broker fill ID).
- Operations: notifications, alert_rules, audit_logs, outbox_events.
Indexes by ownership and timestamps; enforce foreign keys, quantity/price checks, idempotency with transactional insert; use versioned records and retention per contract. Database schema not yet implemented.
