"""Escribe art_upgrade/compare.html: original | nuevo, a x4, con las tiras animadas en bucle.

Sale una fila por cada entrada que ya tenga resultado en processed/ (lo deja postprocess.py). Si hay capturas del
juego en art_upgrade/shots/ (tests/art_swap_shots.tscn con --shots=art_upgrade/shots), salen arriba lado a lado.
Se abre con el navegador desde el repo (las imágenes van por ruta relativa).

Uso: python3 art_upgrade/tools/build_compare.py
"""
import html
import json
import os

from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
ART = os.path.dirname(HERE)
ROOT = os.path.dirname(ART)
SCALE = 4


def rel(path):
    return os.path.relpath(path, ART).replace(os.sep, "/")


def sprite_html(path, frames=1, scale=SCALE, max_w=480):
    """Imagen a x`scale` (sin suavizar); las tiras se animan en bucle con CSS (steps)."""
    img = Image.open(path)
    w, h = img.size
    fw = w // frames
    k = max(1, min(scale, max_w // max(fw, 1)))
    url = html.escape(rel(path))
    if frames > 1:
        return ('<div class="anim" style="width:%dpx;height:%dpx;background-image:url(\'%s\');'
                'background-size:%dpx %dpx;--end:-%dpx;animation-timing-function:steps(%d)"></div>'
                % (fw * k, h * k, url, w * k, h * k, w * k, frames))
    return '<img src="%s" width="%d" height="%d" alt="">' % (url, w * k, h * k)


def main():
    manifest = json.load(open(os.path.join(ART, "manifest.json")))
    status = json.load(open(os.path.join(ART, "status.json")))
    report_path = os.path.join(ART, "processed", "report.json")
    reports = json.load(open(report_path)) if os.path.exists(report_path) else {}
    rows = []
    for e in manifest:
        new = os.path.join(ART, "processed", e["file"])
        if not os.path.exists(new):
            continue
        post = e["post"]
        frames = post.get("frames", 1) if post.get("mode") != "digits" else 1
        orig_path = os.path.join(ROOT, e["original"])
        if e["original"].endswith(".png") and os.path.exists(orig_path):
            orig = sprite_html(orig_path, scale=SCALE if post.get("mode") != "skin" else 1)
        else:
            orig = '<p class="muted">Antes: %s</p>' % html.escape(e["original"])
        new_html = sprite_html(new, frames, scale=SCALE if post.get("mode") != "skin" else 1)
        rep = reports.get(e["id"], {})
        facts = ", ".join("%s %s" % (k, v) for k, v in rep.items() if k not in ("id", "source"))
        rows.append('<section class="row"><h2>%s · %s <span class="st %s">%s</span></h2>'
                    '<div class="pair"><figure>%s<figcaption>original</figcaption></figure>'
                    '<figure>%s<figcaption>nuevo</figcaption></figure></div><p class="muted">%s</p></section>'
                    % (html.escape(e["id"]), html.escape(e["name"]), html.escape(status.get(e["id"], "")),
                       html.escape(status.get(e["id"], "")), orig, new_html, html.escape(facts)))
    shots = []
    shot_dir = os.path.join(ART, "shots")
    if os.path.isdir(shot_dir):
        for name in sorted(os.listdir(shot_dir)):
            if name.startswith("original_") and os.path.exists(os.path.join(shot_dir, "v2_" + name[9:])):
                shots.append('<div class="pair wide"><figure><img src="shots/%s" alt=""><figcaption>original'
                             '</figcaption></figure><figure><img src="shots/v2_%s" alt=""><figcaption>arte v2'
                             '</figcaption></figure></div>' % (html.escape(name), html.escape(name[9:])))
    page = """<!doctype html><meta charset="utf-8"><title>Arte v2: original y nuevo</title>
<style>
body{margin:0;background:#151413;color:#e9e1d2;font:15px/1.5 system-ui,sans-serif;padding:24px max(4vw,16px)}
h1{color:#cfad66;font-weight:600;margin:0 0 4px}h2{font-size:16px;margin:0 0 10px}
.muted{color:#a99f90;font-size:13px;margin:8px 0 0;overflow-wrap:anywhere}
.row{border-top:1px solid #33302c;padding:18px 0}
.pair{display:flex;flex-wrap:wrap;gap:24px;align-items:flex-end}
.pair figure{margin:0;padding:12px;background-color:#262321;background-image:linear-gradient(45deg,#2f2c29 25%,transparent 25%,transparent 75%,#2f2c29 75%),linear-gradient(45deg,#2f2c29 25%,transparent 25%,transparent 75%,#2f2c29 75%);background-size:16px 16px;background-position:0 0,8px 8px;max-width:100%;overflow:auto}
.wide figure{flex:1 1 420px}.wide img{width:100%;height:auto}
figcaption{color:#a99f90;font-size:12px;margin-top:6px}
img,.anim{image-rendering:pixelated;display:block}
.anim{background-repeat:no-repeat;animation:play .6s infinite}
@keyframes play{from{background-position:0 0}to{background-position:var(--end) 0}}
.st{font-size:12px;padding:2px 6px;border-radius:3px;background:#33302c;margin-left:6px}
.st.aprobado{background:#2f5a24}.st.repetir{background:#7d4527}
</style>
<h1>Arte v2: original y nuevo</h1>
<p class="muted">{COUNT} entradas procesadas. Lo escribe art_upgrade/tools/build_compare.py; en el juego, F9 cambia entre los dos.</p>
{SHOTS}
{ROWS}
"""
    page = page.replace("{COUNT}", str(len(rows))).replace("{ROWS}", "".join(rows)).replace(
        "{SHOTS}", "<h2 style='margin-top:18px'>En el juego</h2>" + "".join(shots) if shots else "")
    open(os.path.join(ART, "compare.html"), "w").write(page)
    print("compare.html: %d entradas, %d capturas" % (len(rows), len(shots)))


if __name__ == "__main__":
    main()
