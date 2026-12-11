#!/usr/bin/env sh
# Fast inner loop: run backend tests from the working tree against the Compose database.
set -e
cd "$(dirname "$0")/.."
PW=$(grep ^POSTGRES_PASSWORD= .env | cut -d= -f2)
MSYS_NO_PATHCONV=1 docker run --rm --network devfest_2026_default \
  -e TEST_DATABASE_URL="postgresql+psycopg://relief:${PW}@db:5432/relief_test" \
  -e PROTOCOL_DIR=/app/protocol/fixtures \
  -v "$(pwd -W 2>/dev/null || pwd)/backend:/app/backend" -v "$(pwd -W 2>/dev/null || pwd)/protocol:/app/protocol" \
  relief-backend:dev python -m pytest -p no:cacheprovider "$@"
