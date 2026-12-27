"""Hook SessionStart de Claude Code (version Mac de hooks/estado-proyecto.ps1).

Lee el cwd de la sesion (JSON por stdin) y, si es un proyecto de "Proyectos César",
imprime un resumen corto de su cerebro (docs/). Lo impreso entra como contexto.
Si no es un proyecto no imprime nada. Nunca falla.
"""
import json
import re
import sys
import unicodedata
from datetime import date
from pathlib import Path

EXCLUIDAS = ("segundo-cerebro", "mi-config-claude", "starter-pack")


def leer(ruta):
    return ruta.read_text(encoding="utf-8") if ruta.exists() else ""


def es_raiz(carpeta):
    # macOS puede guardar la tilde como un caracter o como dos
    return unicodedata.normalize("NFC", carpeta.name) == "Proyectos César"


def estado(cwd):
    cadena = [cwd, *cwd.parents]
    raiz = next((i for i, d in enumerate(cadena) if es_raiz(d)), None)
    candidatas = cadena if raiz is None else cadena[:raiz]
    proyecto = next((d for d in candidatas if (d / "docs/00-Inicio.md").exists()), None)
    if not proyecto:
        if not raiz or cadena[raiz - 1].name in EXCLUIDAS:
            return
        hija = cadena[raiz - 1]
        if (hija / "docs/01-Vision.md").exists():
            print(f"[Estado del proyecto] '{hija.name}' usa el formato anterior del cerebro (docs/01-Vision.md...).")
        else:
            print(f"[Estado del proyecto] '{hija.name}' no tiene cerebro (falta docs/00-Inicio.md).")
        print("En tu primera respuesta de la sesion, avisalo en 1 linea y ofrece usar la skill adaptar-proyecto ('adapta este proyecto').")
        return
    if proyecto.name in EXCLUIDAS:
        return

    docs = proyecto / "docs"
    inicio = leer(docs / "00-Inicio.md")
    m = re.match(r"---\r?\n(.*?)\r?\n---", inicio, re.S)
    fm = {k: re.sub(r'^"(.*)"$', r'\1', v.strip()) for k, v in
          re.findall(r"^\s*([A-Za-z_]+)[ \t]*:[ \t]*(.*)$", m.group(1) if m else "", re.M)}

    total = hechas = propuestas = pendientes = 0
    fase = actual = None
    for linea in leer(docs / "Preguntas.md").splitlines():
        titulo = re.match(r"##\s+(.*)$", linea)
        if titulo:
            fase = re.sub(r"^[\W\d_]+", "", titulo.group(1))
            continue
        pregunta = re.match(r"\s*- \[([ xX])\] \*\*P\d+", linea)
        if pregunta:
            total += 1
            if pregunta.group(1) != " ":
                hechas += 1
            elif actual in (None, fase):
                actual = fase
                pendientes += 1
        propuestas += "Propuesta (del c" in linea
    pct = round(100 * hechas / total) if total else fm.get("completado") or 0
    abiertas = len(re.findall(r"^\s*- \[ \]", leer(docs / "PLAN.md"), re.M))
    seccion = re.search(r"\n##[^\n]*Siguientes[^\n]*\n(.*?)(?=\n## |\Z)", inicio, re.S)
    pasos = re.findall(r"^[ \t]*(?:- \[ \]|\d+\.)[ \t]+(\S.*)$", seccion.group(1), re.M) if seccion else []

    print(f"[Estado del proyecto '{fm.get('nombre') or proyecto.name}'] estado: {fm.get('estado') or '?'} | "
          f"cerebro: {pct} % ({hechas}/{total} preguntas)")
    if actual:
        print(f"- Fase actual: {actual} ({pendientes} preguntas pendientes)")
    elif total:
        print("- Todas las preguntas respondidas.")
    if propuestas:
        print(f"- {propuestas} propuestas deducidas del codigo esperan confirmacion.")
    if abiertas:
        print(f"- docs/PLAN.md: {abiertas} tareas abiertas.")
    if pasos:
        print("- Siguientes pasos: " + " / ".join(p.strip() for p in pasos[:3]))
    try:
        dias = (date.today() - date.fromisoformat(fm.get("actualizado", ""))).days
        if dias > 14:
            print(f"- Sin actualizar hace {dias} dias.")
    except ValueError:
        pass
    print("En tu primera respuesta de la sesion, muestra este estado en 1-2 lineas y sugiere el siguiente paso "
          "(p. ej. 'completa el proyecto' si hay preguntas pendientes de la fase actual, o 'sigue con docs/PLAN.md' si hay tareas abiertas).")


try:
    sys.stdout.reconfigure(encoding="utf-8")
    estado(Path(json.load(sys.stdin).get("cwd") or Path.cwd()))
except Exception:
    pass
