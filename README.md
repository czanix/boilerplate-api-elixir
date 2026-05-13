# Czanix Boilerplate: Elixir / Phoenix API

[![Elixir](https://img.shields.io/badge/Elixir-1.19-4B275F?style=for-the-badge&logo=elixir&logoColor=white)](https://elixir-lang.org/)
[![Phoenix](https://img.shields.io/badge/Phoenix-1.8-FD4F00?style=for-the-badge&logo=phoenixframework&logoColor=white)](https://phoenixframework.org/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-316192?style=for-the-badge&logo=postgresql&logoColor=white)](https://www.postgresql.org/)

Fundação de alta performance em **Elixir e Phoenix**, projetada para lidar com milhões de conexões simultâneas (WebSockets) com consumo mínimo de memória.

Este boilerplate segue rigorosamente o padrão **Czanix Olympus Tier (Top 0.01%)**.

## 🚀 Setup One-Click

1. Copie o arquivo `.env.example` para `.env`
2. Suba o banco de dados e o OpenTelemetry (Jaeger):
```bash
docker-compose up -d
```
3. Instale as dependências e rode as migrations:
```bash
mix deps.get
mix ecto.setup
```
4. Rode a API:
```bash
mix phx.server
```

## 📐 Architecture Decision Records (ADRs)

Para garantir consistência em todo o ecossistema Czanix, este projeto segue nossas diretrizes globais:

- [ADR-001: INT/BIGINT PK + UUID público](docs/adrs/001-bigint-pk-uuid-public.md)
- [ADR-002: Result Pattern vs Exceptions](docs/adrs/002-result-pattern-over-exceptions.md)
- [ADR-003: Clean Architecture com limites pragmáticos](docs/adrs/003-clean-architecture-boundaries.md)
- [ADR-004: Princípios de Modelagem de Dados](docs/adrs/004-database-design-principles.md)
- [ADR-005: Partitioning para Tabelas de Alto Volume](docs/adrs/005-table-partitioning.md)
- [ADR-006: Connection Pooling e Pool Sizing](docs/adrs/006-connection-pooling.md)
- [ADR-007: VACUUM, Autovacuum e Bloat Prevention](docs/adrs/007-vacuum-autovacuum.md)
- [ADR-008: Read Replicas e Separação de Leitura/Escrita](docs/adrs/008-read-replicas.md)
- [ADR-009: Observabilidade e Testes de Carga](docs/adrs/009-observability-load-testing.md)
- [ADR-010: LLMOps, Agentes e Resiliência Extrema (Top 0.01%)](docs/adrs/010-top-tier-engineering.md)

## 📊 K6 Load Testing

Para validar que o sistema aguenta o tráfego estipulado no SLA, rode os testes de carga:

```bash
k6 run tests/load/k6-script.js
```
*O SLA padrão exige p(95) < 200ms.*
