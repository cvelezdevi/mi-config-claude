#!/usr/bin/env python3
"""Version para Mac de los scripts .ps1 de este repositorio (mismas funciones y opciones).

Lo llaman los .sh de esta carpeta y los .command de doble clic. Solo usa la libreria
estandar y funciona con el Python 3.9 que trae macOS. No hace falta PowerShell.
"""
import argparse
import json
import re
import shutil
import subprocess
import sys
import tempfile
import unicodedata
from concurrent.futures import ThreadPoolExecutor
from datetime import date
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
RAIZ = REPO.parent
BOVEDA = RAIZ / "segundo-cerebro"
CLAUDE = Path.home() / ".claude"
SISTEMA = ("segundo-cerebro", "mi-config-claude")
NOMBRE_VALIDO = re.compile(r"[A-Za-z0-9][A-Za-z0-9._-]*")
RAIZ_WINDOWS = r"C:\Users\HP\Documents\Proyectos César"


def leer(ruta):
    return ruta.read_text(encoding="utf-8")


def escribir(ruta, texto):
    ruta.parent.mkdir(parents=True, exist_ok=True)
    ruta.write_text(texto, encoding="utf-8")


def carpetas():
    return sorted(d for d in RAIZ.iterdir() if d.is_dir() and not d.name.startswith("."))


# --- Propiedades (frontmatter) ---------------------------------------------------
def propiedades(texto):
    m = re.match(r"---\r?\n(.*?)\r?\n---", texto, re.S)
    pares = re.findall(r"^([A-Za-z_]+):[ \t]*(.*)$", m.group(1), re.M) if m else []
    return {k: re.sub(r'^"(.*)"$', r'\1', v.strip()) for k, v in pares}


def poner_propiedad(texto, clave, valor):
    m = re.match(r"---\r?\n(.*?)\r?\n---", texto, re.S)
    if not m:
        return texto
    linea = f"{clave}: {valor}"
    bloque, n = re.subn(rf"^{clave}[ \t]*:.*$", lambda _: linea, m.group(1), flags=re.M)
    if not n:
        bloque = linea + "\n" + bloque
    return texto[: m.start(1)] + bloque + texto[m.end(1):]


# --- Registro en el segundo cerebro ----------------------------------------------
def registrar(nombre, area="desarrollo"):
    """Crea o actualiza la ficha: 'creada', 'actualizada' o 'sin cambios'."""
    if not BOVEDA.is_dir():
        sys.exit(f"No encuentro el segundo cerebro en {BOVEDA}")
    carpeta = RAIZ / nombre
    inicio = carpeta / "docs/00-Inicio.md"
    ficha = BOVEDA / "01-Proyectos" / nombre / f"{nombre}.md"
    datos = propiedades(leer(inicio)) if inicio.exists() else {}

    if ficha.exists():
        antes = texto = leer(ficha)
        for k in ("estado", "prioridad", "area", "descripcion", "actualizado", "repositorio", "completado"):
            if datos.get(k):
                texto = poner_propiedad(texto, k, datos[k])
        # La ficha puede venir de Windows: la ruta debe ser la de esta computadora
        texto = poner_propiedad(texto, "ruta", f'"{carpeta}"')
        if texto == antes:
            return "sin cambios"
        escribir(ficha, texto)
        return "actualizada"

    hoy = date.today().isoformat()
    descripcion = datos.get("descripcion") or f"Proyecto en {nombre}"
    if inicio.exists():
        abrir = f"- Cerebro del proyecto: [docs/00-Inicio.md]({inicio.as_uri()}) (abre `docs` como boveda en Obsidian)"
    else:
        abrir = f"- Este proyecto aun no tiene `docs/`. Ejecuta `mac/nuevo-proyecto.sh {nombre}` para agregarle la estructura."
    escribir(ficha, f"""---
tipo: proyecto
estado: {datos.get('estado') or 'activo'}
prioridad: {datos.get('prioridad') or 'media'}
area: {datos.get('area') or area}
descripcion: {descripcion}
inicio: {hoy}
actualizado: {hoy}
ruta: "{carpeta}"
repositorio: {datos.get('repositorio', '')}
completado: {datos.get('completado', '')}
tags: [proyecto]
---
# {nombre}

> {descripcion}

## Abrir
- Carpeta: [{nombre}]({carpeta.as_uri()})
{abrir}

## Relacionado
- Ideas y decisiones que conecten con este proyecto.

## Bitacora (resumen)
- {hoy}: registrado en el segundo cerebro
""")
    enlazar_en_inicio(nombre)
    agregar_al_mapa(nombre)
    return "creada"


