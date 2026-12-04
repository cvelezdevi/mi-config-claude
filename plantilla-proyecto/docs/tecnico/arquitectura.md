---
tipo: arquitectura
proyecto: {{NOMBRE}}
---
# Arquitectura

## Stack
| Capa | Tecnología y versión | Por qué |
|---|---|---|
| Frontend | | |
| Backend | | |
| Base de datos | | |
| Autenticación | | |
| Hosting | | |

## Diagrama general
```mermaid
flowchart LR
  U[Usuario] --> F[Frontend]
  F --> B[Backend / API]
  B --> D[(Base de datos)]
  B --> X[Servicios externos]
```

## Componentes
| Componente | Responsabilidad | Carpeta |
|---|---|---|
| | | |

## Variables de entorno
Solo los nombres y para qué sirven. Nunca los valores.

## Seguridad
Quién puede entrar, roles y permisos, datos sensibles.
Si hay pagos o datos personales, el detalle va en `seguridad.md`.

## Escalabilidad (cómo crece sin reescribirse)
| Etapa | Usuarios / carga | Qué cambia | Costo mensual estimado |
|---|---|---|---|
| MVP | | | |
| Tracción | | | |
| Escala | | | |

- Decisiones de día 1 que no se pueden posponer (multi-tenant, i18n, eventos de analítica, auth): 
- Cuellos de botella esperados y señal para actuar: 
- Lo que **no** hacemos todavía (y cuándo sí): 
