---
name: revisar-boveda
description: Analiza todos los proyectos y el segundo cerebro para detectar huecos, proyectos abandonados, riesgos sin plan, ideas sin validar y patrones entre proyectos, y deja un informe en el segundo cerebro. Úsala cuando digan "revisa mi bóveda", "revisa mis proyectos", "qué tengo abandonado", "revisión semanal" o "/revisar-boveda".
---

# Revisar bóveda

Carpeta de proyectos: `C:\Users\HP\Documents\Proyectos César`.

## 1. Recolectar (con subagentes, no en la conversación principal)
Lanza un subagente de exploración que lea, por cada proyecto, `docs/00-Inicio.md`, `docs/Preguntas.md`,
`docs/gestion/roadmap.md`, `docs/producto/vision.md` (supuestos y riesgos), `docs/gestion/riesgos.md` si existe,
`docs/Bitacora.md` y el tamaño de `CLAUDE.md`; y en `segundo-cerebro` las carpetas `02-Ideas`, `03-Decisiones` y `06-Diario`
de los últimos 14 días. Que devuelva solo datos resumidos, no los archivos.
Si un proyecto aún tiene el formato anterior (`docs/01-Vision.md`…), anótalo y recomienda `adapta este proyecto`.

## 2. Detectar
- **Abandonados:** `estado: activo` con `actualizado` de hace más de 14 días.
- **Sin cerebro:** carpetas sin `docs/00-Inicio.md`.
- **Huecos:** `completado` bajo (menos de 50 % en un proyecto activo) y preguntas pendientes de la fase actual.
- **Contexto sano:** `CLAUDE.md` de más de 150 líneas, reglas que se contradicen con `.claude/rules/` o con el `CLAUDE.md` de la raíz.
- **Riesgos sin plan** y **preguntas abiertas** antiguas.
- **Ideas sin validar** en `02-Ideas` con más de 7 días.
- **Patrones:** problemas o decisiones que se repiten entre proyectos; tecnologías o componentes reutilizables.
- **Foco:** demasiados proyectos activos a la vez (más de 3 es una alerta).

## 3. Informe
Escribe `segundo-cerebro/00-Revisiones/AAAA-MM-DD.md` con: resumen en 3 líneas, tabla de proyectos (estado, días sin actualizar, alerta),
huecos por proyecto, patrones y las **3 acciones recomendadas** de mayor impacto. Enlaza cada proyecto con `[[...]]`.

## 4. Responder
Muestra solo el resumen y las 3 acciones. No cambies estados ni archives nada sin permiso.
