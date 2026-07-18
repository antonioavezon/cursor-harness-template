# Compatibilidad con Cursor

Este repositorio es una plantilla de **Harness Engineering** orientada a
**Cursor**. El agente principal actúa como líder; la implementación y la
revisión se delegan cuando el producto permite subagentes.

## Estructura de integración

```
.cursor/
├── rules/                 # Reglas versionables (.mdc)
│   ├── 00-harness-core.mdc
│   ├── 10-leader-role.mdc
│   ├── 20-anti-telephone.mdc
│   ├── 30-feature-workflow.mdc
│   ├── 40-python-conventions.mdc   # globs: src/**, tests/**
│   └── 50-verification.mdc
├── commands/              # Slash commands (/nombre)
│   ├── harness-init.md
│   ├── next-feature.md
│   ├── implement-feature.md
│   ├── review-and-close.md
│   └── run-init-before-finish.md
├── hooks.json             # Verificaciones automáticas
└── hooks/
    ├── session-start.sh   # Contexto de arranque
    ├── post-edit-tests.sh # Tests tras Write en src/|tests/
    └── stop-verify.sh     # ./init.sh al completar el agente
```

Pilares que **no** viven en `.cursor/` (compartidos por el arnés):

- `AGENTS.md` — mapa principal
- `feature_list.json` — alcance (una feature a la vez)
- `progress/` — trazabilidad persistente
- `docs/`, `CHECKPOINTS.md`, `init.sh`, `tests/`

## Flujo de trabajo

1. `/harness-init` o arranque manual: leer `AGENTS.md` + `./init.sh`.
2. `/next-feature`: reclamar la `pending` de menor `id`.
3. `/implement-feature`: líder orquesta → subagente `implementer` (o fase
   equivalente) escribe código/tests e informe en `progress/impl_<name>.md`.
4. `/review-and-close`: subagente `reviewer` (o fase de solo lectura) escribe
   `progress/review_<name>.md`. Solo con `APPROVED` se marca `done` y se cierra.
5. `/run-init-before-finish` o el hook `stop`: `./init.sh` verde obligatorio.

### Mapeo de roles (modelo Cursor)

| Rol | Mecanismo nativo |
|-----|------------------|
| Líder | Agente principal + reglas `alwaysApply` en `.cursor/rules/` |
| Implementador | Subagente Task `implementer` (o fase de implementación) |
| Revisor | Subagente Task `reviewer` (o fase de revisión sin editar) |

## Limitaciones

- Las reglas `.mdc` dependen de que Cursor las cargue (proyecto abierto en la
  raíz del repo). Si no aparecen, revisa **Cursor Settings → Rules**.
- Los slash commands viven en `.cursor/commands/*.md`; el nombre del archivo
  es el comando. Requiere Agent mode.
- Los hooks necesitan scripts ejecutables y herramientas en `$PATH`
  (`bash`, `python3`, `jq`). Fallos de hook: canal **Hooks** en Cursor.
- `postToolUse` está acotado al matcher `Write` y rutas `src/` / `tests/`.
  Edits por otros mecanismos pueden no disparar tests automáticos; el líder
  sigue obligado a correr `./init.sh`.
- El hook `stop` solo lanza **un** follow-up automático (`loop_limit: 1`) si
  `./init.sh` falla; no sustituye la disciplina del agente.
- `sessionStart` es fire-and-forget: aporta contexto, no bloquea la sesión.
- Si el producto no expone subagentes en ese momento, el líder debe separar
  fases (implementar → revisar) y **no** autoaprobar.

## Cómo actualizar la plantilla cuando Cursor cambie

1. Consulta la documentación actual de Rules, Commands y Hooks del producto.
2. Ajusta solo `.cursor/` (y este documento); no cambies el contrato del arnés
   (`AGENTS.md`, `feature_list.json`, `init.sh`, `progress/`) salvo necesidad.
3. Si renombran eventos de hooks (`postToolUse`, `stop`, etc.), actualiza
   `.cursor/hooks.json` y los scripts en `.cursor/hooks/`.
4. Si cambia el formato de rules (frontmatter, extensión), migra los `.mdc`
   manteniendo el mismo contenido normativo.
5. Tras cualquier cambio de plantilla: `./init.sh` verde + smoke de un
   comando `/harness-init` en Agent.
6. Versiona `.cursor/` en git para que el equipo comparta el mismo arnés.
