# Owner Dashboard

Real-time, owner-facing view into the health of the business and the platform. Reads
directly from the Postgres tables populated by the AI Factory agents — it does not
duplicate data.

## Data sources

| Dashboard section | Source table(s) | Owning agent |
|---|---|---|
| Revenue / Profit / Loss / Cash Flow | `financial_records` | ai-finance-manager |
| Infrastructure cost | `cost_events` (cost_type = 'infrastructure') | ai-devops-engineer / ai-finance-manager |
| API cost | `cost_events` (cost_type = 'api') | ai-finance-manager |
| AI model cost | `cost_events` (cost_type = 'ai_model') | ai-finance-manager |
| Marketing spend | `cost_events` (cost_type = 'marketing') | ai-marketing-manager |
| Users / Partners / Drivers / Growth | `growth_metrics` | ai-growth-manager / ai-analytics-manager |
| Security posture | `audit_log`, security scan results | ai-security-engineer |
| Analytics | `growth_metrics`, custom queries | ai-analytics-manager |

See `schemas/dashboard_queries.sql` for the read queries backing each panel, and
`schemas/dashboard_api_contract.md` for the API shape the frontend consumes.

## Access
Owner Dashboard is read-only for all roles except `ai-finance-manager` (writes to
`financial_records`/`cost_events`) and `ai-growth-manager`/`ai-analytics-manager`
(writes to `growth_metrics`). All writes go through the backend API, never direct SQL
from the dashboard app.
