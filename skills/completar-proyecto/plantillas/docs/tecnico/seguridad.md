---
tipo: seguridad
proyecto: {{NOMBRE}}
---
# Seguridad y privacidad

## Datos sensibles
| Dato | Dónde se guarda | Quién lo ve | Cifrado |
|---|---|---|---|
| | | | |

## Autenticación y permisos
Cómo se inicia sesión, cómo se comprueban los permisos en el servidor (nunca solo en la interfaz).

## Pagos
Proveedor, qué datos de tarjeta NO se guardan nunca, y cómo se verifican los webhooks.

## Ley y cumplimiento
Ley de datos aplicable, consentimiento, aviso de privacidad, borrado de datos a petición.

## Lista de control antes de publicar
- [ ] Ningún secreto en el código ni en git
- [ ] Entradas validadas en el servidor
- [ ] Permisos comprobados en cada endpoint
- [ ] Copias de seguridad de la base de datos
- [ ] Dependencias sin vulnerabilidades conocidas
