# docker/

Production-ready Docker Compose stack for the INDIXA AI Factory.

```bash
docker compose -f docker/docker-compose.yml --env-file .env up -d
docker compose -f docker/docker-compose.yml --env-file .env down
docker compose -f docker/docker-compose.yml logs -f
docker compose -f docker/docker-compose.yml config   # validate syntax
```

See `README.md` (repo root) for the full service list and default URLs, and
`docs/ARCHITECTURE.md` for network topology and design rationale.

All services define healthchecks and `restart: unless-stopped` policies. Persistent data
lives in named Docker volumes (not bind mounts) so it survives container recreation —
back it up with `scripts/backup.sh` before any destructive operation.
