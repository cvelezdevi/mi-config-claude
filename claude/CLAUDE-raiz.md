# Proyectos de César — reglas de trabajo para Claude

Este archivo vive en la raíz de `Proyectos César`. Claude lo carga en cualquier sesión abierta
dentro de esta carpeta o de cualquier proyecto suyo. Fuente versionada: `mi-config-claude/claude/CLAUDE-raiz.md`.

## Mapa
- `segundo-cerebro/` — vista central: fichas de proyectos, ideas, decisiones generales, diario, bandeja, revisiones.
- `<proyecto>/docs/` — cerebro de cada proyecto (visión, requisitos, arquitectura, diseño, datos, roadmap, riesgos, decisiones, bitácora, mapa).
- `mi-config-claude/` — scripts (`nuevo-proyecto.ps1`, `sincronizar-proyectos.ps1`, `nuevo-juego.ps1`), plantilla y skills propias.

## Dónde abrir la sesión
- **Para programar un proyecto:** abre la carpeta del proyecto. Se cargan este archivo, el `CLAUDE.md` del proyecto y su `docs/`.
- **Para planificar, revisar o trabajar entre proyectos:** abre `segundo-cerebro` (o esta raíz).

## Cómo trabajamos
1. **Sin contexto repetido.** Antes de explorar código, lee `docs/00-Inicio.md` y `docs/03-Arquitectura.md` del proyecto. Si falta, usa la skill `adaptar-proyecto`.
2. **Idea antes que código.** Para algo nuevo o ambiguo, usa `interrogar-idea` antes de planificar.
3. **Plan antes de ejecutar.** En tareas no triviales (varios archivos, cambios de datos, dependencias nuevas) presenta un plan y espera aprobación antes de editar.
4. **Verificación.** Cada tarea termina comprobada con tests, linter, build o captura del navegador. Los comandos están en la sección "Cómo verificar" del `CLAUDE.md` del proyecto; si no existen, propón crearlos.
5. **Subagentes para lo pesado.** Exploración amplia, investigación o lectura de muchos archivos va a un subagente; a la conversación vuelve solo el resumen.
6. **Documenta solo lo que no está en el código:** reglas de negocio, decisiones y su porqué, acuerdos con clientes, nombres de variables de entorno (nunca sus valores).
7. **Al cerrar una sesión** usa `registrar-dia`. Para la revisión semanal, `revisar-boveda`. Para dejar trabajo adelantado, `adelantar-pendientes`.

## Seguridad
- Nunca guardes secretos en `docs/` ni en git: van en `.env`, que está en `.gitignore`.
- Skills o plugins de terceros: antes de instalarlos, revisa su repositorio (hooks y scripts que ejecutan) y avisa de lo que hacen.
- Pide confirmación antes de: `git push --force`, borrar datos, migraciones en producción, `curl ... | bash` o enviar algo fuera de la computadora.