def enlazar_en_inicio(nombre):
    pagina = BOVEDA / "00-Inicio.md"
    if not pagina.exists():
        return
    lineas = leer(pagina).split("\n")
    enlace = f"- [[01-Proyectos/{nombre}/{nombre}|{nombre}]]"
    if enlace in lineas:
        return
    previos = [i for i, l in enumerate(lineas) if l.startswith("- [[01-Proyectos/")]
    lineas.insert(previos[-1] + 1 if previos else len(lineas), enlace)
    escribir(pagina, "\n".join(lineas))


def agregar_al_mapa(nombre):
    """Tarjeta en el mapa general, dentro del grupo de proyectos (rejilla de 3 filas)."""
    mapa = BOVEDA / "Mapa-General.canvas"
    if not mapa.exists():
        return
    canvas = json.loads(leer(mapa))
    nodos = canvas["nodes"]
    grupo = next((n for n in nodos if n["id"] == "g-proyectos"), None)
    rel = f"01-Proyectos/{nombre}/{nombre}.md"
    if not grupo or any(n.get("file") == rel for n in nodos):
        return
    col, fila = divmod(sum(n.get("file", "").startswith("01-Proyectos/") for n in nodos), 3)
    nodos.append({"id": f"p-{nombre}", "type": "file", "file": rel,
                  "x": grupo["x"] + 30 + 530 * col, "y": grupo["y"] + 50 + 250 * fila,
                  "width": 500, "height": 220})
    grupo["width"] = max(grupo["width"], 560 + 530 * col)
    # Un elemento por linea, para que los cambios se lean bien en git
    partes = []
    for clave, valor in canvas.items():
        if isinstance(valor, list):
            filas = ",\n".join("    " + json.dumps(v, ensure_ascii=False) for v in valor)
            partes.append(f'  "{clave}": [\n{filas}\n  ]')
        else:
            partes.append(f'  "{clave}": {json.dumps(valor, ensure_ascii=False)}')
    escribir(mapa, "{\n" + ",\n".join(partes) + "\n}\n")


# --- Comandos ----------------------------------------------------------------------
def crear(nombre, area="desarrollo", sin_git=False):
    if not NOMBRE_VALIDO.fullmatch(nombre):
        sys.exit("Usa un nombre sin espacios ni tildes, por ejemplo: mi-app, tienda-online, juego2")
    if nombre in SISTEMA:
        sys.exit(f"{nombre} es una carpeta del sistema. Elige otro nombre.")
    if not BOVEDA.is_dir():
        sys.exit(f"No encuentro el segundo cerebro en {BOVEDA}")
    plantilla, destino = REPO / "plantilla-proyecto", RAIZ / nombre
    existia = destino.exists()
    creados = omitidos = 0
    for f in sorted(plantilla.rglob("*")):
        if not f.is_file() or f.name == ".DS_Store":
            continue
        rel = f.relative_to(plantilla)
        if (destino / rel).exists():
            omitidos += 1
            continue
        texto = leer(f)
        for marca, valor in (("NOMBRE", nombre), ("FECHA", date.today().isoformat()), ("RUTA", str(destino))):
            texto = texto.replace("{{" + marca + "}}", valor)
        if not existia and rel.as_posix() == "docs/00-Inicio.md":
            texto = poner_propiedad(texto, "area", area)
        escribir(destino / rel, texto)
        creados += 1
    if not existia and not sin_git:
        subprocess.run(["git", "init", "-q", "-b", "main", str(destino)], check=True)
    ficha = registrar(nombre, area)
    print(f"\n{'Proyecto existente' if existia else 'Proyecto creado'}: {destino}")
    print(f"  Archivos de la plantilla agregados: {creados} (ya existian: {omitidos})")
    print(f"  Ficha en el segundo cerebro: {ficha}\n")
    print("Siguiente paso: abre la carpeta en Claude y escribe 'completa el proyecto' (o 'adapta este proyecto' si ya tenia codigo).")
    print(f"Para verlo visualmente: en Obsidian, 'Open folder as vault' -> {destino}/docs")
    return destino


def abrir_y_copiar(destino, frase):
    subprocess.run(["pbcopy"], input=frase.encode())
    subprocess.run(["open", str(destino)])
    print("\n AHORA:\n  1. Abre la app Claude > pestana Code > nueva sesion.")
    print(f"  2. Elige la carpeta: {destino}")
    print(f"  3. Pega con Cmd+V (ya copie '{frase}') y pulsa Enter.")


