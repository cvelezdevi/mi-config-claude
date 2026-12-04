# Mi flujo de trabajo con Claude Code

**La idea:** hablas normal ("quiero que los usuarios puedan pagar con tarjeta") y Claude decide qué skills, agentes y
validaciones usar. Tú decides el *qué* y el *por qué*, apruebas planes y pruebas el resultado. Claude hace de equipo:
producto, diseño, desarrollo, QA y documentación. El mapa de "qué pides → qué hace → qué valida" está en el `CLAUDE.md`
de esta carpeta y se carga solo en cada sesión.

---

## 1. Dónde pido cada cosa

| Quiero… | Abro una sesión de Claude Code en… |
|---|---|
| Trabajar en un proyecto (todo: ideas, diseño, código, docs, lanzamiento) | `Proyectos César\<proyecto>` |
| Ver o revisar todos mis proyectos, ideas sueltas, revisión semanal | `Proyectos César\segundo-cerebro` |
| Cambiar cómo trabaja Claude (skills, reglas, plantilla, instalador) | `Proyectos César\mi-config-claude` |

**Una sesión = una carpeta = una tarea.** Al cambiar de tarea grande escribe `/clear` (la memoria está en `docs/`, no se pierde).

## 2. Qué es automático y qué haces tú

| Momento | Automático (Claude) | Tú |
|---|---|---|
| Abres una sesión en un proyecto | Te dice el estado: % del cerebro, fase, tareas abiertas, siguiente paso | Leer y decir qué quieres |
| Pides algo | Elige skills/agentes, pregunta solo lo que falta, con opciones | Responder con clics |
| Tarea mediana o grande | Escribe el plan en `docs/PLAN.md` y espera | Revisar y decir **adelante** (o corregir) |
| Construye | Tests, commits locales por fase, verifica (qa-tester, ui-reviewer, security-review) | Probar tú mismo lo importante |
| Termina algo | Actualiza `docs/` (agente documentador), bitácora y ficha central | — |
| Cierras el día | Con "listo por hoy": bitácora, siguientes pasos, commit | Decir **listo por hoy**; pedir **push** si quieres subirlo |
| Cada semana | — | Sesión en `segundo-cerebro` → `/revisar-boveda` (10 min) |
| Proyecto nuevo o traído | — | Doble clic en el `.cmd` y pegar la frase (ver 3 y 4) |
| Publicar en producción, borrar datos, pagos reales | Prepara todo y **pregunta** | Confirmar |

Lo único que **sí o sí** haces a mano: crear/adaptar con doble clic, abrir la sesión en la carpeta correcta, aprobar planes,
confirmar acciones irreversibles y la revisión semanal.

## 3. Proyecto nuevo (15–30 min la primera vez)

1. Doble clic en `Nuevo proyecto.cmd` → nombre sin espacios ni tildes.
   *Por detrás:* crea la carpeta con su cerebro `docs/`, git, `CLAUDE.md`, la ficha en el segundo cerebro, y copia *completa el proyecto*.
2. Claude → Code → nueva sesión → selector de carpeta → el proyecto → **Ctrl+V** → Enter.
3. **Fase 1 Esencial** (problema, cliente, propuesta de valor, modelo de negocio, competencia, éxito).
   Al cerrar: abogado del diablo con la objeción más fuerte y cómo probarla en menos de una hora. Decides seguir o no.
4. **Fase 2 Diseño**: usuarios, flujos, tono, dirección visual → crea `design-system.md` y `voz-y-tono.md`.
5. **Fase 3 Técnico**: Claude propone stack (ADR), instala buenas prácticas de ese stack, pone los comandos reales y arma
   el plan del MVP en `PLAN.md`, una spec por funcionalidad.
6. (Recomendado) "crea el repo en GitHub" — necesita `gh` instalado (`winget install GitHub.cli`, una vez).
7. Apruebas el plan → se construye funcionalidad por funcionalidad (sección 6).
8. **Fase 4 Lanzamiento**: "vamos a lanzar" → checklist completo (sección 7).

Puedes parar cuando quieras: la próxima sesión te dice dónde quedaste.

## 4. Proyecto que ya tenía

1. Copia la carpeta en `Proyectos César` (o `git clone`). Doble clic en `Adaptar proyecto.cmd` → número.
2. Nueva sesión en esa carpeta → **Ctrl+V** (*adapta este proyecto*).
   *Por detrás:* un subagente lee todo el código; Claude rellena arquitectura, datos, API, diseño y comandos marcados
   *(del código)*, crea los documentos avanzados que aplican y te pide **confirmar lo deducido** antes de preguntarte el resto
   (empezando por el negocio, que el código no cuenta).
3. Desde ahí, igual que un proyecto nuevo.

## 5. El ciclo de una startup (qué pasa en cada etapa)

