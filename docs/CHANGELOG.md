# Changelog

All notable changes to this repository are documented here.
Format loosely follows [Keep a Changelog](https://keepachangelog.com/).

## [0.1.0] — Initial Bootstrap

### Added
- Monorepo scaffolding (`pnpm-workspace.yaml`, `turbo.json`, root `package.json`)
- Production Docker Compose stack: PostgreSQL, Redis, n8n, pgAdmin, Qdrant, MinIO,
  Open WebUI, Dozzle, Uptime Kuma, Prometheus, Grafana — with healthchecks, restart
  policies, persistent volumes, and isolated bridge networks
- Database schema: `users`, `ai_agents`, `ai_task_runs`, `ai_evaluations`,
  `financial_records`, `cost_events`, `growth_metrics`, `audit_log`,
  `ai_learning_events`, plus role-based grants and a migration runner
- 20 fully configured AI agents under `ai-factory/agents/` (role.yaml + system_prompt.md
  + README for each), covering CEO/COO/CTO down through specialized engineering,
  business, and operations roles
- AI Factory rules (`PROJECT_RULES.md`, `AGENT_ORCHESTRATION.md`), workflows
  (feature development, release pipeline, continuous learning loop), shared prompts,
  templates (feature spec, ADR, postmortem), and an evaluation rubric
- CI/CD: `.github/workflows/ci.yml` (lint, test, docker build, security scan),
  `cd.yml` (build/push/deploy/rollback), `ai-factory-validate.yml`
- CODEOWNERS and Dependabot configuration
- Full documentation set: README, ARCHITECTURE, AI_FACTORY, ROADMAP, PROJECT_RULES,
  DEVELOPMENT_GUIDE, CONTRIBUTING, CHANGELOG, SECURITY
- Bootstrap/verify/start/stop/backup scripts for both bash and PowerShell
