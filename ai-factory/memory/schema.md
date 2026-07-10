# Memory Schema

## Redis working-memory keys

| Key pattern                                  | Type   | TTL  | Description                              |
|-----------------------------------------------|--------|------|-------------------------------------------|
| `memory:{agent_key}:{task_run_id}`            | string (JSON) | 24h  | Scratchpad/context for an in-flight task |
| `memory:{agent_key}:last_summary`             | string (JSON) | none | Most recent completed-task summary        |
| `lock:{agent_key}:{resource}`                 | string | 30s  | Advisory lock to avoid concurrent conflicting writes |

## Qdrant collections

One collection per agent: `memory_{agent_key}`.

Point payload:
```json
{
  "task_run_id": "uuid",
  "summary": "short natural-language summary of what happened",
  "tags": ["backend", "api-contract", "billing"],
  "created_at": "2026-01-01T00:00:00Z"
}
```

## Shared knowledge collection

`knowledge_shared` — cross-agent facts about the platform (architecture decisions, naming
conventions, external API quirks) that any agent may query. Populated primarily by
`ai-architect` and `ai-learning-engine`.
