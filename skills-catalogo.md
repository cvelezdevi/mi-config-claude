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

### Quitados el 2026-12-26 (en claude.ai → Ajustes → Plugins)
| Plugin | Motivo |
|---|---|
| Figma (Anthropic Directory) | Duplicado; se conserva el de "Anthropic y socios" |
| Small Business | 44 skills de nómina, inventario y contabilidad + ~35 conectores. Reconsiderar si hay tienda Shopify |
| Sales | 36 skills de CRM + ~25 conectores; no hay equipo de ventas |
| Marketing (Anthropic) | Duplica las skills locales de marketing |
| design-superpowers | Se cruza con `impeccable`, `design-system`, Design y design-skills |
| AI Skills (`zizi-skills`) | Repite Superpowers y skills propias |

Pendiente de decidir: **Unity** sigue activo; ningún repositorio lo usa hoy.

### Skills locales (`~/.claude/skills`)
80 en Mac: 13 propias, 27 de diseño y animación, 40 de negocio. Las instala `instalar.ps1` o `mac/instalar.sh`. Ninguna para borrar.
Para webs, `impeccable` es la principal y su revisión es obligatoria (regla 4 de `claude/CLAUDE-raiz.md`).

`10k-websites` (instalada a mano el 2026-12-26 desde un ZIP; no la baja `instalar.sh`): webs con video que avanza con el scroll. Solo texto, sin
scripts ni hooks. Usa Higgsfield (créditos de pago) y Hostinger, y sus enlaces de registro son de afiliado. Solo si César la pide.

## Siguiente revisión
Al instalar algo nuevo o una vez al mes: "revisa mis skills" en una sesión de `mi-config-claude`.
