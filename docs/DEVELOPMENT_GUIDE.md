# Development Guide

## Prerequisites
- Node.js >= 20
- pnpm >= 9 (`corepack enable && corepack prepare pnpm@9.1.0 --activate`)
- Docker + Docker Compose v2
- (Optional) `psql` client for direct DB access

## First-time setup
```bash
cp .env.example .env    # edit with real values
bash scripts/bootstrap.sh
```

## Day to day

```bash
bash scripts/start.sh     # bring up infra + dev servers
bash scripts/stop.sh      # stop everything (data volumes preserved)
pnpm run dev              # app dev servers only (infra must already be up)
pnpm run lint             # lint all workspaces
pnpm run test             # full test suite (unit + integration + e2e via turbo)
pnpm run test:unit         # just unit tests
bash scripts/verify.sh    # full repository validation
```

## Database workflow

```bash
bash database/migrations/run.sh   # apply pending migrations (idempotent)
bash database/seeds/run.sh         # apply seed data (idempotent)
bash scripts/backup.sh             # snapshot Postgres + Qdrant to database/backups/<timestamp>
```

New migrations go in `database/migrations/` named `YYYYMMDDHHMMSS_description.sql` —
timestamp prefix ensures correct ordering.

## Working on the AI Factory

- Each agent lives in `ai-factory/agents/{agent-key}/` with `role.yaml` (structured
  definition) and `system_prompt.md` (the actual prompt used in API calls).
- Changes to `ai-factory/rules/` or any `role.yaml` require review per `.github/CODEOWNERS`
  (tech-leads).
- Run `bash scripts/verify.sh --ai-factory-only` after any agent config change to confirm
  every `role.yaml` still parses and required files are present.

## Code style
- Formatting: Prettier (`.prettierrc`) — run `pnpm run format` before committing.
- Linting: ESLint (`.eslintrc.json`) — run `pnpm run lint:fix` to auto-fix what's fixable.
- Editor defaults: `.editorconfig` (2-space indent, LF line endings, final newline).

## Branching & PRs
See `docs/CONTRIBUTING.md`.
