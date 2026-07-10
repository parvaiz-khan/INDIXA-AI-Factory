#!/usr/bin/env bash
# Stops the full INDIXA AI Factory stack.
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "==> Stopping Docker infrastructure"
docker compose -f docker/docker-compose.yml --env-file .env down

echo "==> Stack stopped. Data volumes are preserved (see docker/docker-compose.yml volumes)."
echo "==> To also remove volumes: docker compose -f docker/docker-compose.yml down -v"
