---
name: elegir-stack
description: Recomienda o evalúa el stack tecnológico de un proyecto de César con sustento - requisitos, 2-3 opciones comparadas, costos al crecer, camino de escalabilidad, riesgos y dependencia de proveedor - y deja la decisión en un ADR, arquitectura.md y las skills del stack instaladas. Úsala cuando diga "qué stack uso", "elige la tecnología", "¿Next o …?", "¿Supabase o Firebase?", "quiero usar X", "¿esto escala?", "cambiar de base de datos / framework", o al cerrar la fase 3 de Preguntas.md.
---

# Elegir stack

Elige lo aburrido y probado salvo que una necesidad concreta justifique otra cosa. César trabaja solo: pesa mucho la
productividad de una persona, servicios gestionados y poco mantenimiento. Si César pide una tecnología concreta, evalúala
igual con honestidad (encaja / encaja con riesgos / no encaja) y propone alternativa solo si hay un motivo fuerte.

## 1. Requisitos (pregunta solo lo que el cerebro no diga)
Lee `vision.md`, `prd.md`, `flujos-ux.md`, `producto/funcionalidades/`. Con AskUserQuestion (tandas de 3, opciones):
- Plataformas: web, app móvil (iOS/Android), escritorio, API para terceros.
- Escala esperada a 1 y 3 años (usuarios activos, datos, picos); ¿B2B con varias empresas (multi-tenant)?
- Tiempo real, modo sin conexión, IA, pagos/suscripciones, archivos grandes, búsqueda, notificaciones.
- Cumplimiento y región de datos; presupuesto mensual de infraestructura; qué lenguajes ya domina o quiere aprender.

## 2. Opciones
2–3 stacks completos (frontend, backend, base de datos, auth, archivos, pagos, hosting, correo, analítica, errores).
Tabla de comparación puntuada 1–5 contra **sus** requisitos: velocidad para construir solo, escalabilidad, costo en
MVP / 10 k / 100 k usuarios, ecosistema y documentación, compatibilidad con IA y con las skills instaladas, dependencia
de proveedor y cómo salir, seguridad incluida. Cita fuentes oficiales para límites y precios (con fecha).

Punto de partida razonable para la mayoría de SaaS web (ajústalo a los requisitos, no lo impongas):
Next.js + TypeScript + Tailwind · Postgres gestionado (p. ej. Supabase, con seguridad por filas) · auth gestionada ·
Stripe · Vercel · Sentry · analítica de producto. Móvil: Expo (React Native) compartiendo tipos y lógica.

## 3. Diseñar para crecer (día 1, aunque el MVP sea pequeño)
Monolito modular antes que microservicios · Postgres como fuente de verdad · `tenant_id` y permisos desde el inicio si es B2B ·
tareas pesadas en colas o trabajos de fondo · caché y CDN para lo público · migraciones versionadas · variables por entorno
(local, preview, producción) · CI con tests en cada cambio · registro de errores y métricas · feature flags para lanzar
gradualmente · textos listos para traducir si habrá otros países · eventos de analítica definidos con la spec.
Rellena la sección "Escalabilidad" de `arquitectura.md` con las etapas y la señal para cada salto.

## 4. Decidir y dejar listo
Con el "sí" de César:
- ADR `docs/decisiones/NNNN-stack.md` (requisitos, opciones, puntuación, decisión, consecuencias, cómo revertir).
- `tecnico/arquitectura.md` (tabla de stack con versiones y porqué, diagrama), `deploy.md` si ya aplica.
- Skills y reglas del stack: revisa las instaladas (p. ej. `supabase:*`, `vercel:*`, `hzblj-skills:nextjs-routing`,
  `hzblj-skills:tailwind`); si faltan, busca con `find-skills` y propone 1–3 revisando sus scripts.
  Crea `.claude/rules/convenciones.md` con `paths:` y los comandos reales en el `CLAUDE.md` del proyecto.
- Si el proyecto ya tiene código en otro stack: estima el costo de migrar y propone hacerlo por fases (o no hacerlo).
Responde en 3 líneas: stack elegido, por qué, primer paso.
