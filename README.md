# TradingPlatform

Native C++23/C17 real-time stock and ETF intelligence platform with multi-strategy analysis and manually confirmed brokerage orders. Public multi-user architecture; sandbox first. **Scaffold only: no connected market feed, users, AI signals or live brokerage execution.**

## Start here
- [Implementation plan](.cursor/rules/plan.mdc)
- [Requirements](docs/SRS.md)
- [Architecture](docs/ARCHITECTURE.md)
- [Security](docs/SECURITY.md)
- [Validation](docs/TEST_PLAN.md)

## Build baseline
Linux, GCC or Clang with C++23 support, CMake >= 3.25 and Ninja.
```sh
cmake --preset debug
cmake --build --preset debug
ctest --preset debug
```
The baseline is dependency-free. Real integrations will be introduced in their milestones; binaries currently print scaffold status and exit. Alternatively run `bash scripts/smoke.sh` using GCC/G++ without CMake.

## Directory layout
```
apps/          API server, market engine, isolated order service
core/          Market types, indicators, strategies, risk, inference,
               backtesting, concurrency and memory
adapters/      Alpaca, PostgreSQL and OpenAI interfaces
frontend/      React/TypeScript application (planned)
research/      Offline training and datasets (no licensed data committed)
models/        Model manifests, no binaries
database/      SQL migrations and seed fixtures
benchmarks/    Performance tests
tests/         Unit, integration, load and fixture suites
infrastructure/ Docker, Terraform and monitoring
docs/          Requirements, design, security, compliance and test plans
config/        Non-secret defaults
scripts/       Development utilities
.cursor/rules/ Plan and project roadmap
```

No real-money orders. Live use and public data distribution require licensing, brokerage approval, legal and security review.
