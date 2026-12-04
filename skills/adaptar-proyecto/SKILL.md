---
name: adaptar-proyecto
description: Adapta un proyecto existente (copiado, clonado o hecho antes) al formato estándar de César - agrega el cerebro docs/, CLAUDE.md y la ficha en el segundo cerebro, analiza a fondo el código para rellenar todo lo que se pueda deducir, y luego hace las preguntas de lo que falta. Úsala cuando digan "adapta este proyecto", "traje un proyecto", "copié un proyecto", "documenta este repo" o al abrir una carpeta de Proyectos César sin docs/00-Inicio.md.
---

# Adaptar proyecto existente

Regla: **no destructivo.** Nunca borres ni sobrescribas nada de César; lo viejo se mueve, no se elimina.

## 1. Estructura
- Si el proyecto no está dentro de `C:\Users\HP\Documents\Proyectos César`, pregunta antes de moverlo.
- Si el nombre de la carpeta tiene espacios o tildes, propón renombrarla (ej.: `mi-app`) y pide permiso.
- Ejecuta: `powershell -ExecutionPolicy Bypass -File "C:\Users\HP\Documents\Proyectos César\mi-config-claude\nuevo-proyecto.ps1" -Nombre <carpeta> -SinGit`
  Solo agrega lo que falta.
- **Si ya tenía `CLAUDE.md`:** consérvalo y fusiónalo con la plantilla (`mi-config-claude\plantilla-proyecto\CLAUDE.md`):
  conserva sus reglas, añade las secciones que falten y déjalo en menos de 150 líneas (el detalle largo pasa a `docs/`).
- **Si ya tenía `README.md`, `.gitignore` u otros docs:** no se tocan; añade al `.gitignore` las líneas de la plantilla que falten.
- **Formato anterior** (`docs/01-Vision.md` … `07-Riesgos.md`): pasa su contenido a los archivos nuevos
  (visión y riesgos → `producto/vision.md`; requisitos → `producto/prd.md`; arquitectura → `tecnico/arquitectura.md`;
  diseño → `diseno/flujos-ux.md`; datos y API → `tecnico/modelo-datos.md` y `tecnico/api.md`; roadmap → `gestion/roadmap.md`)
  y mueve los viejos a `docs/_formato-anterior/`.
- Documentos sueltos del proyecto (notas, specs, PDFs exportados a texto): léelos y aprovecha su contenido.

## 2. Analizar el código (con subagente, para no llenar la conversación)
Lanza un subagente de exploración (Explore, "very thorough") que devuelva solo un resumen con:
- Stack y versiones (package.json, requirements, pyproject, composer, etc.) y gestor de paquetes.
- Comandos reales: instalar, ejecutar, tests, lint, build (scripts, Makefile, README).
- Carpetas principales y su responsabilidad.
- Datos: esquemas, modelos, migraciones → entidades y relaciones.
- Endpoints, rutas, pantallas y navegación.
- Diseño: archivo de tokens o tema (Tailwind, CSS variables), fuentes, librería de componentes, idiomas.
- Integraciones externas y variables de entorno (solo nombres, nunca valores).
- Tests existentes y cobertura aproximada; despliegue (Vercel, Docker, CI).
- Estado: último commit, ramas, TODO/FIXME importantes, partes frágiles o muertas.

## 3. Rellenar lo que el código responde
- `CLAUDE.md`: frase de qué es y stack, **Comandos** en el bloque de código, **Mapa del código**.
- `docs/tecnico/arquitectura.md`: stack con versiones, diagrama Mermaid, componentes, variables de entorno.
- `docs/diseno/flujos-ux.md`: pantallas detectadas y flujo principal.
- Crea los documentos avanzados que ya aplican, con las plantillas de la skill `completar-proyecto`
  (`~/.claude/skills/completar-proyecto/plantillas/`) y siguiendo su tabla "Cuándo / Crea":
  base de datos → `modelo-datos.md`; endpoints → `api.md`; tokens o tema → `design-system.md`; login o pagos → `seguridad.md`;
  configuración de despliegue → `deploy.md`; tests → `.claude/rules/testing.md`; deuda técnica → `gestion/riesgos.md`;
  frontend y backend separados → `CLAUDE.md` en cada carpeta.
- Lo que escribas a partir del código, márcalo *(del código)*. No inventes visión, cliente ni negocio.

## 4. Preparar las preguntas
En `docs/Preguntas.md`:
- Pregunta que el código responde con seguridad (stack, datos, integraciones, despliegue) → marca `[x]` y respuesta *(del código)*.
- Pregunta que el código sugiere pero no confirma → deja la casilla sin marcar y añade `  - Propuesta (del código): …`.
- Dudas encontradas (carpetas que parecen sin uso, funciones a medias, decisiones raras) → sección "Preguntas propias de este proyecto".

## 5. Verificar comandos
Si las dependencias ya están instaladas, corre tests y build para confirmar que los comandos de `CLAUDE.md` funcionan.
Si no lo están, pregunta antes de instalar nada.

## 6. Cerrar y seguir
- `docs/Bitacora.md`: "adaptado al formato estándar". Nota en `docs/decisiones/` si hubo fusión o movimientos.
- `docs/00-Inicio.md`: `descripcion`, `estado` (activo, pausado…), `repositorio` (de `git remote -v`), `completado` y **Estado actual**.
- Ejecuta `C:\Users\HP\Documents\Proyectos César\mi-config-claude\sincronizar-proyectos.ps1`.
- Resume en 5 líneas qué se documentó y el porcentaje, y **sigue de inmediato con la skill `completar-proyecto`**:
  primero confirma en bloque las propuestas del código y luego pregunta lo pendiente, empezando por la fase 1 (negocio).
