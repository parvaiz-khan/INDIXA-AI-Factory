# Memory Retention Policy

| Tier                     | Store    | Retention                                   |
|---------------------------|----------|----------------------------------------------|
| Task working memory        | Redis    | 24h or until task reaches terminal status    |
| Last-summary cache          | Redis    | Indefinite, overwritten on each completion   |
| Long-term semantic memory   | Qdrant   | Indefinite, pruned by ai-learning-engine when superseded |
| Shared knowledge base       | Qdrant   | Indefinite, curated by ai-architect          |
| Audit trail                | Postgres (`audit_log`) | Indefinite (compliance requirement) |

`ai-learning-engine` runs a periodic pruning pass (see
`ai-factory/workflows/learning_loop.yaml`) that deduplicates and consolidates stale Qdrant
entries so semantic memory doesn't grow unbounded.
