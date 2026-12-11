"""Láminas guía de los lotes de magia (arte v2 con Gemini: rayo, fuego, hielo): celdas con sus puntos de unión, la
silueta del héroe a escala y el esquema de cada escena. Las marcas verdes (#00FF00) son solo guías: los prompts dicen
que no se dibujan.

Uso:  python3 art_upgrade/tools/make_magic_refs.py [captura_de_la_escena.png]
Salida: art_upgrade/reference/{rayo,fuego,hielo}/*.png y reference/upscaled/{lightning,fire}*_x16.png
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


def cell_guide(name, w, h, k, mark, folder):
    """Celda vacía con una marca verde en el punto de anclaje (mark = (x, y) en píxeles del arte)."""
    img, d = cell_canvas(w, h, k)
    px(d, mark[0] - 1, mark[1] - 1, k, size=2)
    os.makedirs(os.path.join(REF, folder), exist_ok=True)
    img.save(os.path.join(REF, folder, name))


def element_guides(shot):
    """Esquemas de dónde va cada efecto en las escenas de fuego y de hielo (misma captura que el rayo)."""
    base = Image.open(shot).convert("RGB")
    hand = (930, 515)
    # fuego: cono de la llamarada, recorrido de la bola, ascuas, horno bajo el héroe, rastro de fuego, explosión
    img = base.copy()
    d = ImageDraw.Draw(img)
    d.polygon([hand, (1180, 440), (1190, 610)], outline=GREEN, width=5)
    d.line([(1000, 470), (1330, 470), (1800, 300)], fill=GREEN, width=5)
    d.ellipse((1770, 270, 1830, 330), outline=GREEN, width=5)
    d.ellipse((1230, 600, 1470, 740), outline=GREEN, width=5)
    d.ellipse((840, 590, 1080, 700), outline=GREEN, width=5)
    for x in range(600, 840, 40):
        d.rectangle((x, 640, x + 20, 660), outline=GREEN, width=4)
    d.rectangle((900, 430, 1010, 650), outline=GREEN, width=3)
    os.makedirs(os.path.join(REF, "fuego"), exist_ok=True)
    img.save(os.path.join(REF, "fuego", "scene_guide.png"))
    # hielo: estalactitas, ventisca, rayo de hielo, enemigo congelado, súbdito de hielo, aura y deslizamiento
    img = base.copy()
    d = ImageDraw.Draw(img)
    for i in range(4):
        y = 495 + i * 12
        d.line([(960 + i * 40, y), (1010 + i * 40, y)], fill=GREEN, width=5)
    d.ellipse((1150, 560, 1530, 780), outline=GREEN, width=5)
    d.line([hand, (1830, 680)], fill=GREEN, width=9)
    d.rectangle((1250, 400, 1370, 610), outline=GREEN, width=4)
    d.rectangle((700, 420, 800, 640), outline=GREEN, width=4)
    d.rectangle((900, 430, 1010, 650), outline=GREEN, width=3)
    d.line([(600, 700), (900, 640)], fill=GREEN, width=5)
    os.makedirs(os.path.join(REF, "hielo"), exist_ok=True)
    img.save(os.path.join(REF, "hielo", "scene_guide.png"))


def icons():
    for name in ("lightning_ball", "lightning_bolt", "fireball", "fire_bolt"):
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
    cell_guide("flame_jet_guide.png", 128, 48, 8, (1, 24), "fuego")  # la mano a la izquierda, a media altura
    cell_guide("eruption_guide.png", 48, 64, 12, (24, 62), "fuego")  # la base de la llama, abajo en el centro
    cell_guide("icicle_guide.png", 32, 12, 24, (31, 6), "hielo")  # la punta, a la derecha a media altura
    if len(sys.argv) > 1:
        scene_guide(sys.argv[1])
        element_guides(sys.argv[1])
    print("láminas de la magia en", REF)