def cmd_nuevo(a):
    nombre = a.nombre or a.Nombre
    if nombre:
        crear(nombre, a.Area, a.SinGit)
        return
    print("\n CREAR PROYECTO NUEVO\n Escribe el nombre sin espacios ni tildes. Ejemplos: mi-app, tienda-online\n")
    nombre = input("Nombre del proyecto: ").strip()
    if nombre:
        abrir_y_copiar(crear(nombre, a.Area, a.SinGit), "completa el proyecto")


def cmd_adaptar(_):
    pendientes = [d for d in carpetas() if d.name not in SISTEMA + ("starter-pack",)
                  and not (d / "docs/00-Inicio.md").exists()]
    print("\n ADAPTAR UN PROYECTO QUE YA TENIAS")
    if not pendientes:
        print(f" No hay carpetas por adaptar. Copia tu proyecto en:\n {RAIZ}\n y vuelve a hacer doble clic.")
        return
    for i, d in enumerate(pendientes, 1):
        print(f"  {i}. {d.name}")
    n = input("\n Escribe el numero del proyecto: ").strip()
    if not re.fullmatch(r"[0-9]+", n) or not 1 <= int(n) <= len(pendientes):
        sys.exit(" Numero no valido.")
    p = pendientes[int(n) - 1]
    if not NOMBRE_VALIDO.fullmatch(p.name):
        plano = unicodedata.normalize("NFD", p.name).encode("ascii", "ignore").decode().lower()
        sugerido = re.sub(r"[^a-z0-9._-]+", "-", plano).strip("-._") or "proyecto"
        print(f"\n El nombre '{p.name}' tiene espacios, tildes u otros simbolos.")
        if not input(f" Renombrar la carpeta a '{sugerido}'? (S/N): ").strip().lower().startswith("s"):
            sys.exit(" Renombrala a mano (sin espacios ni tildes) y vuelve a hacer doble clic.")
        if (RAIZ / sugerido).exists():
            sys.exit(f" Ya existe una carpeta '{sugerido}'. Renombrala a mano.")
        p = p.rename(RAIZ / sugerido)
    abrir_y_copiar(crear(p.name, sin_git=True), "adapta este proyecto")
    print("     Claude analiza el codigo, llena lo que pueda y te pregunta el resto.")


def cmd_sincronizar(_):
    sin_docs = []
    print(f"{'Proyecto':<30} {'Ficha':<13} Docs")
    for d in carpetas():
        docs = (d / "docs/00-Inicio.md").exists()
        print(f"{d.name:<30} {registrar(d.name):<13} {'si' if docs else 'no'}")
        if not docs and d.name not in SISTEMA:
            sin_docs.append(d.name)
    if sin_docs:
        print(f"\nSin docs/: {', '.join(sin_docs)}")
        print("Para darles el formato: doble clic en 'Adaptar proyecto.command' de la carpeta de proyectos.")


def cmd_juego(a):
    nombre = a.nombre or a.Nombre
    if not nombre or not NOMBRE_VALIDO.fullmatch(nombre):
        sys.exit("Escribe un nombre sin espacios ni tildes: nuevo-juego.sh mi-juego")
    destino = RAIZ / nombre
    if destino.exists():
        sys.exit(f"Ya existe {destino}. Elige otro nombre.")
    if subprocess.run(["git", "clone", "https://github.com/Donchitos/Claude-Code-Game-Studios.git", str(destino)]).returncode:
        sys.exit("No se pudo clonar la plantilla.")
    # Desvincula la plantilla original para que el juego sea un proyecto tuyo
    subprocess.run(["git", "-C", str(destino), "remote", "rename", "origin", "plantilla"], check=True)
    print(f"Ficha en el segundo cerebro: {registrar(nombre, 'juegos')}\nListo: {destino}")
    print("Abre esa carpeta en Claude y escribe /start o /prototype con tu idea.")


