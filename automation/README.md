# automation/

Shared automation configuration that isn't specific to GitHub Actions
(see `.github/workflows/` for those). This includes n8n workflow exports,
shared CI script fragments, and lint/format/test orchestration helpers used across
packages.

- `n8n-workflows/` — exported n8n workflow JSON definitions, version controlled so they
  can be re-imported into a fresh n8n instance
- `ci-scripts/` — shared shell fragments sourced by `.github/workflows/*.yml`
