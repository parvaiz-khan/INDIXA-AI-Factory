# backend/

Backend services and APIs for the INDIXA platform.

Planned services (Phase 2, see `docs/ROADMAP.md`):
- `backend/api` — primary REST/GraphQL API (owned by ai-backend-engineer)
- `backend/workers` — background job processors (queues via Redis)
- `backend/ai-gateway` — thin service that mediates Anthropic API calls for AI Factory
  agents, enforcing `ai-factory/rules/PROJECT_RULES.md` at the request layer

Each service is an independent pnpm workspace member. Environment configuration comes
from the repository-root `.env` (see `.env.example`).
