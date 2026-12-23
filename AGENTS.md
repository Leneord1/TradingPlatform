# TradingPlatform engineering instructions

Read .cursor/rules/plan.mdc before implementing or changing architecture. Treat its milestones, scope and release gates as authoritative. Preserve C++23/C17 native core, bounded workloads, tenant isolation, durable order state, and sandbox-only defaults. Do not introduce dependencies or change planned targets without documenting the rationale. Run applicable tests, report actual results, and update the plan only for verified completed tasks.
