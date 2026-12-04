# Empezar aquí

Todo pasa en esta carpeta: `C:\Users\HP\Documents\Proyectos César`

Para cada caso hay dos pasos: **1)** doble clic en un archivo y **2)** abrir la carpeta en Claude.

---

## A. Proyecto NUEVO

1. Doble clic en **`Nuevo proyecto.cmd`**.
2. Escribe el nombre **sin espacios ni tildes** (ej.: `tienda-online`) y pulsa Enter.
   → Se crea la carpeta con su cerebro (`docs/`) y se abre sola.
3. Abre la app **Claude** → pestaña **Code** → **nueva sesión**.
4. Antes de escribir, elige la carpeta del proyecto con el **selector de carpeta**
   (junto al cuadro de mensaje) → `Proyectos César\tienda-online`.
5. Escribe: **`tengo una idea: ...`** (cuéntala en 2-3 frases).
   Claude te hace preguntas una por una y llena la visión y los requisitos.
6. Luego: **`haz un plan para el MVP`** → revisas el plan → **`adelante`**.

## B. Proyecto que YA TENÍAS (copiado de otra PC, USB, ZIP o GitHub)

1. **Copia** la carpeta del proyecto dentro de `Proyectos César`.
   - Si su nombre tiene espacios o tildes, **renómbrala** (ej.: `Mi App Vieja` → `mi-app-vieja`).
   - Si viene de GitHub, también vale: abre PowerShell en esta carpeta y usa `git clone <url>`.
2. Doble clic en **`Adaptar proyecto.cmd`** → escribe el **número** del proyecto.
   → Se agregan `docs/` y `CLAUDE.md` **sin tocar tu código**.
3. Abre la app **Claude** → **Code** → **nueva sesión** → elige esa carpeta (igual que en A.4).
4. Escribe: **`adapta este proyecto`**.
   Claude lee el código y rellena la arquitectura, los datos, el roadmap y los riesgos.

---

## Cada día

| Quieres… | Escribe en Claude |
|---|---|
| Seguir trabajando | Abre la sesión **en la carpeta del proyecto** y pide la tarea |
| Cerrar el día | `/registrar-dia` |
| Revisar todos los proyectos | Abre la sesión en `segundo-cerebro` → `/revisar-boveda` |
| Que se cuestione una idea | `cuestiona mi idea: ...` |
| Ver todo de forma visual | Obsidian → `Mapa-General.canvas` o `Tablero.base` |

Si cambiaste el estado de un proyecto, haz doble clic en **`Sincronizar proyectos.cmd`**.

## Reglas de oro

- **Una sesión = una carpeta.** Si abres la sesión en la carpeta del proyecto, Claude lee su `CLAUDE.md` y sus `docs/` solo.
- **Nada de espacios ni tildes** en los nombres de las carpetas de proyectos.
- **No borres** `docs/` ni `CLAUDE.md`: son la memoria del proyecto.
- ¿Algo falla? Copia el mensaje de error completo y pégalo en Claude.