| Etapa | Lo que dices | Claude usa | Queda en `docs/` | Para pasar a la siguiente |
|---|---|---|---|---|
| Descubrir | "tengo una idea…", "¿vale la pena?" | interrogar-idea, devil-advocate, mom-test, jobs-to-be-done | `producto/vision.md` | Problema real y cliente concreto; 5+ conversaciones con clientes |
| Definir | "completa el proyecto" | completar-proyecto, lean-startup, pricing | `prd.md`, `metricas.md`, `proyecciones.md` | MVP mínimo que prueba el supuesto más riesgoso |
| Diseñar | "diseñemos la app", "flujo de registro" | ui-ux-pro-max, impeccable, frontend-design, Figma | `flujos-ux.md`, `design-system.md`, `voz-y-tono.md` | Flujos principales con todos sus estados |
| Arquitectura | "elige el stack", "modelo de datos" | ADR, find-skills, feature-dev | `arquitectura.md`, `modelo-datos.md`, `api.md`, `seguridad.md` | Stack decidido y comandos funcionando |
| Construir | "agrega X", "arregla Y" | nueva-funcionalidad, Superpowers (TDD, depuración), qa-tester, ui-reviewer | `funcionalidades/`, `PLAN.md`, `CHANGELOG.md` | Criterios de aceptación verificados |
| Lanzar | "vamos a lanzar" | preparar-lanzamiento, /security-review, launch, landing-page-mastery, emails | `lanzamiento-<fecha>.md`, `deploy.md` | Sin bloqueadores ❌ |
| Medir y aprender | "¿cómo vamos?", "por qué no convierte" | lean-analytics, cro, onboarding, customer-research, postmortem | `metricas.md`, `Bitacora.md`, ADRs | Decidir: seguir, cambiar o parar |
| Inversión | "proyecciones", "pitch" | proyecciones-financieras, board-prep, Pitch Deck Advisor | `proyecciones.xlsx/.md` | Números coherentes y defendibles |

## 6. Ciclo de una funcionalidad (lo que más harás)

Tú: *"quiero que el usuario pueda invitar a su equipo por correo"*. Claude (skill `nueva-funcionalidad`):

1. **Lee el contexto** (PRD, flujos, arquitectura, design system) y busca si ya había spec.
2. **Spec** en `docs/producto/funcionalidades/0003-invitar-equipo.md`: historias, criterios *Dado/Cuando/Entonces*, diagrama
   de flujo, estados de cada pantalla (vacío, cargando, error, éxito, sin permiso, sin conexión), tablas y migración, endpoints
   con errores y permisos, casos borde, seguridad, accesibilidad y eventos de analítica. Te pregunta solo 2–3 cosas.
3. **Tamaño:** pequeña → la hace; mediana/grande → plan en `PLAN.md` y espera tu **adelante**; si tiene partes independientes,
   te propone sesiones en paralelo en ramas separadas.
4. **Construye** por fases: datos → lógica/API (tests primero) → interfaz → pulido. Commit local por fase.
5. **Verifica:** tests + lint + build, `qa-tester` contra los criterios, `ui-reviewer` en la interfaz, `/security-review` si toca
   login, pagos, permisos, archivos o datos personales. Lo menor va al backlog.
6. **Documenta:** `documentador` actualiza flujos, datos, API y arquitectura; spec en `hecha`; bitácora y roadmap.
7. Te responde en 3 líneas: qué hizo, cómo lo verificó, qué sigue. **Tú lo pruebas** y pides push.

Bugs: "esto falla: <pega el error>" → reproduce, causa raíz, test que falla, arreglo, test pasa; si fue una trampa sutil la
anota en "Trampas conocidas" del `CLAUDE.md` para que no se repita.

## 7. Antes de publicar

"vamos a lanzar" → `preparar-lanzamiento` corre tests, build, `/security-review`, auditoría de dependencias, QA de todas las
funcionalidades, revisión de interfaz, rendimiento y SEO, y revisa datos, backups, deploy con **plan para volver atrás**,
monitoreo de errores, analítica, legal (privacidad, términos), landing y correos. Deja un informe con ✅ ⚠️ ❌.
Sin ❌ te propone versión y pasos de deploy, y **tú confirmas**. A las 2 semanas agenda una revisión de métricas.

## 8. Cómo cambio la información

- **Pidiéndoselo a Claude** (lo normal): "cambia el precio a 15 USD", "el cliente ideal ahora son clínicas". Actualiza
  todos los documentos afectados y, si es una decisión importante, crea un ADR con el porqué.
- **En Obsidian**: abre `docs/` del proyecto como bóveda y edita a mano (por ejemplo, responder `Preguntas.md`).
  La siguiente sesión Claude lo lee. Al cambiar `estado`, haz doble clic en `Sincronizar proyectos.cmd`.
- **Nunca** pongas contraseñas o claves en `docs/`: van en `.env` del proyecto.
- Si Claude se equivoca en algo que ya sabía: díselo; si es de los que se repiten, pídele "agrégalo a Trampas conocidas".

## 9. Mi día típico

1. Abro la sesión en el proyecto → leo el estado (2 líneas).
2. Le digo lo que quiero hacer hoy (una cosa a la vez). Si es grande: **Shift+Tab** hasta *Plan mode* para que solo
   investigue y proponga; apruebo; vuelvo a modo normal.
3. Mientras construye, pienso producto, diseño o hablo con usuarios. Respondo sus preguntas con clics.
4. Pruebo lo que entregó. Si algo no me gusta, lo digo en una frase.
5. Entre tareas distintas: `/clear`. Si una sesión se desvía: **Esc** para pararla; **Esc Esc** para volver a un punto anterior.
6. Al final: **listo por hoy** → bitácora, siguientes pasos y commit. Pido **push** si quiero subirlo.

**Cada semana:** `/revisar-boveda` en `segundo-cerebro`. **Cada mes:** "revisa el CLAUDE.md y sugiere qué podar" y,
tras 2–3 semanas de uso, decidir qué skills poco usadas quitar (cada una ocupa algo de contexto).

## 10. Conectores útiles
Figma (ya está) · navegador integrado (lo usa `qa-tester`) · GitHub (`gh`, issues y PRs) · base de datos (p. ej. Supabase)
cuando el proyecto la tenga · Obsidian (plugin activo).
