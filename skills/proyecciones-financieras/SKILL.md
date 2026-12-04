---
name: proyecciones-financieras
description: Construye el modelo financiero de un proyecto o startup de César - supuestos, 3 escenarios mensuales a 24-36 meses (usuarios, clientes, ingresos/MRR, churn, CAC, LTV, margen, gastos, burn, runway, punto de equilibrio), sensibilidad y señales de alerta - en un Excel y una nota en docs/. Úsala cuando diga "proyecciones", "modelo financiero", "cuánto puedo ganar", "cuánto necesito levantar", "runway", "unit economics", "punto de equilibrio" o al preparar un pitch.
---

# Proyecciones financieras

Es un modelo para decidir, no una promesa. Cada número sale de un supuesto escrito y marcado como **dato real** o **estimado**.
No des consejos de inversión personal.

## 1. Contexto
Lee `docs/producto/vision.md` (modelo de negocio, cliente, competencia), `docs/producto/metricas.md` y, si existe,
`docs/gestion/proyecciones.md` (para actualizar en vez de empezar de cero).

## 2. Supuestos (AskUserQuestion, tandas de hasta 3, con opciones y tu recomendación)
- Modelo de ingresos (suscripción, transacción/comisión, pago único, freemium, B2B por asiento) y precios por plan.
- Adquisición: canales, presupuesto mensual, CAC o costo por visita y conversión visita → registro → pago.
- Retención: churn mensual, expansión (upgrades), estacionalidad.
- Costos: variables por cliente (infra, pagos, soporte), fijos (equipo, herramientas, oficina), sueldo propio.
- Caja inicial, inversión prevista y cuándo; moneda; horizonte (24 o 36 meses).
Si César no sabe un dato, propone un rango con referencias de mercado y márcalo como estimado.

## 3. Modelo
Crea `docs/gestion/proyecciones.xlsx` (skill `xlsx` si está; si no, `proyecciones.csv` por escenario) con hojas:
**Supuestos** (todas las entradas, editables) · **Pesimista / Base / Optimista** (mensual, con fórmulas que lean Supuestos) ·
**Resumen**. Filas mínimas: visitas, registros, clientes nuevos, clientes activos, churn, ingresos/MRR, ARR, costo variable,
margen bruto, gasto en adquisición, costos fijos, resultado, caja, runway.
Indicadores: CAC, LTV, LTV/CAC, meses de recuperación del CAC, margen bruto, burn mensual, runway, mes de punto de equilibrio,
caja mínima y cuánto capital haría falta para llegar a equilibrio con 6 meses de colchón.

## 4. Análisis
- Sensibilidad: qué 3 supuestos mueven más el resultado (±20 %).
- Alertas: LTV/CAC < 3 · recuperación del CAC > 12 meses · runway < 6 meses · margen bruto < 60 % en software ·
  churn mensual > 5 % en B2C o > 2 % en B2B.
- Qué probar primero para convertir el supuesto más riesgoso en dato real (experimento de menos de 2 semanas).

## 5. Guardar y responder
`docs/gestion/proyecciones.md`: tabla de supuestos (fuente, real/estimado), resumen de los 3 escenarios, alertas, experimentos.
Enlázala en `00-Inicio.md` y `vision.md#Modelo de negocio`; línea en `Bitacora.md`.
Responde en 3-5 líneas: en el escenario base, cuándo hay equilibrio, cuánta caja hace falta, la mayor alerta y qué validar primero.
Para un pitch, sigue con `board-prep` (y Pitch Deck Advisor si está instalado).
