# AI Factory — Knowledge Base

Curated, versioned reference material available to every agent (distinct from the
per-agent semantic memory in `ai-factory/memory`). Everything here is plain text/markdown
so it's diffable in version control and reviewable like code.

## Structure
- `platform-glossary.md` — canonical terminology used across the INDIXA platform
- `architecture-decisions/` — one file per ADR, numbered sequentially
- `external-apis/` — notes on quirks/limits of third-party APIs the platform integrates with
- `incident-postmortems/` — postmortems for any production incident, written by ai-devops-engineer + ai-security-engineer

Any agent may read from this directory. Only `ai-architect` (architecture-decisions),
`ai-devops-engineer`/`ai-security-engineer` (incident-postmortems), and
`ai-learning-engine` (cross-cutting curation) may write to it directly — all other
proposed additions go through those owners for review.
