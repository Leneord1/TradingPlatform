# API contract (proposed)
Prefix /api/v1. JSON, authenticated resource ownership, pagination and structured errors.
| Method | Path | Purpose |
|---|---|---|
| GET | /assets | Search |
| GET | /assets/{symbol}/quote | Latest entitled quote |
| GET | /assets/{symbol}/bars | Historical candles |
| GET/POST | /watchlists | List/create |
| POST/DELETE | /watchlists/{id}/items/{symbol} | Add/remove |
| GET | /strategies | Supported strategies |
| GET | /recommendations | Strategy signals |
| POST | /brokerages/{provider}/connect | OAuth initiation |
| GET | /portfolio | Broker balances and holdings |
| POST | /orders/preview | Preview and issue confirmation |
| POST | /orders | Submit confirmed order with Idempotency-Key |
| GET | /orders/{id} | Status |
| POST | /orders/{id}/cancel | Cancellation |
| GET | /notifications | Alerts |
| POST/GET | /backtests | Create/list tests |
Use 201 for created records, 202 for asynchronous acceptance, 400 invalid values, 401 unauthenticated, 403 unauthorized, 404 unavailable resource, 409 idempotency conflict, 429 rate limit, 503 unavailable. WS market quotes/bars and strategy signals enforce entitlements; private portfolio/order channels derive user identity server-side. Never claim accepted means filled.
