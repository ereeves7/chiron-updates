#!/usr/bin/env bash
set -euo pipefail

IMAGE="chiron-bracken:latest"
KRAKEN_DB_URL="https://genome-idx.s3.amazonaws.com/kraken/k2_standard_08_GB_20261022.tar.gz"
KRAKEN_DB_NAME="k2_standard_08_GB_20261022"
DEFAULT_DB_DIR="$HOME/.cache/dbs"


DB_DIR="${1:-$DEFAULT_DB_DIR}"
KRAKEN_DB_DIR="$DB_DIR/kraken/$KRAKEN_DB_NAME"

if [[ $# -gt 1 ]]; then
  echo "Usage: $0 [database-directory]" >&2
  exit 2
fi

mkdir -p "$DB_DIR"
DB_DIR="$(cd "$DB_DIR" && pwd -P)"
mkdir -p "$KRAKEN_DB_DIR"

KRAKEN_READY_FILE_NAME=".database-ready-$KRAKEN_DB_NAME"
KRAKEN_READY_FILE="$KRAKEN_DB_DIR/$KRAKEN_READY_FILE_NAME"

docker image inspect "$IMAGE" >/dev/null

if [[ -f "$KRAKEN_READY_FILE" ]]; then
  echo "Kraken database is already initialized in: $KRAKEN_DB_DIR"
else
  echo "Installing $KRAKEN_DB_NAME database in: $KRAKEN_DB_DIR"
  read -n 1 -r -p "This may take a while... Do you want to proceed? [y/N] " response
  echo
  if [[ ! "$response" =~ ^[Yy]$ ]]; then
    echo "Aborted."
    exit 1
  fi

  docker run --rm \
    --mount "type=bind,src=$KRAKEN_DB_DIR,dst=/db" \
    --entrypoint /bin/sh "$IMAGE" \
    -c "cd /db && \
      wget -O temp.tar.gz $KRAKEN_DB_URL && \
      tar -xzf temp.tar.gz && \
      rm temp.tar.gz && \
      touch /db/$KRAKEN_READY_FILE_NAME"

  echo "Kraken database installation completed."
fi
