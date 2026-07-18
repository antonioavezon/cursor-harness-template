#!/usr/bin/env bash
# Tras Write: si toca src/ o tests/, corre tests y aporta resumen al agente.
set -euo pipefail

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '
  .tool_input.file_path // .tool_input.path // .file_path // empty
')

case "$FILE_PATH" in
  */src/*|*/tests/*|src/*|tests/*) ;;
  *)
    echo '{}'
    exit 0
    ;;
esac

OUT=$(python3 -m unittest discover -s tests -q 2>&1 | tail -8 || true)
python3 -c 'import json,sys; print(json.dumps({"additional_context": "Tests tras editar código:\n" + sys.stdin.read()}))' <<<"$OUT"
