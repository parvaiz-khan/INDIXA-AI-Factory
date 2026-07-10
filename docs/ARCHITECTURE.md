# Architecture

## Overview

INDIXA AI Factory is a monorepo (pnpm workspaces + turborepo) hosting:
1. **Application layer** — `apps/` (web/mobile), `backend/` (APIs and services)
2. **Data layer** — PostgreSQL (system of record), Redis (cache/queues/working memory),
   Qdrant (vector memory for AI agents), MinIO (object storage)
3. **AI Factory layer** — `ai-factory/`, 20 specialized AI agents with defined roles,
   decision rights, and reporting lines (see `docs/AI_FACTORY.md`)
4. **Automation layer** — n8n for cross-system workflow orchestration, GitHub Actions for
   CI/CD
5. **Observability layer** — Prometheus + Grafana (metrics), Dozzle (logs), Uptime Kuma
   (external uptime checks)
6. **Owner layer** — `owner-dashboard/`, a real-time view into revenue, cost, growth,
   security, and operational health, mediated by the AI Owner Assistant

## Data flow

```
User/Partner Request
    → apps/ (frontend/mobile)
    → backend/ (API layer)
    → PostgreSQL (system of record) / Redis (cache)
    → Qdrant (AI memory, when AI-driven features are involved)
```

```
AI Factory Task Lifecycle
    ai-factory/agents/{agent}/role.yaml + system_prompt.md
    → Anthropic API call (model: claude-sonnet-4-6)
    → ai_task_runs row created (status: pending → in_progress → completed/blocked)
    → ai_evaluations row scored against ai-factory/evaluations/task_quality_rubric.yaml
    → ai_learning_events emitted → ai-factory/workflows/learning_loop.yaml consumes them
```

## Why these technology choices

- **PostgreSQL** — strong consistency for financial/operational data (see
  `ai-factory/knowledge/architecture-decisions/0001-monorepo-structure.md` and future ADRs)
- **Redis** — sub-millisecond working memory for in-flight agent tasks; also backs n8n
- **Qdrant** — semantic search over long-term agent memory and shared knowledge
- **n8n** — low-code orchestration for integrations that don't need custom agent logic
- **MinIO** — S3-compatible so it's a drop-in swap for a managed cloud object store later
- **Prometheus/Grafana** — industry-standard, self-hostable observability stack
- **pnpm + turborepo** — fast, disk-efficient monorepo tooling with correct workspace
  dependency graphs

## Network topology (Docker)

Three bridge networks isolate concerns:
- `indixa-backend` — Postgres, Redis, n8n, pgAdmin, MinIO
- `indixa-ai` — n8n, Qdrant, Open WebUI (AI-facing services)
- `indixa-monitoring` — Dozzle, Uptime Kuma, Prometheus, Grafana

See `docker/docker-compose.yml` for the authoritative definition.

## Extending the architecture

Any change to this document or to cross-cutting architecture must go through
`ai-architect` and be approved by `ai-cto` (see `ai-factory/rules/AGENT_ORCHESTRATION.md`).
Record significant decisions as a new file in
`ai-factory/knowledge/architecture-decisions/` using
`ai-factory/templates/adr_template.md`.
