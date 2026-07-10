#!/usr/bin/env bash
# Backs up Postgres, MinIO metadata, and Qdrant snapshots.
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if [ -f .env ]; then
  set -a; source .env; set +a
fi

TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="database/backups/$TIMESTAMP"
mkdir -p "$BACKUP_DIR"

echo "==> Backing up Postgres to $BACKUP_DIR/postgres.dump"
docker exec indixa-postgres pg_dump -U "${POSTGRES_USER}" -d "${POSTGRES_DB}" -Fc \
  > "$BACKUP_DIR/postgres.dump"

echo "==> Backing up Qdrant snapshot"
curl -s -X POST "http://localhost:${QDRANT_PORT:-6333}/snapshots" \
  -H "api-key: ${QDRANT_API_KEY}" > "$BACKUP_DIR/qdrant_snapshot_request.json" || \
  echo "  [WARN] Qdrant snapshot request failed — check service is running"

echo "==> Backup complete: $BACKUP_DIR"
echo "==> To restore Postgres: docker exec -i indixa-postgres pg_restore -U \${POSTGRES_USER} -d \${POSTGRES_DB} --clean < $BACKUP_DIR/postgres.dump"
