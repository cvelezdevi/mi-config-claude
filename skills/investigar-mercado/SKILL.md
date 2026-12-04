---
name: investigar-mercado
description: Investiga el mercado de un proyecto o idea de César con fuentes - tamaño (TAM/SAM/SOM), competidores y benchmark (funciones, precios, posicionamiento, reseñas), tendencias, dolores reales de usuarios, regulación - y devuelve oportunidades e ideas accionables guardadas en docs/. Úsala cuando diga "investiga el mercado", "benchmark", "competencia", "quién más hace esto", "qué tendencias hay", "dame ideas", "cómo lo hacen otros", "precios de la competencia".
---

# Investigar mercado

Nada de inventar cifras: cada dato con fuente (enlace) y fecha; si es una estimación tuya, dilo y explica el cálculo.

## 1. Enfoque (pregunta antes de buscar)
Lee `docs/producto/vision.md` y, si existe, `docs/investigacion/`. Con AskUserQuestion (1 tanda, opciones y tu recomendación):
qué decisión debe ayudar a tomar esta investigación, país/región, segmento (B2B/B2C, tamaño de cliente), competidores que ya conoce.
Si César dijo "no asumas" o "pregúntame", haz 2 tandas antes de buscar.

## 2. Buscar
Usa `anthropic-skills:deep-research` si está (si no, búsquedas web en paralelo y lectura de páginas). Cubre lo que aplique:
- **Tamaño**: TAM/SAM/SOM con método de arriba-abajo y de abajo-arriba.
- **Competidores** (directos, indirectos, sustitutos, "hacerlo a mano"): propuesta, público, funciones clave, precios y planes,
  modelo de negocio, financiación, tracción visible, fortalezas y debilidades.
- **Voz del usuario**: reseñas (G2, Capterra, App Store, Google Play), Reddit, foros; dolores repetidos con citas cortas.
- **Tendencias** y tecnología que cambia el juego; regulación (datos personales, pagos, sector).
Apóyate en `competitors`, `customer-research`, `blue-ocean-strategy` o `marketing:competitive-brief` cuando ayuden.

## 3. Guardar
`docs/investigacion/AAAA-MM-DD-<tema>.md` con: pregunta, resumen en 5 líneas, tabla benchmark (competidor × criterios),
mapa de posicionamiento (2 ejes), dolores con evidencia, tamaño de mercado con supuestos, fuentes.
Enlázalo en `00-Inicio.md` y en `vision.md#Competencia`. Línea en `Bitacora.md`.

## 4. Ideas y recomendación
Cierra con:
- 3–5 **oportunidades** (huecos que nadie cubre bien) con la evidencia que las sostiene.
- **Ideas** concretas de producto o negocio derivadas (funcionalidad, segmento, precio, canal), cada una con un experimento
  de menos de 2 semanas para validarla.
- Qué cambia para el proyecto: si contradice la visión o el plan, dilo claro y ofrece `revisar-estrategia`;
  si sugiere funcionalidades, ofrece crearlas con `nueva-funcionalidad`.
Responde en 5 líneas máximo + el enlace al documento.
