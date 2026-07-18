# harness-init — Inicializar y revisar el proyecto

Ejecuta el arranque del arnés sin implementar features.

1. Lee `AGENTS.md`.
2. Lee `progress/current.md` y resume el estado de la sesión.
3. Lee `feature_list.json` y lista features por estado (`pending` / `in_progress` / `done` / `blocked`).
4. Ejecuta `./init.sh` y reporta si quedó verde o qué falló.
5. Indica la siguiente feature pendiente (menor `id` con `pending`), si existe.
6. No modifiques `src/`, `tests/` ni marques features como `done`.

Respuesta breve: estado del entorno + siguiente feature sugerida.
