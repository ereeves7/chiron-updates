#!/usr/bin/env bash
set -euo pipefail

IMAGE="humann3:latest"
METAPHLAN_DB_INDEX="mpa_vJun23_CHOCOPhlAnSGB_202403"
DEFAULT_DB_DIR="$HOME/.cache/dbs"

DB_DIR="${1:-$DEFAULT_DB_DIR}"
METAPHLAN_DB_DIR="$DB_DIR/metaphlan/$METAPHLAN_DB_INDEX"
HUMANN_DB_DIR="$DB_DIR/humann"

if [[ $# -gt 1 ]]; then
  echo "Usage: $0 [database-directory]" >&2
  exit 2
fi

mkdir -p "$DB_DIR"
DB_DIR="$(cd "$DB_DIR" && pwd -P)"

METAPHLAN_DB_DIR="$DB_DIR/metaphlan/$METAPHLAN_DB_INDEX"
HUMANN_DB_DIR="$DB_DIR/humann"

mkdir -p "$METAPHLAN_DB_DIR" "$HUMANN_DB_DIR"

METAPHLAN_READY_FILE="$METAPHLAN_DB_DIR/.database-ready-$METAPHLAN_DB_INDEX"

METAPHLAN_READY_FILE="$METAPHLAN_DB_DIR/.database-ready-$METAPHLAN_DB_INDEX"
CHOCOPHLAN_READY_FILE="$HUMANN_DB_DIR/.database-ready-chocophlan"
UNIREF_READY_FILE="$HUMANN_DB_DIR/.database-ready-uniref"
UTILITYMAPPING_READY_FILE="$HUMANN_DB_DIR/.database-ready-utilitymapping"

docker image inspect "$IMAGE" >/dev/null

if [[ -f "$METAPHLAN_READY_FILE" ]]; then
  echo "MetaPhlAn database is already initialized in: $METAPHLAN_DB_DIR"
else
  echo "Installing MetaPhlAn database in: $METAPHLAN_DB_DIR"
  read -n 1 -r -p "This may take a while... Do you want to proceed? [y/N] " response
  echo
  if [[ ! "$response" =~ ^[Yy]$ ]]; then
    echo "Aborted."
    exit 1
  fi

  docker run --rm \
    --mount "type=bind,src=$METAPHLAN_DB_DIR,dst=/db" \
    --entrypoint /bin/sh "$IMAGE" \
    -c "metaphlan --install --bowtie2db /db --index '$METAPHLAN_DB_INDEX' &&
        touch '/db/metaphlan/.database-ready-$METAPHLAN_DB_INDEX'"

  echo "Metaphlan database installation completed."
fi

if [[ -f "$CHOCOPHLAN_READY_FILE" ]]; then
  echo "ChocoPhlAn database is already initialized in: $HUMANN_DB_DIR"
else
  echo "Installing ChocoPhlAn database in: $HUMANN_DB_DIR"
  read -n 1 -r -p "This may take a while... Do you want to proceed? [y/N] " response
  echo
  if [[ ! "$response" =~ ^[Yy]$ ]]; then
    echo "Aborted."
    exit 1
  fi

  docker run --rm \
    --mount "type=bind,src=$HUMANN_DB_DIR,dst=/db" \
    --entrypoint /bin/sh "$IMAGE" \
    -c "humann_databases --download chocophlan full /db --update-config yes &&
        touch '/db/.database-ready-chocophlan'"

  echo "ChocoPhlAn database installation completed."
fi

if [[ -f "$UNIREF_READY_FILE" ]]; then
  echo "UniRef database is already initialized in: $HUMANN_DB_DIR"
else
  echo "Installing UniRef database in: $HUMANN_DB_DIR"
  read -n 1 -r -p "This may take a while... Do you want to proceed? [y/N] " response
  echo
  if [[ ! "$response" =~ ^[Yy]$ ]]; then
    echo "Aborted."
    exit 1
  fi

  docker run --rm \
    --mount "type=bind,src=$HUMANN_DB_DIR,dst=/db" \
    --entrypoint /bin/sh "$IMAGE" \
    -c "humann_databases --download uniref uniref90_diamond /db --update-config yes &&
        touch '/db/.database-ready-uniref'"

  echo "UniRef database installation completed."
fi

if [[ -f "$UTILITYMAPPING_READY_FILE" ]]; then
  echo "Utility mapping database is already initialized in: $HUMANN_DB_DIR"
else
  echo "Installing utility mapping database in: $HUMANN_DB_DIR"
  read -n 1 -r -p "This will be quick. Do you want to proceed? [y/N] " response
  echo
  if [[ ! "$response" =~ ^[Yy]$ ]]; then
    echo "Aborted."
    exit 1
  fi

  docker run --rm \
    --mount "type=bind,src=$HUMANN_DB_DIR,dst=/db" \
    --entrypoint /bin/sh "$IMAGE" \
    -c "humann_databases --download utility_mapping full /db --update-config yes &&
        touch '/db/.database-ready-utilitymapping'"

  echo "Utility mapping database installation completed."
fi
