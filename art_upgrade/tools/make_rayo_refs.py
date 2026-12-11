"""Láminas guía del lote Rayo (arte v2 con Gemini): celdas con sus puntos de unión, la silueta del héroe a escala y
el esquema de la escena. Las marcas verdes (#00FF00) son solo guías: los prompts dicen que no se dibujan.

Uso:  python3 art_upgrade/tools/make_rayo_refs.py [captura_de_la_escena.png]
Salida: art_upgrade/reference/rayo/*.png y reference/upscaled/lightning_*_x16.png
"""
import os
import sys

from PIL import Image, ImageDraw

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..")
REF = os.path.join(ROOT, "art_upgrade", "reference")
OUT = os.path.join(REF, "rayo")
MAGENTA = (255, 0, 255)
GREEN = (0, 255, 0)
DARK_GREEN = (0, 120, 0)


def cell_canvas(w, h, k, cols=1, rows=1):
    img = Image.new("RGB", (w * cols * k, h * rows * k), MAGENTA)
    d = ImageDraw.Draw(img)
    for r in range(rows):
        for c in range(cols):
            x0, y0 = c * w * k, r * h * k
            d.rectangle((x0, y0, x0 + w * k - 1, y0 + h * k - 1), outline=GREEN, width=max(1, k // 4))
    return img, d


def px(d, x, y, k, color=GREEN, size=1):
    d.rectangle((x * k, y * k, (x + size) * k - 1, (y + size) * k - 1), fill=color)


def bolt_tile_guide():
    """Una celda de 128x24 con la entrada y la salida del rayo en la fila del centro, y tres seguidas debajo."""
    k = 8
    top, d = cell_canvas(128, 24, k)
    for x in (0, 127):
        px(d, x, 11, k, size=1)
        px(d, x, 12, k, size=1)
    for x in range(4, 124, 4):  # línea del centro punteada: por donde va el rayo de media
        px(d, x, 12, k, DARK_GREEN)
    row, d2 = cell_canvas(128, 24, 3, cols=3)
    for c in range(3):
        for x in (0, 127):
            px(d2, c * 128 + x, 12, 3, size=1)
    img = Image.new("RGB", (max(top.width, row.width), top.height + row.height + 48), MAGENTA)
    img.paste(top, (0, 0))
    img.paste(row, (0, top.height + 48))
    img.save(os.path.join(OUT, "bolt_tile_guide.png"))


def strike_guide():
    """Celda de 48x192 del rayo que cae del cielo: punto de impacto abajo en el centro."""
    k = 5
    img, d = cell_canvas(48, 192, k)
    for y in range(4, 186, 6):
        px(d, 24, y, k, DARK_GREEN)
    px(d, 22, 186, k, size=4)  # punto de impacto en el suelo
    img.save(os.path.join(OUT, "strike_guide.png"))


def hero(d, ox, oy, k, color):
    """Silueta sencilla del héroe a escala del juego (unos 64 px de alto y 24 de ancho), pies en oy."""
    parts = [
        (-3, -64, 3, -56),  # cabeza
        (-6, -55, 6, -34),  # torso
        (-9, -53, -6, -36), (6, -53, 9, -36),  # brazos
        (-6, -34, -1, -1), (1, -34, 6, -1),  # piernas
    ]
    for x0, y0, x1, y1 in parts:
        d.rectangle(((ox + x0) * k, (oy + y0) * k, (ox + x1) * k - 1, (oy + y1) * k - 1), fill=color)


def aura_guide():
    """Celda de 48x84 de las auras del cuerpo: el personaje de pie, con los pies a 2 px del fondo."""
    k = 8
    img, d = cell_canvas(48, 84, k)
    hero(d, 24, 82, k, DARK_GREEN)
    img.save(os.path.join(OUT, "aura_guide.png"))


def scene_guide(shot):
    """La escena del juego (base del concepto R00) y la misma con el esquema de dónde va cada efecto."""
    base = Image.open(shot).convert("RGB")
    base.save(os.path.join(OUT, "scene_base.png"))
    img = base.copy()
    d = ImageDraw.Draw(img)
    w = 5
    hand = (930, 515)
    chain = [hand, (1150, 520), (1330, 470), (1340, 680)]
    d.line(chain, fill=GREEN, width=w)
    for x, y in chain[1:]:
        d.ellipse((x - 14, y - 14, x + 14, y + 14), outline=GREEN, width=w)
    d.line([(1830, 0), (1830, 700)], fill=GREEN, width=w)  # rayo del cielo sobre el elfo de la derecha
    d.ellipse((1150, 580, 1530, 770), outline=GREEN, width=w)  # círculo de Wang en el suelo (visto en el juego)
    d.rectangle((900, 430, 1010, 650), outline=GREEN, width=3)  # aura del héroe
    img.save(os.path.join(OUT, "scene_guide.png"))


def icons():
    for name in ("lightning_ball", "lightning_bolt"):
        im = Image.open(os.path.join(ROOT, "assets", "ui", "icons", name + ".png")).convert("RGBA")
        bg = Image.new("RGBA", im.size, MAGENTA + (255,))
        bg.alpha_composite(im)
        bg.resize((im.width * 16, im.height * 16), Image.NEAREST).convert("RGB").save(
            os.path.join(REF, "upscaled", name + "_x16.png"))


if __name__ == "__main__":
    os.makedirs(OUT, exist_ok=True)
    bolt_tile_guide()
    strike_guide()
    aura_guide()
    icons()
    if len(sys.argv) > 1:
        scene_guide(sys.argv[1])
    print("láminas del rayo en", OUT)
