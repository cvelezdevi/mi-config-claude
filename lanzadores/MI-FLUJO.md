# Mi flujo de trabajo con Claude Code

**La idea:** hablas normal y Claude decide qué skills, agentes y validaciones usar. Tú decides el *qué* y el *por qué*,
respondes preguntas con clics, apruebas planes y pruebas el resultado. Claude hace de equipo: producto, investigación,
diseño, desarrollo, QA y documentación. El mapa "qué pides → qué hace → qué valida" está en el `CLAUDE.md` de esta carpeta
y se carga solo en cada sesión.

---

## 1. Dónde pido cada cosa

| Quiero… | Abro una sesión de Claude Code en… |
|---|---|
| Todo lo de un proyecto: ideas, mercado, estrategia, diseño, código, docs, lanzamiento | `Proyectos César\<proyecto>` |
| Ver todos mis proyectos, ideas sueltas, revisión semanal | `Proyectos César\segundo-cerebro` |
| Cambiar cómo trabaja Claude, revisar skills nuevas | `Proyectos César\mi-config-claude` |

**Una sesión = una carpeta = una tarea.** Al cambiar de tarea grande: `/clear` (la memoria está en `docs/`).

## 2. Qué es automático y qué haces tú

| Momento | Automático (Claude) | Tú |
|---|---|---|
| Abres una sesión en un proyecto | Te dice el estado: % del cerebro, fase, tareas abiertas, siguiente paso | Decir qué quieres |
| Pides algo | Elige skills y agentes, lee `docs/`, pregunta lo que falta con opciones | Responder con clics |
| Tarea mediana o grande | Plan en `docs/PLAN.md` y espera | Decir **adelante** o corregir |
| Construye | Tests, commits locales, verifica (qa-tester, ui-reviewer, security-review) | Probar lo importante |
| Termina algo | Actualiza `docs/`, bitácora y ficha central | — |
| "listo por hoy" | Bitácora, siguientes pasos, commit | Pedir **push** si quieres subirlo |
| Publicar, borrar datos, pagos reales, cambiar plugins | Prepara y **pregunta** | Confirmar |

A mano, sí o sí: doble clic para crear o adaptar, abrir la sesión en la carpeta correcta, aprobar planes, confirmar lo
irreversible, `/revisar-boveda` cada semana y `revisa mis skills` cuando instales algo.

## 3. Cómo pedir (sin escribir mucho)

| Si quieres… | Escribe | Qué pasa |
|---|---|---|
| Que no asuma nada | `pregúntame: <tema en pocas palabras>` | Te entrevista en tandas de 3 con opciones, resume lo entendido en 5 líneas y espera tu "sí" |
| Que avance solo con lo que sabe | Lo que quieres, en una frase | Lee `docs/` y el código; pregunta solo lo que cambia el resultado |
| Solo una opinión | `¿qué opinas de…?` | Responde con recomendación y porqué, sin tocar archivos |
| Que lo piense antes de hacer | **Shift+Tab** hasta *Plan mode* y pide | Investiga y propone; no cambia nada hasta que apruebes |

Ejemplos cortos que bastan: *"pregúntame: app de reservas para barberías"* · *"agrega login con Google"* ·
*"investiga la competencia en México"* · *"replantea el modelo de negocio"* · *"¿qué stack me conviene?"* ·
*"esto falla: <pega el error>"* · *"vamos a lanzar"* · *"listo por hoy"*.

## 4. Proyecto nuevo, paso a paso

1. Doble clic en `Nuevo proyecto.cmd` → nombre sin espacios ni tildes (ej. `reservas-barberias`).
   *Por detrás:* crea la carpeta con `docs/`, git, `CLAUDE.md`, la ficha central, y copia *completa el proyecto*.
