# mi-config-claude

Mi configuración de Claude Code para llevarla a cualquier PC.

## Carpeta de proyectos

Todos mis proyectos de Claude viven en:

```
C:\Users\HP\Documents\Proyectos César
├── mi-config-claude   ← este repositorio
├── segundo-cerebro    ← bóveda de Obsidian
├── starter-pack       ← marketplace de plugins
└── <cada juego o proyecto nuevo>
```

## En una PC nueva

1. Instala Claude, Git y Node.js, e inicia sesión en Claude: los plugins de tu cuenta aparecen solos.
2. Crea la carpeta de proyectos, clona este repositorio y ejecuta el instalador:

```powershell
New-Item -ItemType Directory -Force "$HOME\Documents\Proyectos César"
cd "$HOME\Documents\Proyectos César"
git clone https://github.com/cvelezdevi/mi-config-claude.git
powershell -ExecutionPolicy Bypass -File .\mi-config-claude\instalar.ps1
```

3. Clona también tu segundo cerebro (cuando esté en GitHub):

```powershell
git clone https://github.com/cvelezdevi/segundo-cerebro.git
```

## En Mac

Mismas funciones, sin PowerShell (scripts en `mac/`, usan el Python que trae macOS). En Terminal:

```bash
mkdir -p "$HOME/Documents/Proyectos César"
cd "$HOME/Documents/Proyectos César"
git clone https://github.com/cvelezdevi/mi-config-claude.git
git clone https://github.com/cvelezdevi/segundo-cerebro.git
./mi-config-claude/mac/instalar.sh
```

| Windows | Mac |
|---|---|
| `instalar.ps1 [-SoloPropias]` | `mac/instalar.sh [-SoloPropias]` |
| `nuevo-proyecto.ps1 -Nombre mi-app` | `mac/nuevo-proyecto.sh mi-app` (acepta también `-Nombre`, `-Area`, `-SinGit`) |
| `sincronizar-proyectos.ps1` | `mac/sincronizar-proyectos.sh` |
| `nuevo-juego.ps1 -Nombre mi-juego` | `mac/nuevo-juego.sh mi-juego` |
| `Nuevo / Adaptar / Sincronizar proyecto.cmd` | los mismos nombres con `.command` |

Las skills y los `CLAUDE.md` se escriben una sola vez, con rutas de Windows: `mac/instalar.sh` las convierte
al copiarlas a `~/.claude`. Edita siempre las de este repositorio, no las copias instaladas.
En Mac, también las skills de diseño quedan fijadas a un commit revisado (en Windows, `npx` baja la última versión).
Si cambias un `.ps1` o la lista de skills de terceros, haz el mismo cambio en `mac/proyectos.py`.

## Lo más fácil: doble clic

El instalador deja en `Proyectos César` tres archivos y una guía (`EMPEZAR-AQUI.md`):

| Archivo | Para qué |
|---|---|
| `Nuevo proyecto.cmd` | Crea un proyecto con su cerebro `docs/` |
| `Adaptar proyecto.cmd` | Da el formato a un proyecto que copiaste en la carpeta |
| `Sincronizar proyectos.cmd` | Actualiza las fichas del segundo cerebro |

Las fuentes están en `lanzadores/`.

## Qué instala

**Propio**: skills (`skills/`), agentes (`agentes/`), los `CLAUDE.md`, los lanzadores y un aviso automático
al abrir cada proyecto (`hooks/estado-proyecto.ps1`, registrado como hook `SessionStart` en `~/.claude/settings.json`).

**Diseño** (con `npx skills`):

| Skill | Repositorio |
|---|---|
| Impeccable | `pbakaus/impeccable` |
| UI UX Pro Max | `nextlevelbuilder/ui-ux-pro-max-skill` |
| Taste Skill | `Leonxlnx/taste-skill` |
| Emil Kowalski | `emilkowalski/skills` |

**Negocio** (revisadas a mano y fijadas a un commit, con `git`):

| Repositorio | Skills |
|---|---|
| `coreyhaines31/marketingskills` | copywriting, copy-editing, cro, pricing, launch, marketing-plan, customer-research, competitors, seo-audit, ai-seo, onboarding, signup, offers, emails, product-marketing, marketing-psychology, content-strategy |
| `wondelai/skills` | mom-test, jobs-to-be-done, lean-startup, hundred-million-offers, storybrand-messaging, obviously-awesome, crossing-the-chasm, hooked-ux, continuous-discovery, blue-ocean-strategy, lean-analytics, monetizing-innovation, design-sprint, one-page-marketing, inspired-product, made-to-stick |
| `alexdcd/Mafia-Claude-Skills` | landing-page-mastery (en español) |
| `alirezarezvani/claude-skills` | executive-mentor, challenge, stress-test, hard-call, board-prep, postmortem |

Del artículo de Snyk se descartaron: `founderjourney/claude-skills` (ya no existe),
Snyk Fix (necesita cuenta y MCP de Snyk), PPTX y skill-creator (ya vienen con Claude).

Requisitos: Git, Node.js (y Python 3 para UI UX Pro Max).

## Crear un proyecto nuevo (con su propio cerebro)

```powershell
cd "$HOME\Documents\Proyectos César"
powershell -ExecutionPolicy Bypass -File .\mi-config-claude\nuevo-proyecto.ps1 -Nombre mi-app
```

Crea `Proyectos César\mi-app` con:

```
mi-app/
├── CLAUDE.md · CLAUDE.local.md · README.md · .gitignore
├── .claude/settings.json      ← impide leer .env y llaves
└── docs/                      ← segundo cerebro del proyecto (bóveda de Obsidian)
    ├── 00-Inicio.md · Preguntas.md · PLAN.md · Bitacora.md · Mapa.canvas
    ├── producto/  vision.md · prd.md
    ├── diseno/    flujos-ux.md
    ├── tecnico/   arquitectura.md
    ├── gestion/   roadmap.md
    └── decisiones/
```

Los documentos avanzados (design system, modelo de datos, API, seguridad, deploy, métricas…) los crea
la skill `completar-proyecto` cuando hacen falta, desde `skills/completar-proyecto/plantillas/`. Detalle en `GUIA.md`.

Y registra su ficha en `segundo-cerebro` (tablero con % completado, mapa general e inicio).
Si la carpeta ya existe, solo agrega lo que falte: nunca sobrescribe.

Opciones: `-Area negocio|diseno|desarrollo|marketing|herramientas`, `-SinGit`.

## Sincronizar el segundo cerebro

```powershell
powershell -ExecutionPolicy Bypass -File .\mi-config-claude\sincronizar-proyectos.ps1
```

Crea la ficha de cualquier carpeta nueva y copia `estado`, `prioridad`, `area` y
`descripcion` desde el `docs/00-Inicio.md` de cada proyecto.

## Crear un juego nuevo (Claude Code Game Studios)

Plantilla por proyecto: cada juego es una copia propia con sus agentes, skills y hooks.

```powershell
cd "$HOME\Documents\Proyectos César"
powershell -ExecutionPolicy Bypass -File .\mi-config-claude\nuevo-juego.ps1 -Nombre mi-juego
```

Crea `Proyectos César\mi-juego`. Ábrelo en Claude (la carpeta raíz) y escribe `/start` o `/prototype`.
Requisitos: Git, Python 3, Git Bash y Chrome o Edge para probar prototipos.

## Plugins que vienen con la cuenta de Claude

Frontend Design, Design, Figma, Data, feature-dev, code-review,
commit-commands, revisión de seguridad, 10 skills de UX y apps web.
