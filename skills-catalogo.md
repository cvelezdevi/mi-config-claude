# Catálogo de skills y plugins

Lo mantiene la skill `revisar-skills`. Las preferidas por tarea están en `claude/CLAUDE-raiz.md` ("Preferidas cuando hay varias").
Criterio: oficial de Anthropic o del proveedor del stack > propia > comunidad con mantenimiento > el resto.

## Revisión 2026-12-04

### Plugins activos (se conservan)
| Plugin | Editor | Hooks / conectores | Uso en el flujo |
|---|---|---|---|
| Superpowers | obra (partner) | Hook SessionStart | Depurar, TDD, planes, verificación |
| Vercel | Vercel (partner) | Hooks SessionStart, PostToolUse, SessionEnd + conector | Deploy, React/Next, IA (`ai-sdk`), CDN, colas, flags |
| Supabase | Supabase (partner) | Conector remoto con escritura (SQL, migraciones) | Postgres y buenas prácticas; solo lectura sin confirmar |
| Figma (Knowledge Work, repo figma/mcp-server-guide) | Figma | Conector Figma | Figma → código, leer diseños |
| Design | Anthropic | Conectores (Figma, Linear, Notion…, piden login) | Alternativa de design system e investigación |
| design-skills (10 UX) | — | — | Investigación UX, journey maps, estrategia |
| Data | Anthropic | Conectores (BigQuery, Amplitude, Hex…, piden login) | Métricas, SQL, dashboards |
| feature-dev, code-review, commit-commands, security-review, frontend-design, claude-code-setup | Anthropic | security-review avisa al editar | Núcleo del flujo |
| Pitch Deck Advisor | — | — | Pitch |
| devil-advocate | — | Agente `advocate` | Decisiones caras |
| obsidian | — | — | Bóvedas |
| hzblj-skills | Jan Blazej (comunidad, sin repo público) | 8 agentes, sin hooks | React, Next, Tailwind, RN, GSAP, Reanimated; su estructura solo si el proyecto la adopta |
| mattpocock-skills | Matt Pocock | Ficha sin detalle de componentes; sin hooks visibles en sesión | Alternativas: `grilling`, `tdd`, `diagnosing-bugs`, `domain-modeling` |
| ui-design-review (UXKIN) | comunidad, sin repo público | Conector remoto uxkin | Alternativa de revisión de UI, solo si se pide |

### Recomendados para desactivar (en claude.ai → Configuración → Plugins)
| Plugin | Motivo |
|---|---|
| Figma (Anthropic Directory, editor comunitario, sin repo) | Duplicado exacto de las 17 skills del Figma oficial |
| Small Business | 44 skills de nómina, inventario, contabilidad + ~35 conectores (Gmail con envío y borrado, Shopify, pagos); no aplica |
| Sales | 36 skills de CRM y pipeline + ~25 conectores; no hay equipo de ventas |
| Marketing (Anthropic) | Duplica las skills locales de marketing (`seo-audit`, `copywriting`, `competitors`, `emails`) |
| design-superpowers | Comunidad sin repo; se cruza con `design-system`, `impeccable`, Design y design-skills |
| zizi-skills | Comunidad sin repo; repite Superpowers y skills propias |
| Unity | Solo si no hay juegos en Unity |

### Skills locales (`~/.claude/skills`)
Propias de `mi-config-claude` y paquetes instalados por `instalar.ps1` (diseño, animación, negocio). Ninguna para borrar.

## Siguiente revisión
Al instalar algo nuevo o una vez al mes: "revisa mis skills" en una sesión de `mi-config-claude`.
