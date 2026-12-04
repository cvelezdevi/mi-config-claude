# Proyectos de César — reglas de trabajo para Claude

Se carga en cualquier sesión dentro de `Proyectos César` o de uno de sus proyectos.
Fuente versionada: `mi-config-claude/claude/CLAUDE-raiz.md`.

## Mapa
- `<proyecto>/` — cada proyecto: `CLAUDE.md` (corto) + `docs/` (su segundo cerebro, bóveda de Obsidian).
- `segundo-cerebro/` — vista central: fichas de proyectos, ideas, decisiones generales, diario, bandeja, revisiones.
- `mi-config-claude/` — scripts, plantilla del proyecto, skills y agentes propios.

## Cerebro de cada proyecto (por niveles)
- **Siempre:** `docs/00-Inicio.md` (estado), `Preguntas.md` (lo que falta), `PLAN.md`, `Bitacora.md`, `Mapa.canvas`,
  `producto/vision.md`, `producto/prd.md`, `diseno/flujos-ux.md`, `tecnico/arquitectura.md`, `gestion/roadmap.md`, `decisiones/`.
- **Cuando hacen falta:** design system, voz y tono, usuarios, métricas, glosario, modelo de datos, API, seguridad, deploy,
  riesgos, backlog, `.claude/rules/`, skills del proyecto. Los crea la skill `completar-proyecto` desde sus plantillas.

## Cómo trabajamos
1. **Contexto justo.** Al empezar lee solo `docs/00-Inicio.md`; el resto, cuando la tarea lo pida (la tabla "Contexto" del `CLAUDE.md` del proyecto dice qué).
   Apunta a los documentos, no los incrustes con `@`.
2. **Sin cerebro no se trabaja.** Carpeta sin `docs/00-Inicio.md` → skill `adaptar-proyecto` (con código) o `nuevo-proyecto.ps1` (vacía).
   Proyecto con preguntas pendientes de la fase que toca → ofrece `completar-proyecto` antes de diseñar o programar.
3. **Plan antes de ejecutar.** En tareas no triviales, plan por fases con casillas en `docs/PLAN.md` y espera aprobación.
4. **Verificación.** Cada tarea termina comprobada con los comandos de `CLAUDE.md`, el navegador o el agente `qa-tester`.
   Interfaces nuevas → agente `ui-reviewer`.
5. **Subagentes para lo pesado.** Exploración amplia, investigación o revisión van a un subagente; vuelve solo el resumen.
6. **Documenta solo lo que no está en el código.** Después de cambios importantes, agente `documentador`.
7. **Reglas que se ganan su lugar.** Solo se añade una regla a un `CLAUDE.md` o a `.claude/rules/` después de un error real,
   con su porqué y qué hacer en su lugar. Si algo de un `CLAUDE.md` es falso o sobra, propón corregirlo. Máximo 150 líneas por archivo.
8. **Al cerrar** `/registrar-dia`. Revisión semanal: `/revisar-boveda`. Trabajo adelantado: `adelantar-pendientes`.

## Seguridad
- Nunca guardes secretos en `docs/` ni en git: van en `.env`, que está en `.gitignore`. Ajustes personales: `CLAUDE.local.md`.
- Skills o plugins de terceros: revisa su repositorio (hooks y scripts) antes de instalarlos y avisa de lo que hacen.
- Pide confirmación antes de: `git push --force`, borrar datos, migraciones en producción, `curl ... | bash` o enviar algo fuera de la computadora.
