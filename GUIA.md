# Guía de trabajo — Claude + Segundo Cerebro

Lo rápido está en `lanzadores/EMPEZAR-AQUI.md` y el día a día en `lanzadores/MI-FLUJO.md` (ambos se copian a la carpeta
de proyectos). Qué hace Claude según lo que pidas: tabla "Qué pide César" de `claude/CLAUDE-raiz.md`. Aquí está el detalle.

```
Proyectos César
├── CLAUDE.md                 ← reglas para todos los proyectos (las instala instalar.ps1)
├── EMPEZAR-AQUI.md + 3 .cmd  ← doble clic: nuevo, adaptar, sincronizar
├── segundo-cerebro/          ← vista central (Obsidian): fichas, tablero, ideas, diario
├── mi-config-claude/         ← este repositorio
└── <proyecto>/               ← cada proyecto, con su propio segundo cerebro en docs/
```

## Cómo está organizado cada proyecto

**Nivel 1 — siempre** (lo crea el doble clic):

```
<proyecto>/
├── CLAUDE.md          ← qué es, qué leer y cuándo, comandos, mapa del código, trampas (< 150 líneas)
├── CLAUDE.local.md    ← tus ajustes de esta PC (no se sube a git)
├── README.md          ← para personas
├── .claude/settings.json  ← impide que Claude lea .env y llaves
└── docs/              ← segundo cerebro del proyecto (bóveda de Obsidian)
    ├── 00-Inicio.md   ← estado, % completado, siguientes pasos (lo lee el tablero central)
    ├── Preguntas.md   ← 27 preguntas en 4 fases: lo que falta por definir
    ├── PLAN.md        ← plan de la tarea grande en curso, con casillas
    ├── Bitacora.md    ← qué pasó cada día
    ├── Mapa.canvas    ← mapa visual
    ├── producto/   vision.md · prd.md
    ├── diseno/     flujos-ux.md
    ├── tecnico/    arquitectura.md
    ├── gestion/    roadmap.md
    └── decisiones/ 0000-plantilla.md · 0001-inicio…
```

**Niveles 2 y 3 — cuando hacen falta** (los crea Claude con la skill `completar-proyecto`):

| Momento | Archivo |
|---|---|
| Hay varios tipos de usuario | `docs/producto/usuarios.md` |
| Vocabulario propio del negocio | `docs/producto/glosario.md` |
| Antes de lanzar | `docs/producto/metricas.md` |
| Empieza el diseño visual | `docs/diseno/design-system.md`, `docs/diseno/voz-y-tono.md` |
| Hay base de datos | `docs/tecnico/modelo-datos.md` |
| Hay API o integraciones | `docs/tecnico/api.md` |
| Login, pagos o datos personales | `docs/tecnico/seguridad.md` |
| Se publica | `docs/tecnico/deploy.md`, `CHANGELOG.md` |
| Muchos riesgos o tareas | `docs/gestion/riesgos.md`, `docs/gestion/backlog.md` |
| Hay tests / convenciones | `.claude/rules/testing.md`, `.claude/rules/convenciones.md` (solo se cargan al tocar esas carpetas) |
| Se repite crear componentes o endpoints | `.claude/skills/crear-componente`, `.claude/skills/crear-endpoint` |
| Frontend y backend separados | `CLAUDE.md` dentro de cada carpeta |

## Qué es cada pieza

