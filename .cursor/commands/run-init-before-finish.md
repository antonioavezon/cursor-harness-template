# run-init-before-finish — Verificar antes de finalizar

Antes de dar por terminada la sesión:

1. Ejecuta `./init.sh` completo.
2. Si falla: muestra el fallo, no declares trabajo terminado, propone el siguiente arreglo.
3. Si pasa: confirma tests verdes y coherencia de `feature_list.json` (como máximo un `in_progress`).
4. Recuerda el lifecycle de `AGENTS.md` §5 si hay una feature recién cerrada.

No hagas commit ni push salvo que el usuario lo pida explícitamente.