# --- Instalador ----------------------------------------------------------------------
def a_mac(texto):
    """Convierte las rutas y comandos de Windows de una instruccion a los de esta Mac."""
    raiz = unicodedata.normalize("NFC", str(RAIZ))
    texto = re.sub(r"powershell (?:-NoProfile )?-ExecutionPolicy Bypass -File ", "", texto)
    texto = texto.replace(RAIZ_WINDOWS, raiz)
    texto = re.sub(r"(?:Proyectos César|mi-config-claude|segundo-cerebro)(?:\\[^\s\\`\"|]+)+",
                   lambda m: m.group(0).replace("\\", "/"), texto)
    texto = re.sub(r"mi-config-claude/([\w-]+)\.ps1", r"mi-config-claude/mac/\1.sh", texto)
    texto = texto.replace("estado-proyecto.ps1", "estado-proyecto.py")
    texto = re.sub(r"([\w-]+)\.ps1", r"\1.sh", texto)
    texto = re.sub(r"\.cmd\b", ".command", texto)
    texto = re.sub(r"\bCtrl( ?\+ ?)", r"Cmd\1", texto)
    return texto.replace("PowerShell", "Terminal")


def copiar_convertido(origen, destino):
    nuevo = a_mac(leer(origen))
    if destino.exists() and leer(destino) != nuevo:
        shutil.copy2(destino, f"{destino}.bak")
        print(f"  copia de seguridad: {destino}.bak")
    escribir(destino, nuevo)
    print(f"  {destino}")


def reemplazar_carpeta(origen, destino):
    if destino.is_symlink():
        destino.unlink()
    elif destino.exists():
        shutil.rmtree(destino)
    shutil.copytree(origen, destino, ignore=shutil.ignore_patterns(".DS_Store"))


def instalar_hook():
    destino = CLAUDE / "hooks/estado-proyecto.py"
    escribir(destino, leer(REPO / "mac/estado-proyecto.py"))
    ruta = CLAUDE / "settings.json"
    crudo = leer(ruta) if ruta.exists() else ""
    if "estado-proyecto.py" in crudo:
        print(f"  ya configurado en {ruta}")
        return
    try:
        ajustes = json.loads(crudo or "{}")
        ajustes.setdefault("hooks", {}).setdefault("SessionStart", []).append({"hooks": [{
            "type": "command", "command": f'/usr/bin/python3 "{destino}"', "timeout": 15}]})
    except (ValueError, AttributeError):
        print("  settings.json no tiene el formato esperado: no se toca.")
        return
    if crudo:
        shutil.copy2(ruta, f"{ruta}.bak")
    escribir(ruta, json.dumps(ajustes, ensure_ascii=False, indent=2) + "\n")
    print(f"  hook SessionStart agregado a {ruta}")


# Skills de terceros fijadas a un commit revisado: (repositorio, commit, carpeta, skills).
# "origen:destino" instala la skill con otro nombre de carpeta.
# Para actualizar una: revisa los cambios en GitHub (scripts y hooks) y cambia su commit.
TERCEROS = [
    # Negocio: misma lista y commits que instalar.ps1
    ("coreyhaines31/marketingskills", "68882ca594fc09dccb6385118df4b06ded66a26e", "skills",
     "copywriting copy-editing cro pricing launch marketing-plan customer-research competitors seo-audit ai-seo "
     "onboarding signup offers emails product-marketing marketing-psychology content-strategy"),
    ("wondelai/skills", "436074a61568d7805e94607bdedec4a73784a6da", ".",
     "mom-test jobs-to-be-done lean-startup hundred-million-offers storybrand-messaging obviously-awesome "
     "crossing-the-chasm hooked-ux continuous-discovery blue-ocean-strategy lean-analytics monetizing-innovation "
     "design-sprint one-page-marketing inspired-product made-to-stick"),
    ("alexdcd/Mafia-Claude-Skills", "1d6b20b07ee07c38e91263ba56aab019801dcbb2", "skills", "landing-page-mastery"),
    ("alirezarezvani/claude-skills", "40b19f35dbeb989f87fae219f700cbc7af635a61", "c-level-advisor/executive-mentor/skills",
     "executive-mentor challenge stress-test hard-call board-prep postmortem"),
    # Diseno: revisadas el 2026-12-26. impeccable descarga su motor (SHA-256 fijado) al primer uso;
    # taste-skill trae un hook Stop que solo actua si hay una pagina en construccion.
    ("pbakaus/impeccable", "6e7765487e0753ba4ac7fd9cd8af6b6086e7d78a", ".claude/skills", "impeccable"),
    ("nextlevelbuilder/ui-ux-pro-max-skill", "6ee57c6a2942d0ab868b022229f5a20c306e9f9a", ".claude/skills",
     "ui-ux-pro-max design banner-design ui-styling brand slides design-system"),
    ("Leonxlnx/taste-skill", "033b4aa63209158a6a8dd90c8a20bc2e782efbca", "skills",
     "taste-skill:design-taste-frontend taste-copywriting"),
    ("emilkowalski/skills", "3ee2f065beba5b627beba0217d79d17b9c2a8423", "skills",
     "animate-expo emil-design-eng pick-ui-library fix-layout-shift improve-animations mobile-native ui-research "
     "ask-emil prototype write-swift ask-sonner apple-design break-ui gestures learn-taste choreograph "
     "animation-vocabulary"),
]



