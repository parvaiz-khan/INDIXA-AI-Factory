#!/usr/bin/env bash
# Starts the full INDIXA AI Factory stack.
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if [ ! -f .env ]; then
  echo "ERROR: .env not found. Run scripts/bootstrap.sh first."
  exit 1
fi

echo "==> Starting Docker infrastructure"
docker compose -f docker/docker-compose.yml --env-file .env up -d

echo "==> Starting application dev servers"
pnpm run dev &

echo "==> Stack started. Use scripts/stop.sh to stop everything."
