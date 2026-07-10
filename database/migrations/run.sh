#!/usr/bin/env bash
# Applies all .sql migrations in this folder, in filename order,
# tracked in a schema_migrations table so re-runs are idempotent.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ENV_FILE="$SCRIPT_DIR/../../.env"

if [ -f "$ENV_FILE" ]; then
  set -a
  # shellcheck disable=SC1090
  source "$ENV_FILE"
  set +a
fi

: "${DATABASE_URL:?DATABASE_URL must be set (check your .env file)}"

echo "==> Ensuring schema_migrations table exists"
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -c "
  CREATE TABLE IF NOT EXISTS schema_migrations (
    version VARCHAR(255) PRIMARY KEY,
    applied_at TIMESTAMPTZ NOT NULL DEFAULT now()
  );
"

for file in "$SCRIPT_DIR"/*.sql; do
  [ -e "$file" ] || continue
  version=$(basename "$file")
  already_applied=$(psql "$DATABASE_URL" -tAc "SELECT 1 FROM schema_migrations WHERE version = '$version'")
  if [ "$already_applied" = "1" ]; then
    echo "==> Skipping already-applied migration: $version"
    continue
  fi
  echo "==> Applying migration: $version"
  psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f "$file"
  psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -c "INSERT INTO schema_migrations (version) VALUES ('$version');"
done

echo "==> All migrations applied successfully"
