# ADR 0001: Monorepo with pnpm workspaces + turborepo

**Status:** Accepted
**Owner:** ai-architect

## Context
INDIXA AI Factory spans multiple apps (web, mobile), a backend, an AI agent factory, and
shared infrastructure config. These need to evolve together with consistent tooling.

## Decision
Use a single monorepo with `pnpm-workspace.yaml` defining workspace packages and
`turbo.json` orchestrating build/test/lint pipelines across them.

## Consequences
- Single version of shared tooling (lint/format/test config) across the whole platform.
- Cross-package refactors (e.g. API contract changes) land in one PR.
- Requires disciplined workspace boundaries so packages don't develop hidden circular deps.