2. Claude → **Code** → nueva sesión → selector de carpeta → el proyecto.
3. Pega (**Ctrl+V**) *completa el proyecto* — o escribe *pregúntame: <tu idea en una línea>* si no quieres dar contexto.
4. **Fase 1 Esencial:** problema, cliente, valor, modelo de negocio, competencia, éxito. Al cerrar: abogado del diablo.
5. Pide **"investiga el mercado"** (sección 6): competencia, precios, tamaño, oportunidades. Si contradice la idea, **"replantea"**.
6. **Fase 2 Diseño:** usuarios, flujos, tono, dirección visual → `design-system.md`, `voz-y-tono.md`.
7. **Fase 3 Técnico:** **"¿qué stack me conviene?"** (sección 7) → ADR, skills del stack, comandos, plan del MVP en `PLAN.md`.
8. **"crea el repo en GitHub"** (privado).
9. Apruebas el plan → funcionalidad por funcionalidad (sección 8).
10. **"vamos a lanzar"** → checklist completo (sección 9).

Puedes parar en cualquier punto: la próxima sesión te dice dónde quedaste.

## 5. Proyecto que ya tenía, paso a paso

1. Copia la carpeta en `Proyectos César` (o `git clone <url>` dentro de esa carpeta).
2. Doble clic en `Adaptar proyecto.cmd` → número. Si el nombre tiene espacios o tildes, acepta renombrar (**S**).
3. Nueva sesión en esa carpeta → **Ctrl+V** (*adapta este proyecto*).
   *Por detrás:* un subagente lee todo el código; Claude rellena arquitectura, datos, API, diseño y comandos marcados
   *(del código)* y crea los documentos avanzados que aplican.
4. Te pide **confirmar lo deducido** y luego pregunta lo que el código no dice (negocio, usuarios, metas).
5. Recomendado: **"evalúa si este stack escala"** (`elegir-stack` en modo evaluación) y **"investiga el mercado"**.
6. Desde ahí, igual que un proyecto nuevo.

## 6. Investigación, ideas y asesoría

- **"investiga el mercado / la competencia / tendencias en <país>"** → `investigar-mercado`. Te pregunta qué decisión
  quieres tomar, busca con fuentes y deja `docs/investigacion/<fecha>-<tema>.md` con benchmark (competidor × funciones,
  precios, posicionamiento), dolores reales de usuarios con citas, tamaño de mercado con supuestos, 3–5 oportunidades e
  ideas con un experimento de menos de 2 semanas cada una.
- **"replantea / asesórame / ¿voy bien? / quiero pivotar"** → `revisar-estrategia`. Diagnóstico (qué es dato y qué es
  esperanza), 2–4 opciones con riesgo, costo y experimento, y su recomendación. Si decides cambiar: ADR y **cambio en
  cascada** de visión, PRD, roadmap, métricas, proyecciones, funcionalidades (actualizadas, nuevas o descartadas) y plan.
- **"proyecciones"** → modelo financiero con 3 escenarios. **"prepara el pitch"** → números + Pitch Deck Advisor.

## 7. Stack tecnológico

- **"¿qué stack me conviene?"** → `elegir-stack`: pregunta plataformas, escala a 1 y 3 años, tiempo real, sin conexión,
  IA, pagos, multi-empresa, presupuesto y lo que sabes. Compara 2–3 stacks puntuados contra **tus** requisitos, con costo
  en MVP / 10 k / 100 k usuarios, dependencia del proveedor y cómo salir. Recomienda, y con tu "sí" deja ADR,
  `arquitectura.md` (con la sección de escalabilidad), reglas y skills del stack.
- **"quiero usar X"** → lo evalúa honestamente (encaja / encaja con riesgos / no encaja) y solo propone otra cosa con motivo fuerte.
- **"¿esto escala?" / "cambiar de base de datos"** → evalúa, estima el costo de migrar y propone hacerlo por fases (o no).

## 8. Funcionalidades: crear, cambiar, quitar

Tú: *"quiero que el usuario pueda invitar a su equipo"*. Claude (`nueva-funcionalidad`):
1. Lee el contexto y busca si ya había una spec.
2. Spec en `docs/producto/funcionalidades/NNNN-<nombre>.md`: historias, criterios *Dado/Cuando/Entonces*, flujo, los 6 estados
   de cada pantalla, datos y migración, endpoints, permisos, casos borde, seguridad, accesibilidad, analítica.
