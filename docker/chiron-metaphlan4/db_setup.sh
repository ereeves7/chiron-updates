#!/usr/bin/env bash
set -euo pipefail

IMAGE="metaphlan4:latest"
DB_INDEX="mpa_vJun23_CHOCOPhlAnSGB_202403"
DEFAULT_DB_DIR="$HOME/.cache/dbs/metaphlan/$DB_INDEX"
DB_DIR="${1:-$DEFAULT_DB_DIR}"

if [[ $# -gt 1 ]]; then
  echo "Usage: $0 [database-directory]" >&2
  exit 2
fi

mkdir -p "$DB_DIR"
DB_DIR="$(cd "$DB_DIR" && pwd -P)"
READY_FILE="$DB_DIR/.database-ready-$DB_INDEX"

docker image inspect "$IMAGE" >/dev/null

if [[ -f "$READY_FILE" ]]; then
  echo "MetaPhlAn database is already initialized in: $DB_DIR"
else
  echo "Installing MetaPhlAn database in: $DB_DIR"
  echo "This may take a while..."

  docker run --rm \
    --mount "type=bind,src=$DB_DIR,dst=/db" \
    --entrypoint /bin/sh "$IMAGE" \
    -c "metaphlan --install --bowtie2db /db --index '$DB_INDEX' &&
        touch '/db/.database-ready-$DB_INDEX'"

  echo "Database installation completed."
fi
