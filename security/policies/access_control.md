# Access Control Policy

## Principle
Least privilege by default. Every credential, database role, and API key is scoped to the
minimum access required for its function.

## Database access
- `indixa_readonly` — SELECT only, used for analytics/reporting agents
  (`ai-analytics-manager`, `ai-finance-manager` read paths)
- `indixa_app` — SELECT/INSERT/UPDATE/DELETE, used by backend services
- Direct superuser (`POSTGRES_USER`) access is restricted to migrations and break-glass
  operations only

## Secrets management
- All secrets live in `.env` (gitignored) or a proper secrets manager in production —
  never hardcoded, never logged.
- Rotate `JWT_SECRET`, `REFRESH_TOKEN_SECRET`, `N8N_ENCRYPTION_KEY`, and all service
  passwords on a regular cadence (recommended: every 90 days) and immediately on
  suspected compromise.

## AI agent access boundaries
- Each agent's `decision_rights` (in `role.yaml`) defines what it may act on directly.
- Owner-Approval-Required categories (see `ai-factory/rules/PROJECT_RULES.md` Rule 9)
  cannot be actioned by any agent without human sign-off, enforced procedurally via the
  `ai_task_runs.requires_owner_approval` flag.

## Review cadence
`ai-security-engineer` reviews access control configuration quarterly and after any
incident.
