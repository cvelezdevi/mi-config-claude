---
name: revisar-skills
description: Integra al flujo de trabajo las skills, plugins y agentes que César instaló - hace inventario, detecta duplicados y conflictos, revisa hooks y scripts de terceros, elige la preferida para cada tarea y actualiza la tabla "Qué pide César" del CLAUDE.md raíz. Úsala cuando diga "instalé skills / plugins nuevos", "revisa mis skills", "¿se usan las nuevas?", "tengo demasiadas skills", o una vez al mes.
---

# Revisar skills

Las skills nuevas no entran solas al flujo: Claude solo ve su nombre y descripción, y con cientos instaladas las
descripciones se recortan y se eligen peor. Esta skill las ordena. Trabaja en `mi-config-claude` (la tabla vive en
`claude/CLAUDE-raiz.md`; `instalar.ps1 -SoloPropias` la copia a la raíz).

## 1. Inventario
- Skills y agentes que ves en esta sesión (tu propia lista de skills y tipos de agente), agrupados por origen
  (propias de `mi-config-claude/skills`, de terceros en `~/.claude/skills`, de cada plugin `plugin:skill`).
- Compara con el último inventario en `mi-config-claude/skills-catalogo.md` (créalo si no existe): qué es nuevo, qué desapareció.

## 2. Seguridad de lo nuevo (antes de usarlo)
Para cada skill o plugin nuevo de terceros: busca su repositorio, lee el `SKILL.md`, sus scripts y si trae **hooks**
(SessionStart, PreToolUse, Stop…) o servidores MCP. Señala lo que ejecuta comandos, descarga cosas, lee archivos fuera
del proyecto o envía datos fuera. Si algo es dudoso, recomienda desactivarlo y explica por qué en 1 línea.

## 3. Clasificar
Asigna cada skill a una categoría de la tabla de `CLAUDE-raiz.md` (idea, mercado, estrategia, funcionalidad, bug, diseño,
datos/API, stack, deploy, seguridad, lanzamiento, marketing, finanzas, pitch, cierre del día…) o a "sin uso en mis proyectos".
Cuando hay varias para lo mismo, elige **una preferida** y como mucho una alternativa, con un criterio claro:
oficial de Anthropic o del proveedor del stack > propia > comunidad con mantenimiento > el resto.

## 4. Proponer (espera aprobación de César)
Tabla corta: skill nueva → categoría → preferida / alternativa / sin uso → motivo. Y aparte:
- Qué cambia en la tabla "Qué pide César" y en "Preferidas cuando hay varias".
- Qué plugins conviene **desactivar** (en claude.ai → Configuración → plugins) porque no aplican a sus proyectos o duplican:
  cada skill ocupa contexto en todas las sesiones.
- Qué skills locales de `~/.claude/skills` se pueden borrar (pide confirmación; nunca las de `mi-config-claude`).

## 5. Aplicar
Con su "sí": edita `claude/CLAUDE-raiz.md` (máximo 150 líneas), actualiza `skills-catalogo.md` con fecha, ejecuta
`instalar.ps1 -SoloPropias`, actualiza `segundo-cerebro/05-Recursos/Mi sistema Claude.md` y propone commit y push.
Responde en 3 líneas: cuántas nuevas, cuáles entran al flujo, qué recomiendas quitar.
