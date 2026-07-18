# implement-feature — Implementar una sola feature

Actúa como líder. Implementa **exactamente una** feature (la `in_progress`, o la `pending` de menor `id` si no hay ninguna en curso).

## Protocolo

1. Lee `AGENTS.md`, `docs/architecture.md`, `docs/conventions.md`.
2. Confirma que solo hay una feature objetivo; actualiza `progress/current.md`.
3. Delega implementación con el subagente `implementer` (herramienta Task) cuando esté disponible.
   Instrúyele a escribir el informe en `progress/impl_<name>.md` y devolverte solo:
   `done -> progress/impl_<name>.md` o `blocked -> ver progress/current.md`.
4. Si no hay subagentes, implementa tú en una fase explícita de implementación, con el mismo informe en disco.
5. Scope = criterios `acceptance` de esa feature. No toques otras features.
6. Verifica con `./init.sh`. Si falla, corrige e itera.
7. **No** marques `done` ni te autoaprobes: al terminar pide revisión (`/review-and-close` o fase reviewer).
