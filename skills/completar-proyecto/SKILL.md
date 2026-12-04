---
name: completar-proyecto
description: Completa el cerebro de un proyecto (docs/) haciendo preguntas guiadas en tandas cortas con opciones, a partir de docs/Preguntas.md, y crea los documentos avanzados (design system, voz y tono, modelo de datos, API, seguridad, deploy, métricas, reglas por carpeta) cuando el proyecto los necesita. Úsala cuando digan "completa el proyecto", "hazme las preguntas", "sigamos llenando", "qué falta del proyecto", justo después de crear o adaptar un proyecto, o cuando digan "vamos a diseñar", "ya tenemos base de datos", "vamos a publicar".
---

# Completar proyecto

Objetivo: que el cerebro del proyecto quede completo sin que César tenga que pensar qué escribir ni dónde.
Él responde; tú redactas, ordenas y enlazas.

## 0. Ubicarte
- Trabaja en la carpeta del proyecto. Si no tiene `docs/00-Inicio.md`: si hay código, usa la skill `adaptar-proyecto`;
  si está vacía, ejecuta `powershell -ExecutionPolicy Bypass -File "C:\Users\HP\Documents\Proyectos César\mi-config-claude\nuevo-proyecto.ps1" -Nombre <carpeta>`.
- Si el proyecto no tiene `docs/Preguntas.md` (formato anterior), cópialo desde
  `C:\Users\HP\Documents\Proyectos César\mi-config-claude\plantilla-proyecto\docs\Preguntas.md` y marca lo que ya esté respondido en los docs.
- Las plantillas avanzadas están en la carpeta `plantillas/` de esta skill (`~/.claude/skills/completar-proyecto/plantillas/`).

## 1. Leer el estado (sin preguntar nada aún)
Lee `docs/Preguntas.md` y `docs/00-Inicio.md`. Clasifica cada pregunta:
- **Respondida en Obsidian:** casilla sin marcar pero con texto en `Respuesta:` → pásala a su documento primero.
- **Propuesta del código:** tiene `Propuesta (del código):` → pide confirmación de todas juntas en una sola pregunta.
- **Pendiente:** sin respuesta.
La **fase actual** es la primera con preguntas pendientes. Si César pide una fase concreta ("vamos a diseñar"), ve a esa.
No preguntes lo que ya está en los documentos: márcalo como respondido.

## 2. Preguntar
- Usa la herramienta de preguntas con opciones (AskUserQuestion) si está disponible: **tandas de hasta 3 preguntas** de la misma fase.
  Si no está, una pregunta por mensaje.
- Opciones **concretas para este proyecto**, no genéricas, con tu recomendación primero. Siempre puede escribir otra respuesta.
- Respuesta vaga u optimista → repregunta con un caso concreto ("¿quién exactamente?", "¿cuánto pagaría?").
- *No sé* → propone la respuesta más razonable y guárdala con la marca *(supuesto, validar)*.
- *Decide tú* → decide, explica en una línea por qué; si es de stack o de negocio, crea una nota en `docs/decisiones/`.
- Puedes añadir preguntas propias en la sección "Preguntas propias de este proyecto".

## 3. Guardar después de cada tanda (no al final)
- Redacta la respuesta limpia en la sección del documento que indica la flecha (no copies literal).
- En `docs/Preguntas.md`: marca `[x]` y deja la respuesta resumida en una línea.
- En `docs/00-Inicio.md`: `completado:` = porcentaje de preguntas respondidas (entero, sin %), la línea **Cerebro completado**,
  `actualizado:` y, cuando se responda P01 o P04, `descripcion:` y la frase de arriba.
- Al responder P04, escribe también la frase de qué es en la primera línea de `CLAUDE.md`.

## 4. Crear documentos avanzados cuando toque
Copia la plantilla de `plantillas/` a la misma ruta dentro del proyecto, cambia `{{NOMBRE}}` y `{{FECHA}}`, rellénala con lo que ya se sabe,
enlázala en el **Mapa** de `docs/00-Inicio.md`, añade un nodo en `docs/Mapa.canvas` dentro de su grupo (agranda el grupo si hace falta)
y añade una fila en la tabla "Contexto" de `CLAUDE.md`.

| Cuándo | Crea |
|---|---|
| P03 revela más de un tipo de usuario, o hay roles | `docs/producto/usuarios.md` |
| Aparecen 3 o más términos de negocio propios | `docs/producto/glosario.md` |
| P26, o antes de lanzar | `docs/producto/metricas.md` |
| P13 (marca o Figma), o se empieza a diseñar UI | `docs/diseno/design-system.md` |
| P16 | `docs/diseno/voz-y-tono.md` |
| P19, o existe base de datos | `docs/tecnico/modelo-datos.md` |
| P21, o hay endpoints propios | `docs/tecnico/api.md` |
| P20 o P22 con login, pagos o datos personales | `docs/tecnico/seguridad.md` |
| P23, o primera publicación | `docs/tecnico/deploy.md` |
| Más de 3 riesgos, o deuda técnica | `docs/gestion/riesgos.md` |
| Más de 10 tareas sueltas | `docs/gestion/backlog.md` |
| Primera versión publicada | `CHANGELOG.md` |
| Existen tests | `.claude/rules/testing.md` (ajusta `paths`) |
| Claude incumplió una convención del código | `.claude/rules/convenciones.md` (ajusta `paths`) |
| Se crean componentes UI a menudo | `.claude/skills/crear-componente/SKILL.md` (desde `SKILL.md.plantilla`) |
| Se crean endpoints a menudo | `.claude/skills/crear-endpoint/SKILL.md` (desde `SKILL.md.plantilla`) |
| Frontend y backend en carpetas separadas | `<carpeta>/CLAUDE.md` desde `subcarpeta-CLAUDE.md` |

## 5. Al cerrar cada fase
- **Fase 1:** haz de abogado del diablo (objeción más fuerte, cómo comprobarla en menos de una hora, veredicto) y guárdalo en
  `docs/producto/vision.md#Abogado del diablo`. Cambia `estado:` a `activo` si César decide seguir. Propón: *¿seguimos con diseño?*
- **Fase 2:** crea `design-system.md` con dirección visual concreta (puedes apoyarte en las skills `impeccable`, `ui-ux-pro-max`
  o `design-taste-frontend`, o en Figma si hay enlace). Propón: *¿seguimos con lo técnico?*
- **Fase 3:** registra el stack en `docs/decisiones/`; busca con `find-skills` las de buenas prácticas de ese stack y propón
  instalar 1-3 (revisando sus scripts); crea `.claude/rules/convenciones.md`; pon los comandos reales en el `CLAUDE.md`.
  Propón el plan del MVP en `docs/PLAN.md` (por fases, con casillas), con cada funcionalidad como spec de `nueva-funcionalidad`.
  No programes sin aprobación.
- **Fase 4:** usa `preparar-lanzamiento` (checklist, `/security-review`, deploy, métricas) y la skill `launch` para el plan de marketing.
  Si hay modelo de pago o inversión, ofrece `proyecciones-financieras`.

## 6. Responder
Al final de cada sesión de preguntas, en 3 líneas: **Cerebro al X %**, qué se completó y cuál es la siguiente fase o paso.
Añade una línea en `docs/Bitacora.md`. Nunca escribas secretos en los documentos.
