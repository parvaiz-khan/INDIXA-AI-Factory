# Roadmap

## Phase 1 — Bootstrap (this repository) ✅
- Repository structure, tooling, and conventions
- Production Docker stack (Postgres, Redis, n8n, pgAdmin, Qdrant, MinIO, Open WebUI,
  Dozzle, Uptime Kuma, Prometheus, Grafana)
- Database schema: users, AI agent registry, task runs, evaluations, financials, cost
  events, growth metrics, audit log, learning events
- CI/CD: lint, test, security scan, docker build/push, deploy, rollback path
- 20 AI agent configurations with defined roles, decision rights, and escalation paths
- AI Factory rules, orchestration model, workflows, prompts, evaluation rubric
- Full documentation set and bootstrap/verify/start/stop/backup scripts

## Phase 2 — Core Platform Build (next)
- Implement `backend/` service(s) per `ai-factory/workflows/feature_development.yaml`
- Stand up `apps/web` and `apps/mobile` (Flutter) shells
- Wire `owner-dashboard/` to real data (financial_records, cost_events, growth_metrics)
- Connect Anthropic API calls for each agent to a real orchestration runtime (n8n or a
  custom `tools/cli` runner)
- Populate Qdrant collections and validate the memory retrieval loop end-to-end

## Phase 3 — Production Hardening
- Load testing and capacity planning
- Full security review by `ai-security-engineer` (pen test class findings closed)
- SLOs/SLAs defined and wired into Grafana alerting
- Disaster recovery drill using `scripts/backup.sh` restore path

## Phase 4 — Growth & Scale
- `ai-growth-manager` experiment framework live
- Multi-region deployment strategy (infrastructure/terraform)
- AI Learning Engine's proposed-change pipeline running continuously in production

## Ownership
Each phase is owned jointly by `ai-cto` (technical scope) and `ai-coo` (execution),
prioritized by `ai-product-manager`, and ultimately approved by `ai-ceo` /
the human Owner for anything crossing an Owner-Approval-Required boundary.
