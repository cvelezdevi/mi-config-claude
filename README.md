# mi-config-claude

Mi configuración de Claude Code para llevarla a cualquier PC.

## En una PC nueva

1. Instala Claude, Git y Node.js, e inicia sesión en Claude: los plugins de tu cuenta aparecen solos.
2. Clona este repositorio y ejecuta el instalador:

```powershell
git clone https://github.com/cvelezdevi/mi-config-claude.git "$HOME\mi-config-claude"
powershell -ExecutionPolicy Bypass -File "$HOME\mi-config-claude\instalar.ps1"
```

## Qué instala

| Skill | Repositorio |
|---|---|
| Impeccable | `pbakaus/impeccable` |
| UI UX Pro Max | `nextlevelbuilder/ui-ux-pro-max-skill` |
| Taste Skill | `Leonxlnx/taste-skill` |
| Emil Kowalski | `emilkowalski/skills` |

Requisitos: Node.js (y Python 3 para UI UX Pro Max).

## Crear un juego nuevo (Claude Code Game Studios)

Plantilla por proyecto: cada juego es una copia propia con sus agentes, skills y hooks.

```powershell
powershell -ExecutionPolicy Bypass -File "$HOME\mi-config-claude\nuevo-juego.ps1" -Nombre mi-juego
```

Crea `~\Juegos\mi-juego`. Ábrelo en Claude (la carpeta raíz) y escribe `/start` o `/prototype`.
Requisitos: Git, Python 3, Git Bash y Chrome o Edge para probar prototipos.

## Plugins que vienen con la cuenta de Claude

Frontend Design, Design, Figma, Data, feature-dev, code-review,
commit-commands, revisión de seguridad, 10 skills de UX y apps web.
