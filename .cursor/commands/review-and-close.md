# review-and-close — Revisión y cierre de sesión

Actúa como líder que encarga revisión y cierra solo si hay aprobación.

## Revisión

1. Lanza el subagente `reviewer` (Task) si está disponible; si no, ejecuta tú una fase de revisión **sin editar** `src/` ni `tests/`.
2. El revisor debe:
   - Leer `docs/architecture.md`, `docs/conventions.md`, `CHECKPOINTS.md`.
   - Contrastar cambios descritos en `progress/current.md` / `progress/impl_*.md`.
   - Ejecutar `./init.sh`.
   - Escribir veredicto en `progress/review_<feature>.md` (`APPROVED` | `CHANGES_REQUESTED`).
3. Respuesta del revisor al líder: una línea `APPROVED -> ...` o `CHANGES_REQUESTED -> ...`.

## Cierre (solo si APPROVED)

1. Marca la feature `done` en `feature_list.json` (quien cerró la implementación tras aprobación).
2. Añade resumen append-only a `progress/history.md`.
3. Restaura `progress/current.md` a la plantilla vacía.
4. Ejecuta `./init.sh` otra vez; debe quedar verde.
5. Confirma repo limpio (sin temporales ni debug).

Si hay `CHANGES_REQUESTED`, no cierres: lista los cambios y para.
