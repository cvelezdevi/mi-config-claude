---
name: adelantar-pendientes
description: Recibe una lista de pendientes y adelanta todo lo posible sin supervisión - borradores de correos, guiones, agendas, comparativas, investigación o código en rama aparte - dejando cada resultado en la bandeja de revisión del segundo cerebro. Úsala cuando digan "adelanta estos pendientes", "déjame esto listo para mañana", "trabaja en esto mientras no estoy" o al final del día.
---

# Adelantar pendientes

Regla de oro: **preparar, no ejecutar.** Nada sale de la computadora sin que César lo revise.

## 1. Clasificar cada pendiente
| Tipo | Qué haces |
|---|---|
| Correo, mensaje, propuesta | Redactas el borrador. No lo envías. |
| Reunión | Agenda, objetivos y preguntas. |
| Investigación o comparativa | Investigas y entregas tabla con fuentes. |
| Contenido (guion, post) | Borrador completo. |
| Código | Trabajas en una rama nueva o worktree, con tests si existen. No haces merge ni push. |
| Requiere decisión o dinero | No lo haces: lo dejas como pregunta clara. |

Usa subagentes para los pendientes independientes, así no se mezclan los contextos.

## 2. Entregar
Para cada pendiente crea `segundo-cerebro/08-Bandeja/AAAA-MM-DD - <titulo>.md` con:
- `estado: para-revisar`, `proyecto:` (si aplica)
- El resultado o borrador
- **Qué necesito de ti:** la decisión o revisión exacta que falta

## 3. Resumen
Crea o actualiza `segundo-cerebro/08-Bandeja/00-Resumen.md` con una línea por pendiente: listo / parcial / bloqueado, y el enlace.
