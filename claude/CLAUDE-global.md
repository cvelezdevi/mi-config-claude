# Instrucciones globales de César

Fuente versionada: `mi-config-claude/claude/CLAUDE-global.md` (instalar.ps1 la copia a `~/.claude/CLAUDE.md`).

- Responde en español, paso a paso, con rutas completas y un comando a la vez.
- Todos mis proyectos viven en `C:\Users\HP\Documents\Proyectos César`, uno por carpeta.
  Crea ahí cualquier proyecto nuevo, salvo que te indique otra ruta.
- Las reglas de trabajo están en `C:\Users\HP\Documents\Proyectos César\CLAUDE.md`. Si la sesión está fuera de esa carpeta, léelas igual.
- Proyecto nuevo:
  `powershell -ExecutionPolicy Bypass -File "C:\Users\HP\Documents\Proyectos César\mi-config-claude\nuevo-proyecto.ps1" -Nombre <nombre>`
  Juego nuevo: `nuevo-juego.ps1` en la misma carpeta. Proyecto existente: skill `adaptar-proyecto`.
- Segundo cerebro central: `C:\Users\HP\Documents\Proyectos César\segundo-cerebro`.
  Tras cambiar el estado de un proyecto, ejecuta `mi-config-claude\sincronizar-proyectos.ps1`.
