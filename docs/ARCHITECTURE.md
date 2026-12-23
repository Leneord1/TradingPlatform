# System architecture
```mermaid
flowchart LR
    Feed[Provider or Replay] --> Engine[Native Market Engine]
    Engine --> Core[Indicators and Strategies]
    Core --> ML[ONNX and Risk]
    ML --> API[Drogon API]
    Engine --> API
    API <--> UI[React UI]
    API --> DB[(PostgreSQL)]
    UI --> API
    API --> Order[Isolated Order Service]
    Order <--> Broker[Sandbox Broker]
    Order --> DB
    ML --> Explain[Async LLM Worker]
    Explain --> API
```
Engine uses event loops, per-instrument partition ownership, bounded queues and immutable snapshots. Versioned local IPC is proposed between engine and API; confirm protocol in M0. Order service has separate credentials and durable state. Batch persistence outside hot path; coalesce UI quotes, never silently drop order events. PostgreSQL authoritative. Defer Redis/Kafka/TimescaleDB until benchmarks justify. No service is implemented by this diagram.
