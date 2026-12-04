# {{NOMBRE}} — instrucciones para Claude

Responde en español. Antes de trabajar en este proyecto, lee `docs/00-Inicio.md`.

## La documentación es el cerebro del proyecto
Toda la información vive en `docs/` (se abre como bóveda de Obsidian):

| Archivo | Contenido |
|---|---|
| `docs/00-Inicio.md` | Resumen, estado actual y siguientes pasos |
| `docs/01-Vision.md` | Problema, cliente, propuesta de valor, modelo de negocio |
| `docs/02-Requisitos.md` | Usuarios, historias, alcance del MVP |
| `docs/03-Arquitectura.md` | Stack, componentes, diagramas, despliegue |
| `docs/04-Diseno-UX-UI.md` | Flujos, pantallas, sistema de diseño |
| `docs/05-Datos-y-API.md` | Entidades, base de datos, endpoints |
| `docs/06-Roadmap.md` | Fases y tareas |
| `docs/07-Riesgos.md` | Riesgos, supuestos y preguntas abiertas |
| `docs/decisiones/` | Una nota por decisión importante (ADR) |
| `docs/Bitacora.md` | Registro de avances por fecha |
| `docs/Mapa.canvas` | Mapa visual del proyecto |

## Reglas
- Si cambias el código de forma importante, actualiza el documento que corresponda.
- Cada decisión de arquitectura, stack o negocio → nueva nota en `docs/decisiones/` (copia `0000-plantilla.md`).
- Al terminar una sesión de trabajo, añade una línea a `docs/Bitacora.md` y actualiza el estado en `docs/00-Inicio.md`.
- Mantén las propiedades (`estado`, `prioridad`, `area`) de `docs/00-Inicio.md` al día: el segundo cerebro central las lee.
- Usa diagramas Mermaid para arquitectura y datos.
- Documenta solo lo que no se deduce leyendo el código (negocio, decisiones, acuerdos). Las reglas generales están en el `CLAUDE.md` de `Proyectos César`.

## Cómo verificar
Comandos que prueban que un cambio funciona. Complétalos en cuanto exista el código:
- Instalar dependencias: 
- Ejecutar en local: 
- Tests: 
- Lint / formato: 
- Build: 

## Reglas propias de este proyecto
Reglas de negocio, convenciones o restricciones que Claude no puede deducir del código.
- 