def descargar(tmp, repo, sha):
    d = Path(tmp) / repo.replace("/", "_")
    pasos = (["init", "-q", str(d)],
             ["-C", str(d), "fetch", "-q", "--depth", "1", f"https://github.com/{repo}.git", sha],
             ["-C", str(d), "checkout", "-q", "FETCH_HEAD"])
    return d if all(subprocess.run(["git", *p]).returncode == 0 for p in pasos) else None


def instalar_terceros():
    print("=== Skills de negocio y diseno ===")
    fallos = []
    with tempfile.TemporaryDirectory() as tmp, ThreadPoolExecutor(4) as hilos:
        carpetas_repo = hilos.map(lambda r: descargar(tmp, r[0], r[1]), TERCEROS)
        for (repo, _, base, nombres), d in zip(TERCEROS, carpetas_repo):
            if not d:
                fallos.append(repo)
                continue
            for n in nombres.split():
                origen, _, destino = n.partition(":")
                if (d / base / origen / "SKILL.md").exists():
                    reemplazar_carpeta(d / base / origen, CLAUDE / "skills" / (destino or origen))
                else:
                    fallos.append(f"{repo}: {origen}")
            print(f"  {repo}: {len(nombres.split())} skills")
    if fallos:
        sys.exit("No se pudieron instalar: " + ", ".join(fallos))


def cmd_instalar(a):
    print("=== Mis skills y agentes ===")
    for s in sorted((REPO / "skills").iterdir()):
        if s.is_dir():
            destino = CLAUDE / "skills" / s.name
            reemplazar_carpeta(s, destino)
            for md in destino.rglob("*.md"):
                escribir(md, a_mac(leer(md)))
            print(f"  {s.name}")
    for f in sorted((REPO / "agentes").glob("*.md")):
        copiar_convertido(f, CLAUDE / "agents" / f.name)
    print("=== Instrucciones y accesos de doble clic ===")
    copiar_convertido(REPO / "claude/CLAUDE-global.md", CLAUDE / "CLAUDE.md")
    copiar_convertido(REPO / "claude/CLAUDE-raiz.md", RAIZ / "CLAUDE.md")
    for f in sorted((REPO / "lanzadores").glob("*.md")):
        copiar_convertido(f, RAIZ / f.name)
    for f in sorted((REPO / "mac/lanzadores").glob("*.command")):
        shutil.copy2(f, RAIZ / f.name)
        (RAIZ / f.name).chmod(0o755)
        print(f"  {RAIZ / f.name}")
    print("=== Aviso de estado al abrir un proyecto ===")
    instalar_hook()
    if not a.SoloPropias:
        instalar_terceros()
    print("Listo. Cierra y vuelve a abrir Claude para que cargue las skills.")


def main():
    p = argparse.ArgumentParser(description="Proyectos y segundo cerebro (Mac)")
    sub = p.add_subparsers(dest="comando", required=True)
    for nombre, funcion in (("nuevo", cmd_nuevo), ("juego", cmd_juego)):
        s = sub.add_parser(nombre)
        s.add_argument("nombre", nargs="?")
        s.add_argument("-Nombre", "--nombre", dest="Nombre")
        if nombre == "nuevo":
            s.add_argument("-Area", "--area", dest="Area", default="desarrollo")
            s.add_argument("-SinGit", "--sin-git", dest="SinGit", action="store_true")
        s.set_defaults(funcion=funcion)
    sub.add_parser("adaptar").set_defaults(funcion=cmd_adaptar)
    sub.add_parser("sincronizar").set_defaults(funcion=cmd_sincronizar)
    s = sub.add_parser("instalar")
    s.add_argument("-SoloPropias", "--solo-propias", dest="SoloPropias", action="store_true")
    s.set_defaults(funcion=cmd_instalar)
    a = p.parse_args()
    a.funcion(a)


if __name__ == "__main__":
    main()
