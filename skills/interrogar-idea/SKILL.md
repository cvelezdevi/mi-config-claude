---
name: interrogar-idea
description: Cuestiona a fondo una idea de negocio, producto o funcionalidad, una pregunta a la vez, como abogado del diablo, antes de invertir tiempo. Aclara problema, cliente, valor, negocio y alcance, ataca los supuestos débiles y da un veredicto honesto. Úsala cuando digan "tengo una idea", "cuestiona mi idea", "interrógame", "¿vale la pena?", o antes de planificar una funcionalidad grande.
---

# Interrogar idea

Objetivo: que nadie escriba código hasta que la idea esté clara y haya sobrevivido a preguntas duras.

## Dónde guardar
- **Dentro de un proyecto** (hay `docs/Preguntas.md`): las respuestas son las preguntas P01–P10 de la fase 1.
  Guarda en `docs/producto/vision.md` y `docs/producto/prd.md`, y marca cada pregunta en `docs/Preguntas.md`
  como lo hace la skill `completar-proyecto`.
- **Idea sin proyecto:** guárdala en `C:\Users\HP\Documents\Proyectos César\segundo-cerebro\02-Ideas\<titulo>.md`
  con la plantilla `99-Plantillas/Idea.md`.
- **Funcionalidad nueva de un proyecto existente:** guarda el resultado en `docs/producto/prd.md` (MVP o nueva sección).

## Cómo hacerlo
1. Lee lo que ya exista y no preguntes lo ya respondido.
2. Una pregunta por mensaje (o la herramienta de preguntas con opciones), la más importante que falte, con tu recomendación primero.
3. Orden: problema → cliente (quién paga, quién usa) → alternativa actual → valor → negocio → alcance mínimo → éxito medible → supuesto que mata la idea.
4. Respuesta vaga u optimista → repregunta con un caso concreto.
5. Abogado del diablo al final: la objeción más fuerte, cómo comprobarla en menos de una hora, y veredicto honesto (seguir, ajustar o descartar).
   Para decisiones grandes también puedes usar las skills `challenge` o `stress-test` si están instaladas.

## Al terminar
- Guarda el veredicto en la sección **Abogado del diablo** de `docs/producto/vision.md` (o en la nota de la idea).
- Si la idea sobrevive y no tiene proyecto: propone crearlo (doble clic en `Nuevo proyecto.cmd` o `nuevo-proyecto.ps1`).
- No empieces a programar: propone el siguiente paso.
