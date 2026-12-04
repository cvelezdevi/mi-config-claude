---
name: interrogar-idea
description: Entrevista al usuario, una pregunta a la vez, antes de construir algo no trivial o cuando comparte una idea, producto o funcionalidad nueva. Aclara problema, cliente, alcance y criterios de éxito, cuestiona los supuestos débiles y guarda el resultado en docs/01-Vision.md y docs/02-Requisitos.md. Úsala cuando digan "tengo una idea", "quiero hacer", "interrógame", "cuestiona mi idea" o antes de planificar un MVP.
---

# Interrogar idea

Objetivo: que nadie escriba código hasta que la idea esté clara y haya sobrevivido a preguntas duras.

## Cómo hacerlo
1. Lee primero lo que ya exista: `docs/00-Inicio.md`, `docs/01-Vision.md`, `docs/02-Requisitos.md`. No preguntes lo que ya está respondido.
2. Haz **una sola pregunta por mensaje**, la más importante que falte. Ofrece 2-4 opciones cuando ayude, con tu recomendación primero.
3. Recorre en este orden y salta lo que ya esté claro:
   - Problema: ¿quién sufre qué, y cómo lo resuelve hoy?
   - Cliente: ¿quién paga y quién usa? ¿son la misma persona?
   - Valor: ¿por qué te elegirían frente a la alternativa?
   - Negocio: ¿cómo gana dinero? ¿cuánto vale para el cliente?
   - Alcance del MVP: ¿qué es lo mínimo que demuestra valor? ¿qué queda fuera?
   - Éxito: ¿qué número dirá que funcionó, y en cuánto tiempo?
   - Riesgos: ¿cuál es el supuesto que, si es falso, mata la idea?
4. Cuando una respuesta sea vaga o optimista, repregunta con un caso concreto ("¿quién exactamente? dame un nombre o un perfil").
5. Al final haz de abogado del diablo: la objeción más fuerte, cómo comprobarla en menos de una hora y tu veredicto honesto (seguir, ajustar o descartar).

## Al terminar
- Escribe lo acordado en `docs/01-Vision.md` y `docs/02-Requisitos.md` (y riesgos en `docs/07-Riesgos.md`).
- Actualiza `descripcion` y `estado` en `docs/00-Inicio.md`.
- Si no existe `docs/`, propone crearlo con `nuevo-proyecto.ps1` (ver CLAUDE.md global).
- No empieces a programar: termina proponiendo el siguiente paso (plan del MVP).
