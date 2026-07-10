# Data Retention Policy

| Data category            | Store      | Retention                          | Notes |
|---------------------------|------------|--------------------------------------|-------|
| User account data          | Postgres   | Until account deletion + 30 day grace | Deletion is an Owner-Approval-Required category at scale |
| Financial records           | Postgres   | 7 years                              | Compliance requirement |
| Audit log                   | Postgres   | Indefinite                           | Never deleted |
| AI agent task runs           | Postgres   | 1 year, then archived to MinIO       | |
| AI agent working memory       | Redis      | 24 hours                             | Auto-expires via TTL |
| AI agent long-term memory      | Qdrant     | Indefinite, pruned by learning loop  | See `ai-factory/memory/retention_policy.md` |
| Database backups                | Local/MinIO | 30 daily, 12 monthly                 | Managed by `scripts/backup.sh` |
| Application logs                  | Local/Dozzle | 14 days                            | |

Any change to retention periods for financial or audit data requires
`ai-security-engineer` + `ai-finance-manager` sign-off and, if it affects compliance
posture, human Owner approval.
