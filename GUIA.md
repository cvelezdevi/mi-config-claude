# Guía de trabajo — Claude + Segundo Cerebro

Todo vive en `C:\Users\HP\Documents\Proyectos César`.

```
Proyectos César
├── CLAUDE.md            ← reglas de trabajo (las instala instalar.ps1)
├── segundo-cerebro/     ← vista central (Obsidian)
├── mi-config-claude/    ← scripts, plantilla, skills propias, esta guía
└── <proyecto>/          ← cada proyecto, con su docs/ (cerebro propio)
```

## Qué es cada pieza

| Pieza | Para qué | Dónde |
|---|---|---|
| **Skills** | Conocimiento y procedimientos (cómo hacer algo) | `mi-config-claude/skills` → `~/.claude/skills` |
| **Subagentes** | Tareas pesadas en su propio contexto (explorar código, investigar) | Los lanza Claude; las skills se lo piden |
| **MCP / conectores** | Herramientas externas: Figma, GitHub, Gmail… | Cuenta de Claude |
| **CLAUDE.md** | Reglas que Claude lee al empezar | Global, raíz de proyectos y cada proyecto |
| **docs/** | Lo que no está en el código: negocio, decisiones, mapa | Cada proyecto |

## Mis skills propias

| Skill | Cuándo |
|---|---|
| `interrogar-idea` | Antes de construir algo nuevo: te entrevista y cuestiona la idea |
| `adaptar-proyecto` | Traes un proyecto existente: lo pasa al formato estándar |
| `registrar-dia` | Al cerrar la sesión: bitácora, estado y nota diaria |
| `revisar-boveda` | Revisión semanal: abandonados, huecos, patrones |
| `adelantar-pendientes` | Fin del día: deja borradores listos en la bandeja |

Se invocan escribiendo `/nombre` o pidiéndolo con palabras ("registra el día").

---

## A. Proyecto nuevo

1. **Idea.** Abre `segundo-cerebro` en Claude: *"tengo una idea: …"* → skill `interrogar-idea`.
   Si sobrevive al abogado del diablo, sigue.
2. **Crear.** *"Crea el proyecto mi-app"* (o el script `nuevo-proyecto.ps1 -Nombre mi-app`).
3. **Abrir.** En Claude abre la carpeta `Proyectos César\mi-app`.
4. **Completar el cerebro.** *"Usa interrogar-idea y completa visión y requisitos"*.
5. **Planificar.** *"Planifica el MVP"* → Claude presenta un plan → lo apruebas.
6. **Construir.** Por partes. Cada parte termina **verificada** (tests, build o captura).
   Diseño: `impeccable`, `ui-ux-pro-max`, `frontend-design`. Animación: skills de Emil.
7. **Cerrar el día.** `/registrar-dia`.
8. **Guardar.** *"Haz commit y push"*.

## B. Proyecto existente (clonado o copiado)

1. Ponlo en `Proyectos César\<nombre>` (clona o copia la carpeta).
2. Abre esa carpeta en Claude y di: *"adapta este proyecto"* → skill `adaptar-proyecto`.
   - Agrega `docs/`, `CLAUDE.md` y su ficha **sin borrar nada**.
   - Un subagente lee el código y rellena arquitectura, datos y riesgos.
   - Te pregunta lo que el código no dice (visión, negocio).
3. Revisa `docs/00-Inicio.md` y la sección **Cómo verificar** del `CLAUDE.md`.

## C. Juego nuevo
`nuevo-juego.ps1 -Nombre mi-juego` → abre la carpeta → `/start`.

## D. Rutina

| Cuándo | Qué |
|---|---|
| Al empezar | Abre el proyecto. Claude lee `docs/00-Inicio.md` y sigue los "Siguientes 3 pasos". |
| Al pedir algo | Señala archivos con `@ruta/archivo`, pega capturas de errores. |
| Al terminar | `/registrar-dia` y push. |
| Fin del día (opcional) | *"Adelanta estos pendientes: …"* → `adelantar-pendientes` → revisa `08-Bandeja` por la mañana. |
| Cada semana | `/revisar-boveda` en `segundo-cerebro`. |

## E. Dónde abrir la sesión
- **Programar** → carpeta del proyecto (carga reglas de raíz + proyecto + docs).
- **Planificar, revisar, varios proyectos** → `segundo-cerebro`.

## F. PC nueva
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
- Secretos solo en `.env` (ignorado por git), nunca en `docs/`.
- Antes de instalar skills o plugins de terceros, revisa qué hooks y scripts ejecutan.
