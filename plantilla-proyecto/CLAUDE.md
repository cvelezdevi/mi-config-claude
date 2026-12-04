# {{NOMBRE}}

Qué es en una frase y stack principal con versiones. (Lo completa Claude.)

## Contexto: qué leer y cuándo
Al empezar, lee solo `docs/00-Inicio.md` (estado y siguientes pasos). El resto, cuando la tarea lo pida:

| Si la tarea es de… | Lee |
|---|---|
| Producto, alcance, prioridades | `docs/producto/vision.md`, `docs/producto/prd.md` |
| Pantallas, UI, estilos, textos | `docs/diseno/flujos-ux.md` |
| Código, estructura, datos, API | `docs/tecnico/arquitectura.md` |
| Qué sigue, plan en curso | `docs/gestion/roadmap.md`, `docs/PLAN.md` |
| Por qué algo es así | `docs/decisiones/` |
| Lo que falta por definir | `docs/Preguntas.md` (skill `completar-proyecto`) |
| Una funcionalidad concreta | `docs/producto/funcionalidades/NNNN-*.md` (skill `nueva-funcionalidad`) |

## Comandos
```bash
# instalar:
# ejecutar en local:
# tests:
# lint y formato:
# build:
```

## Mapa del código
Carpetas principales y su responsabilidad (cuando exista código).

## Trampas conocidas
Solo cuando Claude se equivoque de verdad. Cada regla con su porqué y qué hacer en su lugar.

## Mantener el cerebro
- Cambio importante de código → actualiza el doc de `docs/` que corresponda (o usa el agente `documentador`).
- Decisión de stack, arquitectura o negocio → nueva nota en `docs/decisiones/`.
- Tarea grande → plan por fases con casillas en `docs/PLAN.md`; entre fases se puede usar `/clear`.
- Si descubres que algo de este archivo es falso o falta, propón la corrección.