| Pieza | Para qué | Dónde |
|---|---|---|
| **CLAUDE.md** | Reglas que Claude lee al empezar | Global, raíz de proyectos y cada proyecto |
| **docs/** | Lo que no está en el código: negocio, diseño, decisiones | Cada proyecto |
| **Skills** | Procedimientos (cómo hacer algo) | `mi-config-claude/skills` → `~/.claude/skills` |
| **Agentes** | Tareas en su propio contexto que vuelven con un resumen | `mi-config-claude/agentes` → `~/.claude/agents` |
| **Reglas por carpeta** | Convenciones que solo se cargan al tocar ciertos archivos | `.claude/rules/` de cada proyecto |
| **MCP / conectores** | Figma, GitHub, Gmail… | Cuenta de Claude |

## Mis skills y agentes

| Nombre | Tipo | Cuándo |
|---|---|---|
| `completar-proyecto` | skill | Hace las preguntas por fases y crea los documentos avanzados |
| `adaptar-proyecto` | skill | Proyecto existente: analiza el código, rellena y luego pregunta |
| `nueva-funcionalidad` | skill | Cualquier "agrega / quiero que la app…": spec, estados, datos, plan, construir, verificar, documentar |
| `preparar-lanzamiento` | skill | Antes de publicar: checklist, `/security-review`, deploy, métricas, informe con bloqueadores |
| `proyecciones-financieras` | skill | Modelo financiero en Excel: 3 escenarios, unit economics, runway, alertas |
| `investigar-mercado` | skill | Mercado, competencia, benchmark, tendencias e ideas, con fuentes |
| `revisar-estrategia` | skill | Asesoría: replantear, pivotar, escalar el negocio; cambios en cascada en todo `docs/` |
| `elegir-stack` | skill | Stack recomendado o evaluado con opciones puntuadas, costos al crecer y ADR |
| `revisar-skills` | skill | Integrar skills/plugins nuevos: seguridad, duplicados, preferidas, qué desactivar |
| `interrogar-idea` | skill | Cuestionar una idea como abogado del diablo |
| `registrar-dia` | skill | `/registrar-dia` al cerrar |
| `revisar-boveda` | skill | `/revisar-boveda` cada semana |
| `adelantar-pendientes` | skill | Deja borradores listos en la bandeja |
| `documentador` | agente | Actualiza `docs/` y `CLAUDE.md` después de cambios |
| `qa-tester` | agente | Prueba de verdad: tests, build, navegador, criterios del PRD |
| `ui-reviewer` | agente | Revisa la interfaz contra el design system y la accesibilidad |

---

## A. Proyecto nuevo
1. Doble clic en `Nuevo proyecto.cmd` → nombre.
2. Claude → Code → nueva sesión en esa carpeta → Ctrl+V (*completa el proyecto*).
3. Fase 1 (esencial) → abogado del diablo → fase 2 (diseño) → fase 3 (técnico): Claude propone el stack y el plan del MVP en `docs/PLAN.md`.
4. Apruebas el plan → se construye por fases. Cada fase se verifica (`qa-tester`; en interfaces también `ui-reviewer`).
5. `/registrar-dia` al cerrar y *"haz commit y push"*.

## B. Proyecto existente
1. Copia la carpeta en `Proyectos César` → doble clic en `Adaptar proyecto.cmd` → número.
2. Claude → Code → nueva sesión en esa carpeta → Ctrl+V (*adapta este proyecto*).
3. Claude analiza el código con un subagente, rellena arquitectura, datos, API, diseño y comandos, crea los documentos
   avanzados que aplican, te pide confirmar lo que dedujo y te pregunta el resto (empezando por el negocio).
4. Si el proyecto tenía el formato anterior (`docs/01-Vision.md`…), lo pasa al nuevo y guarda lo viejo en `docs/_formato-anterior/`.

## C. Juego nuevo
`nuevo-juego.ps1 -Nombre mi-juego` → abre la carpeta → `/start`.

## D. Rutina
| Cuándo | Qué |
|---|---|
| Al empezar | Abre la sesión en la carpeta del proyecto. Un aviso automático (hook `hooks/estado-proyecto.ps1`) le pasa a Claude el estado: % del cerebro, fase, pendientes del plan y siguientes pasos; Claude te lo resume y sugiere qué sigue. Si la carpeta no tiene cerebro, te ofrece adaptarla. |
| Tarea grande | *"Haz un plan en docs/PLAN.md"* → apruebas → al terminar cada fase puedes usar `/clear` y *"sigue con docs/PLAN.md"*. |
| Ver qué tiene cargado Claude | `/memory` |
| Al terminar | `/registrar-dia` y push. |
| Cada semana | `/revisar-boveda` en `segundo-cerebro`. |
| Cada mes | *"Revisa el CLAUDE.md y sugiere qué podar"*. |

## E. Contexto inteligente (por qué funciona)
- Al empezar, Claude solo carga los `CLAUDE.md` (cortos) y `docs/00-Inicio.md`. Lo demás lo lee cuando la tarea lo pide.
- Las reglas por carpeta (`.claude/rules/` con `paths:`) y los `CLAUDE.md` de subcarpetas solo se cargan al tocar esos archivos.
- Las tareas pesadas van a subagentes y agentes: a la conversación vuelve solo el resumen.
- Una regla nueva solo entra después de un error real, con su porqué.

## F. PC nueva
En Mac: ver la sección "En Mac" de `README.md`. En Windows:

1. Instala Claude, Git, Node.js, Python y Obsidian. Inicia sesión en Claude.
2. En PowerShell:
   ```powershell
   New-Item -ItemType Directory -Force "$HOME\Documents\Proyectos César"
   cd "$HOME\Documents\Proyectos César"
   git clone https://github.com/cvelezdevi/mi-config-claude.git
   git clone https://github.com/cvelezdevi/segundo-cerebro.git
   powershell -ExecutionPolicy Bypass -File .\mi-config-claude\instalar.ps1
   ```
3. Obsidian → *Open folder as vault* → `segundo-cerebro`.

## Seguridad
- Secretos solo en `.env` (ignorado por git), nunca en `docs/`. Claude tiene prohibido leer `.env` en cada proyecto.
- Antes de instalar skills o plugins de terceros, revisa qué hooks y scripts ejecutan.
