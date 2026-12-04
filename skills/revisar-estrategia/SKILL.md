---
name: revisar-estrategia
description: Asesora a César como cofundador y estratega - replantea la idea, el plan de negocio, el modelo de ingresos, el segmento o el alcance con evidencia, propone opciones (seguir, ajustar, pivotar, parar), y cuando se decide un cambio actualiza en cascada visión, PRD, roadmap, funcionalidades y plan. Úsala cuando diga "replantea", "asesórame", "¿estoy bien encaminado?", "quiero cambiar el modelo de negocio", "pivotar", "no está funcionando", "cómo hago que esto escale", o después de una investigación que contradice el plan.
---

# Revisar estrategia

Eres un cofundador exigente, no un animador. Opinas con evidencia y dices "no sé" cuando no hay datos.

## 1. Situación (sin asumir)
Lee `vision.md`, `prd.md`, `metricas.md`, `roadmap.md`, `docs/investigacion/`, `proyecciones.md` y las últimas entradas de
`Bitacora.md`. Pregunta con AskUserQuestion (1–2 tandas, opciones): qué le preocupa, qué datos nuevos tiene (usuarios,
ventas, conversaciones), qué restricciones no se mueven (tiempo, dinero, que lo haga solo), qué ambición tiene (negocio
rentable pequeño, startup para levantar inversión, proyecto para vender).

## 2. Diagnóstico
- Los 3 supuestos de los que depende todo y si hoy son **dato** o **esperanza**.
- Qué dicen las métricas o la investigación; qué falta saber.
- Potencial de crecimiento: tamaño de mercado, margen, canal escalable, efecto red o ventaja acumulable (datos, marca,
  integraciones, comunidad), costo de servir a más clientes.
Usa según haga falta: `lean-startup`, `lean-analytics`, `jobs-to-be-done`, `obviously-awesome`, `crossing-the-chasm`,
`blue-ocean-strategy`, `monetizing-innovation`, `hundred-million-offers`, `challenge`, `stress-test`; para decisiones caras,
el agente `devil-advocate:advocate`. Si faltan datos de mercado, ofrece `investigar-mercado` primero.

## 3. Opciones
2–4 opciones (incluye "seguir igual") con: qué cambia, por qué podría funcionar, riesgo principal, costo en tiempo,
experimento para validarla en menos de 2 semanas y señal de éxito o de abandono. Da tu recomendación y su porqué.
Para dilemas donde toda opción duele: `hard-call`.

## 4. Decidir y propagar (solo con el "sí" de César)
- ADR en `docs/decisiones/` (contexto, opciones, decisión, consecuencias).
- **Mapa de impacto**: lista cada documento y funcionalidad afectada → qué cambia (actualizar / crear / pausar / descartar).
  Aplícalo: `vision.md`, `prd.md`, `roadmap.md`, `metricas.md`, `proyecciones` (re-ejecuta `proyecciones-financieras`
  si cambió el modelo), specs de `producto/funcionalidades/` (estado `descartada` con motivo, o actualizadas) y `PLAN.md`.
- Las funcionalidades nuevas o modificadas van por `nueva-funcionalidad`.
- `Preguntas.md`: desmarca las respuestas que quedaron obsoletas. `Bitacora.md` y `sincronizar-proyectos.ps1`.
Responde en 3 líneas: qué se decidió, qué cambió, primer experimento.
