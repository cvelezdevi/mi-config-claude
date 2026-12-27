---
name: preparar-lanzamiento
description: Revisa que un proyecto de César esté listo para publicarse (beta, primera versión o una versión importante) con un checklist de producto, seguridad, datos, deploy, observabilidad, analítica, rendimiento, accesibilidad, legal, SEO y marketing; ejecuta las verificaciones automáticas y deja un informe con bloqueadores. Úsala cuando diga "vamos a lanzar", "publicar", "subir a producción", "beta", "está listo para usuarios?", o al cerrar la fase 4 de Preguntas.md.
---

# Preparar lanzamiento

Nunca despliegues a producción ni cambies DNS, pagos o datos reales sin confirmación explícita de César.

## 1. Contexto
Lee `docs/00-Inicio.md`, `producto/prd.md`, `producto/funcionalidades/`, `tecnico/deploy.md`, `tecnico/seguridad.md`,
`producto/metricas.md` y `gestion/backlog.md` (los que existan). Los que falten y apliquen, créalos desde las plantillas
de `completar-proyecto`.

## 2. Verificaciones automáticas (hazlas tú)
- Comandos del `CLAUDE.md`: tests, lint, build de producción.
- `/security-review` sobre el código. Busca secretos en git (`git log -p | Select-String` de claves típicas) y que `.env` esté ignorado.
- Dependencias: `npm audit --omit=dev` (o el equivalente del stack).
- Agente `qa-tester`: criterios de aceptación de todas las specs con `estado: hecha` y el flujo principal de punta a punta.
- Si es web, `/impeccable audit`; agente `ui-reviewer` en las pantallas principales; rendimiento y saltos de diseño con Lighthouse o `fix-layout-shift` si es web.
- Si es web pública: `seo-audit` (y `ai-seo` si importa aparecer en respuestas de IA).

## 3. Checklist (cada punto: ✅ listo · ⚠️ riesgo aceptable · ❌ bloquea)
| Área | Qué comprobar |
|---|---|
| Producto | Criterios del PRD cumplidos; flujo principal sin errores; textos finales; estados vacíos y de error |
| Seguridad | Sin secretos en el repo; `.env.example`; autorización en servidor; validación de entradas; límites de uso; HTTPS; cabeceras |
| Datos | Migraciones probadas; copias de seguridad y cómo restaurar; datos de prueba fuera de producción |
| Deploy | `deploy.md` con pasos, variables y **cómo volver atrás**; dominio; entorno de staging si existe |
| Observabilidad | Registro de errores (p. ej. Sentry), logs, aviso si se cae |
| Analítica | Eventos de `metricas.md` funcionando; métrica norte definida |
| Accesibilidad | Teclado, contraste, etiquetas, móvil |
| Legal | Política de privacidad, términos, cookies si aplica, datos personales (dónde y cuánto tiempo) |
| Marketing | Landing (`landing-page-mastery`, `copywriting`), correos de bienvenida (`emails`), plan de lanzamiento (`launch`) |
| Soporte | Cómo te contactan los usuarios; cómo reportan errores |

## 4. Informe
Guarda `docs/gestion/lanzamiento-AAAA-MM-DD.md` con el checklist, los resultados de cada verificación y primero los ❌.
Si no hay ❌: propone versión (`CHANGELOG.md`, etiqueta git `vX.Y.Z`) y los pasos de deploy para que César confirme.
Después del lanzamiento: crea en `PLAN.md` una revisión a las 2 semanas (métricas vs objetivo, `postmortem` si salió mal).
Actualiza `estado:` en `00-Inicio.md` (p. ej. `lanzado`), `Bitacora.md` y ejecuta `sincronizar-proyectos.ps1`.
Responde en 3 líneas: listo o no, bloqueadores, siguiente paso.
