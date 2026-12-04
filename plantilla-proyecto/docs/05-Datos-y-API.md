---
tipo: datos
proyecto: {{NOMBRE}}
---
# Datos y API

## 🗃️ Modelo de datos
```mermaid
erDiagram
  USUARIO ||--o{ PEDIDO : hace
  USUARIO {
    string id
    string nombre
    string email
  }
  PEDIDO {
    string id
    date fecha
    float total
  }
```

## 📋 Entidades
| Entidad | Campos clave | Notas |
|---|---|---|
| | | |

## 🔌 Endpoints / API
| Método | Ruta | Qué hace | Auth |
|---|---|---|---|
| GET | | | |

## 🔗 Integraciones externas
| Servicio | Para qué |
|---|---|
| | |
