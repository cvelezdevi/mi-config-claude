---
name: adaptar-proyecto
description: Adapta un proyecto existente (clonado, copiado o hecho antes) al formato estándar de César - agrega docs/, CLAUDE.md y la ficha en el segundo cerebro, y rellena la documentación leyendo el código. Úsala cuando digan "adapta este proyecto", "traje un proyecto", "subí un proyecto existente", "documenta este repo" o al abrir una carpeta de Proyectos César sin docs/00-Inicio.md.
---

# Adaptar proyecto existente

## 1. Estructura (no destructivo)
Ejecuta desde la carpeta de proyectos:
```
powershell -ExecutionPolicy Bypass -File "<Proyectos César>\mi-config-claude\nuevo-proyecto.ps1" -Nombre <carpeta> -SinGit
```
Solo agrega lo que falta; nunca sobrescribe. Si el proyecto ya tenía `CLAUDE.md`, no se toca: añade al final una sección que apunte a `docs/`.
Si el proyecto no está en `Proyectos César`, pregunta antes de moverlo.

## 2. Entender el código sin ensuciar la conversación
Lanza un subagente de exploración (Explore) para que lea el repositorio y devuelva solo un resumen:
stack y versiones, cómo se ejecuta, cómo se prueba, carpetas principales y su responsabilidad,
entidades de datos, endpoints o pantallas, integraciones externas y variables de entorno (solo nombres, nunca valores).

## 3. Rellenar docs/ (solo lo que NO es obvio leyendo el código)
- `03-Arquitectura.md`: stack, diagrama Mermaid de alto nivel, mapa de carpetas → responsabilidad, despliegue.
- `05-Datos-y-API.md`: diagrama de entidades y lista de endpoints o pantallas.
- `00-Inicio.md`: descripción en una frase, `estado`, `area`, `repositorio` y siguientes 3 pasos.
- `07-Riesgos.md`: deuda técnica, partes frágiles, cosas sin tests.
- Visión y requisitos: no los inventes. Marca con `> PENDIENTE: preguntar a César` lo que el código no dice y ofrece usar la skill `interrogar-idea`.

## 4. Cómo verificar
En el `CLAUDE.md` del proyecto, sección **Cómo verificar**, escribe los comandos reales de test, lint y build que encontraste (o "no hay tests" si es el caso).

## 5. Cerrar
- Añade una línea en `docs/Bitacora.md`: "adaptado al formato estándar".
- Ejecuta `mi-config-claude\sincronizar-proyectos.ps1` para actualizar el tablero central.
- Resume a César qué se documentó y qué quedó pendiente de preguntarle.
