# Incident Response Policy

## Severity levels
- **SEV1** — production down, data loss risk, or active security breach
- **SEV2** — significant degradation, no data loss, workaround exists
- **SEV3** — minor issue, no user-facing impact

## Response flow
1. `ai-devops-engineer` or `ai-security-engineer` detects or is notified of an incident
   (via Uptime Kuma alert, Grafana alert, or manual report).
2. Incident is triaged and assigned a severity level.
3. For SEV1/SEV2: `ai-coo` is notified immediately; `ai-owner-assistant` notifies the
   human Owner for SEV1 incidents.
4. Mitigation is applied (rollback via `scripts/backup.sh` restore path or
   `docker compose` rollback per `ai-factory/workflows/release_pipeline.yaml`).
5. Once resolved, a postmortem is written using
   `ai-factory/templates/incident_postmortem_template.md` and stored in
   `ai-factory/knowledge/incident-postmortems/`.
6. Action items from the postmortem are tracked to completion; `ai-learning-engine`
   ingests the postmortem as a learning event.

## Escalation contacts
Configured per deployment environment; see `OWNER_NOTIFICATION_EMAIL` /
`OWNER_NOTIFICATION_WEBHOOK` in `.env`.
