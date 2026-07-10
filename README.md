# INDIXA AI Factory

An autonomous AI software factory that builds, tests, documents, deploys, monitors, and
continuously improves large-scale software systems — including the INDIXA Super Platform.

This repository is a production bootstrap: real infrastructure, real database schema, real
CI/CD, and real configuration for 20 specialized AI agents that operate under a fixed set
of project rules and an explicit human-owner approval gate for critical decisions.

## Quick start

```bash
git clone <this-repo>
cd indixa-ai-factory
cp .env.example .env       # then edit .env with real secrets
bash scripts/bootstrap.sh  # installs deps, starts infra, migrates + seeds DB, validates
```

On Windows:
```powershell
Copy-Item .env.example .env   # then edit .env
./scripts/bootstrap.ps1
```

## What gets started

| Service       | Purpose                              | Default URL                 |
|---------------|---------------------------------------|------------------------------|
| PostgreSQL    | Primary relational datastore          | localhost:5432                |
| Redis         | Cache, queues, agent working memory   | localhost:6379                |
| n8n           | Automation / workflow orchestration   | http://localhost:5678         |
| pgAdmin       | Postgres administration UI            | http://localhost:5050         |
| Qdrant        | Vector DB for AI agent memory         | http://localhost:6333         |
| MinIO         | S3-compatible object storage          | http://localhost:9001 (console) |
| Open WebUI    | Chat interface for model interaction  | http://localhost:3010         |
| Dozzle        | Real-time Docker log viewer           | http://localhost:8888         |
| Uptime Kuma   | Uptime / status monitoring            | http://localhost:3011         |
| Prometheus    | Metrics collection                    | http://localhost:9090         |
| Grafana       | Dashboards                            | http://localhost:3030         |

## Repository layout

```
apps/                Frontend & mobile applications
backend/              Backend services and APIs
database/             Schema init, migrations, seeds, backups
automation/           Shared automation configuration
docker/               docker-compose.yml and container config
ai-factory/           The AI agent factory itself (see docs/AI_FACTORY.md)
monitoring/           Prometheus/Grafana configuration
security/             Security policies
owner-dashboard/      Owner-facing metrics dashboard (schemas + app)
docs/                 All project documentation
scripts/              Bootstrap/start/stop/verify/backup scripts
testing/              Unit, integration, and e2e tests
infrastructure/       IaC (Terraform, etc.)
tools/                Internal CLI tools
.github/              CI/CD workflows, CODEOWNERS, dependabot
```

## Documentation

- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) — system architecture
- [`docs/AI_FACTORY.md`](docs/AI_FACTORY.md) — how the 20 AI agents work together
- [`docs/ROADMAP.md`](docs/ROADMAP.md) — phased roadmap
- [`docs/PROJECT_RULES.md`](docs/PROJECT_RULES.md) — non-negotiable operating rules
- [`docs/DEVELOPMENT_GUIDE.md`](docs/DEVELOPMENT_GUIDE.md) — local dev workflow
- [`docs/CONTRIBUTING.md`](docs/CONTRIBUTING.md) — contribution guidelines
- [`docs/CHANGELOG.md`](docs/CHANGELOG.md) — release history
- [`docs/SECURITY.md`](docs/SECURITY.md) — security policy & reporting

## Validation

```bash
bash scripts/verify.sh
```

Checks folder structure, required config/docs/scripts, agent config integrity, and
Docker Compose syntax. CI runs an equivalent check on every push touching `ai-factory/**`.

## Status

Phase 1 (this repository): bootstrap infrastructure, AI agent configuration, CI/CD,
database schema, and documentation — complete. See `docs/ROADMAP.md` for Phase 2.
