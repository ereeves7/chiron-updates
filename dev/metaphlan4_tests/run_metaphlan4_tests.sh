#!/bin/bash

PIPELINE="$HOME/git/chiron-updates/bin/metaphlan4_pipeline"
CONFIG_FILE="$HOME/git/chiron-updates/bin/metaphlan4_config_template.yml"
OUT_DIR="$HOME/git/chiron-updates/dev/metaphlan4_tests/tmp"
INPUT_FILE_LIST="$HOME/git/chiron-updates/examples/hmp-2026/subsampled_20k.list"

"$PIPELINE" --input_file_list "$INPUT_FILE_LIST" \
  --config_file "$CONFIG_FILE" --out_dir "$OUT_DIR"