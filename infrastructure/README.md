# infrastructure/

Infrastructure-as-code for environments beyond local Docker Compose (staging,
production). Owned by ai-devops-engineer.

- `terraform/` — cloud infrastructure definitions (VPC, managed Postgres/Redis if used,
  container orchestration, DNS, secrets manager)

Local development always uses `docker/docker-compose.yml` — Terraform is for
provisioning real cloud environments, not for local dev.
