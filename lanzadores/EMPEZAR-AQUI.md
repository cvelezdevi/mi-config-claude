# Empezar aquí

Todo pasa en esta carpeta: `C:\Users\HP\Documents\Proyectos César`

Para cada caso hay dos pasos: **1)** doble clic en un archivo y **2)** pegar una frase en Claude.
Claude hace las preguntas; tú solo respondes (con clics en las opciones o escribiendo).

---

## A. Proyecto NUEVO

1. Doble clic en **`Nuevo proyecto.cmd`**.
2. Escribe el nombre **sin espacios ni tildes** (ej.: `tienda-online`) y pulsa Enter.
   → Se crea la carpeta con su cerebro (`docs/`), se abre sola y queda **copiada** la frase *completa el proyecto*.
3. Abre la app **Claude** → pestaña **Code** → **nueva sesión**.
4. Antes de escribir, elige la carpeta con el **selector de carpeta** (junto al cuadro de mensaje) → `Proyectos César\tienda-online`.
5. Pega con **Ctrl + V** y pulsa Enter.
   Claude te pregunta en tandas cortas, por fases: 🟢 esencial → 🎨 diseño → ⚙️ técnico → 🚀 lanzamiento.
   Puedes parar cuando quieras: la próxima vez escribe otra vez *completa el proyecto* y sigue donde quedó.

## B. Proyecto que YA TENÍAS (de otra PC, un USB, un ZIP o GitHub)

1. **Copia** la carpeta del proyecto dentro de `Proyectos César` (o en PowerShell, aquí: `git clone <url>`).
2. Doble clic en **`Adaptar proyecto.cmd`** → escribe el **número** del proyecto.
   - Si el nombre tiene espacios o tildes, te ofrece renombrarla: responde **S**.
   - Se agrega el cerebro **sin tocar tu código** y queda copiada la frase *adapta este proyecto*.
3. Abre **Claude** → **Code** → **nueva sesión** → elige esa carpeta.
4. Pega con **Ctrl + V** y pulsa Enter.
   Claude analiza el código, llena todo lo que puede deducir y luego te pregunta solo lo que falta.

---

## Cada día

Al abrir una sesión en un proyecto, Claude te dice solo en qué va (% completado, fase, tareas abiertas) y qué sigue.
Habla normal: Claude elige las skills y validaciones. El flujo completo, con qué pasa por detrás, está en **`MI-FLUJO.md`**.

| Quieres… | Escribe en Claude (sesión abierta en la carpeta del proyecto) |
|---|---|
| Seguir llenando el cerebro | `completa el proyecto` |
| Ver qué falta | `qué falta del proyecto` |
| Cuestionar una idea | `cuestiona mi idea: ...` |
| Construir algo grande | `haz un plan en docs/PLAN.md para ...` → revisas → `adelante` |
| Que pruebe lo que hizo | `usa qa-tester` |
| Que revise el diseño | `usa ui-reviewer` |
| Que actualice la documentación | `usa documentador` |
| Cerrar el día | `/registrar-dia` |
| Revisar todos los proyectos | Sesión en `segundo-cerebro` → `/revisar-boveda` |

También puedes responder las preguntas **en Obsidian**: abre `docs/Preguntas.md` y escribe debajo de cada una.
Ver todo de forma visual: Obsidian → `docs/Mapa.canvas` (un proyecto) o `segundo-cerebro/Tablero.base` (todos, con su % completado).

Si cambiaste el estado de un proyecto, doble clic en **`Sincronizar proyectos.cmd`**.

## Reglas de oro

- **Una sesión = una carpeta de proyecto.** Así Claude carga solo lo de ese proyecto.
- **Nada de espacios ni tildes** en los nombres de las carpetas.
- **No borres** `docs/` ni `CLAUDE.md`: son la memoria del proyecto.
- ¿Algo falla? Copia el mensaje de error completo y pégalo en Claude.
