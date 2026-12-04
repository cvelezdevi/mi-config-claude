---
name: registrar-dia
description: Registra el avance del día en el segundo cerebro - bitácora del proyecto, estado y siguientes pasos en docs/00-Inicio.md, y la nota diaria central en segundo-cerebro/06-Diario. Úsala al final de una sesión o cuando digan "registra el día", "log del día", "cierra la sesión", "/registrar-dia".
---

# Registrar día

Fecha: hoy, formato AAAA-MM-DD.

## 1. Reunir lo que pasó
Revisa esta conversación y, si el proyecto usa git, `git log --since=midnight --oneline` y `git status`.
Saca: qué se hizo, qué se decidió, qué falló o bloquea, y qué sigue.

## 2. Proyecto actual (si hay `docs/`)
- `docs/Bitacora.md`: añade al final `- AAAA-MM-DD: <resumen en 1-3 líneas>`.
- `docs/00-Inicio.md`: actualiza `actualizado:`, la sección **Estado actual** y **Siguientes 3 pasos**.
- Cada decisión importante tomada hoy → nota nueva en `docs/decisiones/NNNN-titulo.md` (copia `0000-plantilla.md`, número siguiente).
- `docs/PLAN.md`: marca las casillas terminadas; si la tarea acabó, pasa el resumen a la bitácora y deja el plan en "Ninguna en curso".
- Si hoy cambió código de forma importante y los docs no lo reflejan, usa el agente `documentador`.
- Si Claude cometió hoy un error que se repetirá, propone una línea para "Trampas conocidas" de `CLAUDE.md` (con su porqué).

## 3. Nota diaria central
Archivo `segundo-cerebro/06-Diario/AAAA-MM-DD.md` (créalo con la plantilla `99-Plantillas/Diario.md` si no existe).
En "Qué hice" añade una viñeta por proyecto trabajado, con enlace a su ficha: `[[01-Proyectos/<p>/<p>|<p>]]: <resumen>`.
Completa "Qué aprendí", "Bloqueos" y "Mañana".

## 4. Sincronizar
Ejecuta `mi-config-claude\sincronizar-proyectos.ps1` para actualizar el tablero central.
No hagas push salvo que César lo pida.

## 5. Responder
Muestra en 5 líneas o menos lo registrado y los siguientes pasos.
