# apps/

Frontend and mobile applications consuming the `backend/` APIs.

Planned packages (Phase 2, see `docs/ROADMAP.md`):
- `apps/web` — primary web application (owned by ai-frontend-engineer)
- `apps/mobile` — Flutter cross-platform app (owned by ai-flutter-engineer)
- `apps/owner-dashboard-ui` — frontend for `owner-dashboard/` schemas/API

Each package is an independent pnpm workspace member (see `pnpm-workspace.yaml`) with its
own `package.json`, participating in the shared `turbo.json` pipeline.
