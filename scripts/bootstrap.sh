#!/usr/bin/env bash
# INDIXA AI Factory — Bootstrap (Linux/macOS)
# Idempotent: safe to re-run. Sets up env, installs deps, brings up infra, migrates + seeds DB.
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "=== INDIXA AI Factory Bootstrap ==="

# 1. Environment file
if [ ! -f .env ]; then
  echo "==> Creating .env from .env.example (EDIT THIS BEFORE PRODUCTION USE)"
  cp .env.example .env
else
  echo "==> .env already exists, leaving as-is"
fi

# 2. Tooling checks
command -v docker >/dev/null 2>&1 || { echo "ERROR: docker is required but not installed."; exit 1; }
command -v node >/dev/null 2>&1 || { echo "ERROR: node is required but not installed."; exit 1; }

if ! command -v pnpm >/dev/null 2>&1; then
  echo "==> pnpm not found, installing via corepack"
  corepack enable
  corepack prepare pnpm@9.1.0 --activate
fi

# 3. Install JS dependencies
echo "==> Installing dependencies (pnpm install)"
pnpm install

# 4. Bring up infrastructure
echo "==> Starting Docker infrastructure"
docker compose -f docker/docker-compose.yml --env-file .env up -d

# 5. Wait for Postgres to be healthy
echo "==> Waiting for Postgres to become healthy"
for i in $(seq 1 30); do
  status=$(docker inspect --format='{{.State.Health.Status}}' indixa-postgres 2>/dev/null || echo "starting")
  if [ "$status" = "healthy" ]; then
    echo "==> Postgres is healthy"
    break
  fi
  sleep 2
done

# 6. Run migrations + seeds
echo "==> Running database migrations"
bash database/migrations/run.sh

echo "==> Seeding database"
bash database/seeds/run.sh

# 7. Validate
echo "==> Running validation"
bash scripts/verify.sh

echo ""
echo "=== Bootstrap complete ==="
echo "n8n:          http://localhost:${N8N_PORT:-5678}"
echo "pgAdmin:      http://localhost:${PGADMIN_PORT:-5050}"
echo "Open WebUI:   http://localhost:${OPEN_WEBUI_PORT:-3010}"
echo "Dozzle logs:  http://localhost:${DOZZLE_PORT:-8888}"
echo "Uptime Kuma:  http://localhost:${UPTIME_KUMA_PORT:-3011}"
echo "Grafana:      http://localhost:${GRAFANA_PORT:-3030}"
echo "MinIO:        http://localhost:${MINIO_CONSOLE_PORT:-9001}"
