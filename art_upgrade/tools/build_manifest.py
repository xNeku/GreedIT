"""Escribe art_upgrade/manifest.md y manifest.json a partir de manifest_data.py.

El estado de cada entrada vive en art_upgrade/status.json ({"A1": "pendiente", ...}); este script añade las entradas
nuevas como "pendiente" y nunca pisa un estado que ya esté. Comprueba también que existan las imágenes de referencia
(las de incoming/ son resultados de Gemini: anclas y fotogramas clave que se generan antes).

Uso: python3 art_upgrade/tools/build_manifest.py
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ART = os.path.dirname(HERE)
ROOT = os.path.dirname(ART)
sys.path.insert(0, HERE)
import manifest_data as data  # noqa: E402

BATCHES = {0: "Lote 0: anclas de estilo (primero; el resto las usa de referencia)", 1: "Lote 1: HUD",
           2: "Lote 2: partículas (sprites sueltos en grises)", 3: "Lote 3: efectos grandes (tiras y calcos)",
           4: "Lote 4: números de daño", 5: "Lote 5: dagas", 6: "Lote 6: el resto de bichos",
           7: "Lote 7: magia de rayo (primero R00; cómo se monta cada pieza: RAYO.md)",
           8: "Lote 8: magia de fuego (primero F00; FUEGO.md)", 9: "Lote 9: magia de hielo (primero G00; HIELO.md)"}


def ref_path(ref):
    """Ruta real de una referencia: dentro de art_upgrade/ o del proyecto."""
    return os.path.join(ART, ref) if not ref.startswith(("assets/", "src/")) else os.path.join(ROOT, ref)


def main():
    status_path = os.path.join(ART, "status.json")
    status = json.load(open(status_path)) if os.path.exists(status_path) else {}
    for e in data.ENTRIES:
        status.setdefault(e["id"], "pendiente")
    json.dump(status, open(status_path, "w"), indent=1, ensure_ascii=False)

    missing = []
    for e in data.ENTRIES:
        for r in e["refs"]:
            if not r.startswith("incoming/") and not os.path.exists(ref_path(r)):
                missing.append("%s: %s" % (e["id"], r))
    if missing:
        print("FALTAN REFERENCIAS:\n  " + "\n  ".join(missing))
        sys.exit(1)

    out = []
    w = out.append
    w("# Manifest de generación (arte v2)\n")
    w("Lo genera `tools/build_manifest.py` desde `tools/manifest_data.py`: **no lo edites a mano** (cambia los "
      "datos y vuelve a ejecutarlo). Los estados viven en `status.json`. Instrucciones para Gemini: `GEMINI.md`.\n")
    w("Rutas de las referencias: relativas a `art_upgrade/`, salvo las que empiezan por `assets/` (raíz del "
      "proyecto). Las de `incoming/` son resultados anteriores de Gemini (anclas y fotogramas clave).\n")
    counts = {}
    for e in data.ENTRIES:
        counts[status[e["id"]]] = counts.get(status[e["id"]], 0) + 1
    w("**Estado:** " + " · ".join("%s %d" % (s, counts.get(s, 0)) for s in data.STATES)
      + " · total %d\n" % len(data.ENTRIES))
    w("## Resumen\n")
    w("| Id | Archivo que deja Gemini en `incoming/` | Qué es | Lote | Estado |")
    w("|---|---|---|---|---|")
    for e in data.ENTRIES:
        w("| %s | `%s` | %s | %d | %s |" % (e["id"], e["file"], e["name"], e["batch"], status[e["id"]]))
    w("")
    w("## Cómo se piden las imágenes (límites del modelo)\n")
    w("- **Lienzo grande y píxeles gordos**: cada prompt dice la rejilla del dibujo (p. ej. 32x32) y el tamaño de "
      "cada bloque; el postproceso lo reduce al tamaño exacto. Nunca se pide el tamaño final.")
    w("- **Fondo plano magenta `#FF00FF`** en todo lo que lleva transparencia: se quita con llave de color.")
    w("- **Partículas = sprites sueltos en 5 grises** (`#323232 #646464 #969696 #c8c8c8 #fafafa`): el shader de "
      "partículas los recolorea con la rampa de cada efecto (fuego, rayo, oro, veneno...). Un dibujo, todos los "
      "colores; el movimiento lo siguen haciendo las CPUParticles3D.")
    w("- **Efectos grandes = fotograma clave primero** y luego la tira (2x2 o 3x2) con el clave adjunto: así los "
      "fotogramas salen coherentes.")
    w("- **Calcos de suelo** (grietas, ondas, runas) vistos desde arriba: el juego los tumba en el suelo.")
    w("- **Estelas y fantasmas** siguen siendo código; solo se pide una textura de trazo.")
    w("- **Bichos**: se repinta la textura de cada modelo 3D (Fantasy Races) sin mover las islas del UV.\n")

    for batch in sorted(BATCHES):
        w("## " + BATCHES[batch] + "\n")
        for e in [x for x in data.ENTRIES if x["batch"] == batch]:
            w("### %s · `%s` · %s%s\n" % (e["id"], e["file"], e["name"], " (ANCLA)" if e.get("anchor") else ""))
            w("- **Estado:** %s" % status[e["id"]])
            w("- **Original:** `%s`" % e["original"])
            w("- **Va a:** `assets_v2/%s`" % e["dest"] if not e["dest"].startswith("(") else "- **Va a:** "
              + e["dest"])
            w("- **Pedir:** %s" % e["ask"])
            post = e["post"]
            if "size" in post:
                extra = ""
                if "grid" in post:
                    extra = "; rejilla %dx%d de %d fotogramas de %dx%d → tira horizontal" % (
                        post["grid"][0], post["grid"][1], post["frames"], post["frame"][0], post["frame"][1])
                w("- **Postproceso:** %dx%d, modo `%s`%s" % (post["size"][0], post["size"][1], post["mode"], extra))
            if e.get("why"):
                w("- **Por qué así:** %s" % e["why"])
            w("- **Adjuntar:** " + ", ".join("`%s`" % r for r in e["refs"]))
            w("\n**Prompt:**\n")
            w("```text\n%s\n```\n" % e["prompt"])
            w("**Criterios de aceptación:**\n")
            for a in e["accept"]:
                w("- [ ] " + a)
            w("")
    open(os.path.join(ART, "manifest.md"), "w").write("\n".join(out))
    json.dump([dict(e, status=status[e["id"]]) for e in data.ENTRIES], open(os.path.join(ART, "manifest.json"), "w"),
              indent=1, ensure_ascii=False)
    print("manifest.md: %d entradas (%s)" % (len(data.ENTRIES), ", ".join("%s %d" % kv for kv in counts.items())))


if __name__ == "__main__":
    main()
