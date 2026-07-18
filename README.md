# ejemplo-harness — Notes CLI

Proyecto de ejemplo que demuestra los principios de **Harness Engineering**
aplicados a un CLI minimalista de notas en Python, operado desde **Cursor**.

> El código de la aplicación es deliberadamente simple. Lo importante de
> este repo no es **qué** hace, sino **cómo** está estructurado para que un
> agente de IA pueda trabajar sobre él de forma autónoma y verificable.

## Cómo está organizado el arnés

| Pilar | Manifestación en este repo |
|-------|----------------------------|
| **1. El repositorio ES el sistema** | `AGENTS.md`, `init.sh`, `feature_list.json`, `progress/`, `docs/` |
| **2. Orquestación multi-agente**    | Agente líder (reglas `.cursor/rules/`) + subagentes `implementer` / `reviewer` |
| **3. Supervisión y mejora**         | `CHECKPOINTS.md`, hooks en `.cursor/hooks.json`, `tests/` |

## Para empezar

```bash
./init.sh
```

Si todo está verde, abre el proyecto en Cursor y lee `AGENTS.md`.

## Para usar la app (humanos)

```bash
python3 -m src.cli add "comprar pan" --body "y leche"
python3 -m src.cli list
```

## Usar el arnés con Cursor

1. `./init.sh` — debe terminar verde.
2. Abre la raíz del repo en Cursor (Agent mode).
3. En `feature_list.json` deja al menos una feature `pending` (o usa la que ya lo esté).
4. En el Agent input escribe `/` y elige un comando:

| Comando | Qué hace |
|---------|----------|
| `/harness-init` | Inicializa y revisa el entorno |
| `/next-feature` | Selecciona la siguiente feature `pending` |
| `/implement-feature` | Implementa **una** feature (vía `implementer` si hay subagentes) |
| `/review-and-close` | Revisa y cierra la sesión si hay `APPROVED` |
| `/run-init-before-finish` | Fuerza `./init.sh` antes de terminar |

También puedes pedir: **«implementa la siguiente feature pendiente»** — el
agente principal debe actuar como **líder** (orquesta, no se autoaprueba).

### Qué verás

- El líder anuncia el plan, delega implementación y luego revisión.
- Por chat **no debe circular** el trabajo completo: solo referencias del tipo
  `done -> progress/impl_<feature>.md` (anti-teléfono-descompuesto).

| Archivo                          | Quién lo escribe | Qué contiene                                        |
|----------------------------------|------------------|-----------------------------------------------------|
| `progress/current.md`            | líder            | Plan vivo de la sesión                              |
| `progress/impl_<feature>.md`     | implementer      | Archivos tocados + output de los tests              |
| `progress/review_<feature>.md`   | reviewer         | Checklist contra `docs/` y `CHECKPOINTS.md`         |
| `feature_list.json`              | implementer*     | `pending` → `in_progress` → `done`                  |
| `progress/history.md`            | líder            | Resumen append-only al cerrar la sesión             |

\* Tras aprobación del reviewer.

Abre `progress/` mientras el agente trabaja: los informes aparecen en disco
y quedan versionados.

Detalle y limitaciones: [`docs/cursor-compatibility.md`](docs/cursor-compatibility.md).

## Estructura

```
.
├── AGENTS.md              # Mapa para agentes (divulgación progresiva)
├── CHECKPOINTS.md         # Criterios de "estado final correcto"
├── feature_list.json      # Alcance: una feature a la vez
├── init.sh                # Verificación e inicialización
├── progress/
│   ├── current.md         # Sesión activa (estado vivo)
│   └── history.md         # Bitácora append-only
├── docs/
│   ├── architecture.md
│   ├── conventions.md
│   ├── verification.md
│   └── cursor-compatibility.md
├── .cursor/
│   ├── rules/             # Reglas del agente líder
│   ├── commands/          # Slash commands
│   ├── hooks.json
│   └── hooks/             # Scripts de verificación
├── src/
│   ├── storage.py
│   ├── notes.py
│   └── cli.py
└── tests/
    ├── test_storage.py
    ├── test_notes.py
    └── test_cli.py
```

## Aprendizajes que ilustra este proyecto

- **Divulgación progresiva** en `AGENTS.md`: el agente no recibe todas las
  reglas de golpe, recibe un mapa para buscarlas bajo demanda.
- **Una feature a la vez** validado por `init.sh` (rechaza más de un
  `in_progress` en `feature_list.json`).
- **Estado en disco**, no en chat: `progress/current.md` y `history.md`
  sobreviven a reinicios y context windows reventadas.
- **Verificación ejecutable**: `init.sh` corre los tests reales; los hooks
  de Cursor refuerzan post-edit y cierre.
- **Patrón Líder-Trabajador-Revisor**: el líder no se autoaprueba; el
  revisor no edita código de producto.
- **Anti teléfono-descompuesto**: resultados en archivos, chat solo con
  referencias ligeras.