3. Pequeña → la hace. Mediana/grande → plan en `PLAN.md` y espera **adelante**. Partes independientes → sesiones en paralelo.
4. Construye por fases (datos → API con tests primero → interfaz → pulido), commit por fase.
5. Verifica (tests, `qa-tester`, `ui-reviewer`, `/security-review` si toca login, pagos, permisos, archivos o datos personales).
6. Documenta y te responde en 3 líneas.

**Cambiar:** *"en invitaciones, que expiren a las 48 h"* → actualiza la spec (historial de cambios), revisa el impacto y
construye solo lo que cambia. **Quitar:** *"descarta la funcionalidad de chat"* → spec en `descartada` con motivo; el código
se borra solo si lo apruebas. **Bugs:** *"esto falla: <error>"* → causa raíz, test que falla, arreglo, test pasa.

## 9. Antes de publicar
*"vamos a lanzar"* → `preparar-lanzamiento`: tests, build, `/security-review`, dependencias, QA, interfaz, rendimiento, SEO,
datos y backups, deploy con plan para volver atrás, monitoreo, analítica, legal, landing y correos. Informe ✅ ⚠️ ❌.
Sin ❌ te propone versión y pasos de deploy, y **tú confirmas**. A las 2 semanas, revisión de métricas.

## 10. Skills y plugins nuevos
Las skills nuevas **no entran solas** al flujo: Claude solo ve su nombre y descripción, y con cientos instaladas las
descripciones se recortan. Cada vez que instales algo:
1. Sesión en `mi-config-claude` → **"revisa mis skills"** (`revisar-skills`).
2. Revisa los hooks y scripts de lo nuevo, detecta duplicados, elige la preferida por tarea y te propone qué entra a la tabla
   y qué plugins desactivar. Con tu "sí" actualiza el `CLAUDE.md` raíz y lo sube.

## 11. Proyectos que puedan crecer (ideas)

**Producto y negocio**
- Elige un nicho con dolor caro y frecuente; gánalo antes de ampliar (*beachhead*).
- Precio que crece con el valor: planes por uso, asientos o volumen; plan anual; *add-ons*.
- Crecimiento dentro del producto: invitar al equipo, compartir resultados, plantillas públicas, integraciones.
- Ventajas que se acumulan: datos propios que mejoran el producto, integraciones, comunidad, contenido SEO.
- B2B primero si buscas ingresos estables; B2C solo con un bucle viral o de hábito claro.
- IA como función que ahorra trabajo medible, no como adorno; controla su costo por usuario.
- Mide desde el día 1: activación, retención por cohorte, conversión a pago, CAC y LTV.

**Técnico (decidir el día 1, construir cuando haga falta)**
- Monolito modular (no microservicios); Postgres como fuente de verdad.
- Multi-empresa (`tenant_id` + permisos) desde el inicio si es B2B.
- Trabajos pesados en colas; caché y CDN para lo público; migraciones versionadas.
- Entornos local / preview / producción; CI con tests en cada cambio; feature flags para lanzar por partes.
- Registro de errores, métricas y alertas; backups probados.
- API pensada para terceros si las integraciones serán parte del negocio; textos traducibles si habrá otros países.

## 12. Mi día típico
1. Abro la sesión en el proyecto → leo el estado.
2. Pido una cosa (o *pregúntame: …*). Si es grande, Plan mode.
3. Mientras construye: pienso producto, hablo con usuarios, reviso investigación.
4. Pruebo lo que entregó; corrijo en una frase.
5. `/clear` entre tareas. **Esc** para parar; **Esc Esc** para volver atrás.
6. *"listo por hoy"* → bitácora, siguientes pasos y commit; **push** si quiero.

**Semanal:** `/revisar-boveda` en `segundo-cerebro`. **Mensual:** *"revisa mis skills"* en `mi-config-claude` y
*"revisa el CLAUDE.md y sugiere qué podar"* en cada proyecto activo.
