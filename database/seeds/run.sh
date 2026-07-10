#!/usr/bin/env bash
# Applies all seed .sql files in this folder, in filename order.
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

for file in "$SCRIPT_DIR"/*.sql; do
  [ -e "$file" ] || continue
  echo "==> Seeding: $(basename "$file")"
  psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f "$file"
done

echo "==> Seeding complete"
