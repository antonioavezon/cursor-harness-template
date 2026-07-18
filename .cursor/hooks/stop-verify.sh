#!/usr/bin/env bash
# Al terminar el agente: fuerza ./init.sh; si falla, pide una iteración de arreglo.
set -euo pipefail

INPUT=$(cat)
STATUS=$(echo "$INPUT" | jq -r '.status // "completed"')
LOOP_COUNT=$(echo "$INPUT" | jq -r '.loop_count // 0')

if [ "$STATUS" != "completed" ]; then
  echo '{}'
  exit 0
fi

LOG=$(mktemp)
set +e
./init.sh >"$LOG" 2>&1
RC=$?
set -e

if [ "$RC" -eq 0 ]; then
  rm -f "$LOG"
  echo '{}'
  exit 0
fi

TAIL=$(tail -30 "$LOG")
rm -f "$LOG"

if [ "$LOOP_COUNT" -ge 1 ]; then
  echo '{}'
  exit 0
fi

python3 -c 'import json,sys; print(json.dumps({"followup_message": "./init.sh FALLÓ al cerrar. Corrige y vuelve a ejecutar ./init.sh antes de terminar.\n\n" + sys.stdin.read()}))' <<<"$TAIL"
