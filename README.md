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

## Qué instala

| Skill | Repositorio |
|---|---|
| Impeccable | `pbakaus/impeccable` |
| UI UX Pro Max | `nextlevelbuilder/ui-ux-pro-max-skill` |
| Taste Skill | `Leonxlnx/taste-skill` |
| Emil Kowalski | `emilkowalski/skills` |

Requisitos: Node.js (y Python 3 para UI UX Pro Max).

## Crear un proyecto nuevo (con su propio cerebro)

```powershell
cd "$HOME\Documents\Proyectos César"
powershell -ExecutionPolicy Bypass -File .\mi-config-claude\nuevo-proyecto.ps1 -Nombre mi-app
```

Crea `Proyectos César\mi-app` con:

```
mi-app/
├── CLAUDE.md            ← Claude lo lee solo: cómo trabajar en este proyecto
├── .gitignore
└── docs/                ← cerebro del proyecto (ábrelo como bóveda en Obsidian)
    ├── 00-Inicio.md     ← resumen, estado, próximos pasos
    ├── 01-Vision.md     ← problema, cliente, modelo de negocio
    ├── 02-Requisitos.md ← usuarios, historias, MVP
    ├── 03-Arquitectura.md
    ├── 04-Diseno-UX-UI.md
    ├── 05-Datos-y-API.md
    ├── 06-Roadmap.md
    ├── 07-Riesgos.md
    ├── Bitacora.md
    ├── Mapa.canvas      ← mapa visual del proyecto
    └── decisiones/      ← una nota por decisión
```

Y registra su ficha en `segundo-cerebro` (tablero, mapa general e inicio).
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
