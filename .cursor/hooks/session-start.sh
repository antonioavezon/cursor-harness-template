#!/usr/bin/env bash
# Inyecta contexto de arranque del arnés al iniciar una sesión Agent.
set -euo pipefail

# Consumir stdin (JSON de sessionStart) aunque no lo usemos.
cat >/dev/null

cat <<'EOF'
{
  "additional_context": "Arnés Cursor: lee AGENTS.md, ejecuta ./init.sh al comenzar trabajo real, una sola feature a la vez, actualiza progress/current.md, delega implementer/reviewer cuando sea posible, no autoapruebes, y corre ./init.sh antes de cerrar. Comandos: /harness-init, /next-feature, /implement-feature, /review-and-close, /run-init-before-finish."
}
EOF
