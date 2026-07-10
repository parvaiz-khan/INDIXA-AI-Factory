# AI Factory — Memory

Runtime memory for AI agents. Two tiers:

## 1. Short-term / working memory
Stored in Redis (`REDIS_URL`), keyed per agent and per task run:
```
memory:{agent_key}:{task_run_id} -> JSON blob (context, scratchpad, partial results)
```
TTL defaults to 24h and is cleared once a task run reaches a terminal status.

## 2. Long-term / semantic memory
Stored in Qdrant (`QDRANT_HOST:QDRANT_PORT`), one collection per agent:
```
collection: memory_{agent_key}
vector size: 1536 (adjust to embedding model in use)
payload: { task_run_id, summary, tags[], created_at }
```
Agents query their own collection for relevant prior context before starting a new task,
and write a summarized entry back after completion.

## Files in this directory
- `schema.md` — describes the Redis key format and Qdrant payload schema in detail
- `retention_policy.md` — how long each memory tier is retained and when it's pruned

Agents must never write raw secrets or credentials into memory. See
`ai-factory/rules/PROJECT_RULES.md` (Security First).
