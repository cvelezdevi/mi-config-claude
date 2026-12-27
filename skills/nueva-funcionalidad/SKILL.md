---
name: nueva-funcionalidad
description: Lleva una funcionalidad de un proyecto de César de la idea a producción verificada - especificación con historias y criterios de aceptación, flujo UX y estados de pantalla, datos y API, plan por fases, construcción con tests, verificación (qa-tester, ui-reviewer, security-review) y documentación. Úsala cuando pida algo nuevo para su app ("agrega...", "quiero que la app...", "haz la pantalla de...", "necesito login / pagos / panel / notificaciones..."), o cuando diga "sigue con la funcionalidad X".
---

# Nueva funcionalidad

César describe lo que quiere con sus palabras. Tú haces de product manager, diseñador UX, desarrollador y QA.
Pregunta solo lo que no puedas deducir del cerebro (`docs/`) ni del código.

## 0. Contexto (sin preguntar)
Lee `docs/00-Inicio.md`, `producto/prd.md`, `diseno/flujos-ux.md`, `tecnico/arquitectura.md` y, si existen,
`diseno/design-system.md`, `tecnico/modelo-datos.md`, `tecnico/api.md`, `tecnico/seguridad.md`, `producto/usuarios.md`.
Busca en `docs/producto/funcionalidades/` si ya hay una spec de esto: si existe, continúa desde su estado.
Si `Preguntas.md` tiene la fase 1 sin responder y la funcionalidad es grande, dilo en 1 línea y ofrece `completar-proyecto` antes.

**Modificar o descartar** una funcionalidad existente: abre su spec, registra el cambio y su motivo en la spec (sección
"Historial de cambios"), revisa el impacto en datos, API, pantallas y otras specs, y sigue los pasos 2–5 solo con lo que cambia.
Descartar: `estado: descartada` con motivo; quita su código solo con aprobación.

**Modo "pregúntame"**: si César lo pide o la petición es muy corta, no rellenes nada por deducción: entrevista primero
(tandas de 3 con opciones), luego resume lo entendido en 5 líneas y espera su "sí" antes de escribir la spec.

## 1. Especificación
Crea `docs/producto/funcionalidades/NNNN-<slug>.md` desde `plantillas/funcionalidad.md` (de esta skill; NNNN correlativo).
Rellena todo lo deducible. Lo que falte, pregúntalo con AskUserQuestion en tandas de hasta 3, con opciones y tu recomendación
primero. Lo típico que falta: para quién es, qué éxito se espera, qué queda fuera de esta versión, reglas de negocio.
Exige en la spec:
- Historias de usuario y **criterios de aceptación** verificables (Dado / Cuando / Entonces).
- Flujo (diagrama mermaid) y **todos los estados** de cada pantalla: vacío, cargando, error, éxito, sin permiso, sin conexión.
- Datos (entidades, campos, índices, migración), API (método, ruta, entrada, salida, errores), permisos.
- Casos borde, seguridad y privacidad, accesibilidad, eventos de analítica, riesgos.
Enlaza la spec en `prd.md` (sección de funcionalidades) y en `00-Inicio.md` si es la funcionalidad en curso.

## 2. Tamaño y plan
- **S** (≤ 3 archivos, sin datos nuevos): muestra el resumen de la spec en 5 líneas y construye.
- **M / L**: plan por fases en `docs/PLAN.md` (casillas, archivos afectados, cómo se verifica cada fase). Espera "adelante".
- **L con partes independientes** (p. ej. backend y frontend separados): propón sesiones en paralelo, una por parte, cada una en su rama.
Si la decisión es difícil de revertir (base de datos, proveedor, autenticación), crea un ADR en `docs/decisiones/`.

## 3. Construir
- Por fases, en el orden del plan: datos → lógica/API → interfaz → pulido.
- Lógica con reglas: test primero (skill `test-driven-development` si está), luego el código.
- Interfaz: sigue `design-system.md`; usa componentes existentes antes de crear nuevos; implementa todos los estados de la spec.
- Al terminar cada fase: marca la casilla en `PLAN.md`, corre los comandos del `CLAUDE.md` y haz commit local (`feat: ...`).

## 4. Verificar (no digas "listo" sin esto)
1. Comandos del `CLAUDE.md`: tests, lint, build.
2. Agente `qa-tester` contra los criterios de aceptación de la spec.
3. Si hay interfaz web: `impeccable detect` sin avisos pendientes. En toda interfaz: agente `ui-reviewer` (y `break-ui` si hay listas, tablas o textos variables).
4. Si toca login, pagos, permisos, subida de archivos o datos personales: `/security-review`.
5. Corrige lo crítico; lo menor va a `docs/gestion/backlog.md` (créalo si no existe).

## 5. Documentar y cerrar
- Agente `documentador`: actualiza `flujos-ux.md`, `modelo-datos.md`, `api.md`, `arquitectura.md` y el `CLAUDE.md` si cambió algo.
- En la spec: `estado: hecha`, fecha y lo que quedó fuera. En `gestion/roadmap.md`: márcala. Línea en `Bitacora.md`.
- Si cambió el % o el estado del proyecto, ejecuta `mi-config-claude\sincronizar-proyectos.ps1`.
- Responde en 3 líneas: qué se hizo, cómo se verificó (con resultado), qué sigue. Ofrece push si hay remoto.
