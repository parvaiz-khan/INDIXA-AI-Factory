# testing/

Cross-cutting test suites, owned by ai-qa-engineer:
- `unit/` — fast, isolated unit tests (no network/db)
- `integration/` — tests against real Postgres/Redis (via docker compose services in CI)
- `e2e/` — full end-to-end tests against a running stack (Playwright recommended)

Package-local unit tests should live alongside their source under `apps/*` or
`backend/*`; this top-level `testing/` directory is for suites that span multiple
packages or exercise the full stack.
