"""Láminas de referencia para Gemini: la paleta de STYLE.md y un tablero con el arte actual ampliado.

Uso:  python3 art_upgrade/tools/make_refs.py      (desde la raíz del proyecto)
Salida: art_upgrade/reference/palette.png, palette.hex y style_board.png
"""
import os
import re
from PIL import Image, ImageDraw, ImageFont

ROOT = os.path.join(os.path.dirname(__file__), "..", "..")
ART = os.path.join(ROOT, "art_upgrade")
REF = os.path.join(ART, "reference")


def palette_rows():
    """Filas de la paleta: (nombre, [hex...]) leídas de las tablas de STYLE.md."""
    rows = []
    for line in open(os.path.join(ART, "STYLE.md"), encoding="utf-8"):
        cols = re.findall(r"`(#[0-9a-fA-F]{6})`", line)
        if line.startswith("|") and len(cols) >= 4:
            rows.append((line.split("|")[1].strip(), cols))
    return rows


def font(size):
    for p in ("/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf",):
        if os.path.exists(p):
            return ImageFont.truetype(p, size)
    return ImageFont.load_default()


def make_palette():
    rows = palette_rows()
    sw, name_w = 96, 220
    img = Image.new("RGB", (name_w + sw * 5, 64 * len(rows)), "#ffffff")
    d = ImageDraw.Draw(img)
    f = font(16)
    every = []
    for r, (name, cols) in enumerate(rows):
        d.text((8, r * 64 + 22), name, fill="#000000", font=f)
        for i, c in enumerate(cols[:5]):
            x, y = name_w + i * sw, r * 64
            d.rectangle((x, y, x + sw - 1, y + 63), fill=c)
            lum = sum(int(c[k:k + 2], 16) for k in (1, 3, 5)) / 3
            d.text((x + 6, y + 44), c, fill="#000000" if lum > 110 else "#ffffff", font=font(13))
            if c.lower() not in every:
                every.append(c.lower())
    for c in ("#090807", "#fffceb", "#8f7a61", "#3d3342", "#73bfff", "#9e80ff", "#c70f1a", "#bf59ff",
              "#dbdbd6", "#4de652", "#4794ff", "#b852ff", "#ff8c1a", "#170d12"):
        if c not in every:
            every.append(c)
    img.save(os.path.join(REF, "palette.png"))
    with open(os.path.join(REF, "palette.hex"), "w") as out:
        out.write("\n".join(c.lstrip("#") for c in every) + "\n")
    print("palette:", len(rows), "rampas,", len(every), "colores")


def up(path, k):
    im = Image.open(path).convert("RGBA")
    return im.resize((im.width * k, im.height * k), Image.NEAREST)


def make_board():
    board = Image.new("RGB", (1920, 1400), "#202020")
    d = ImageDraw.Draw(board)
    f = font(20)

    def label(x, y, text):
        d.text((x, y), text, fill="#ffffff", font=f)

    # HUD actual (recorte a 1080p = x2)
    hud = Image.open(os.path.join(REF, "screens/ui/hud_console_crop.png")).convert("RGB")
    label(16, 8, "HUD actual (x2)")
    board.paste(hud, (16, 36))
    # marcos del kit x4
    label(1000, 8, "Kit de la interfaz (x4)")
    x = 1000
    for name in ("orb_socket.png", "slot.png", "bar_frame.png", "tube_frame.png"):
        im = up(os.path.join(ROOT, "assets/ui/kit", name), 4 if name != "orb_socket.png" else 2)
        board.paste(im, (x, 36), im)
        x += im.width + 16
    # iconos 48x48 x2 y talentos 16x16 x4
    label(16, 260, "Iconos de objeto 48x48 (x2)")
    x = 16
    for name in sorted(os.listdir(os.path.join(ROOT, "assets/ui/icons"))):
        if name.endswith(".png"):
            im = up(os.path.join(ROOT, "assets/ui/icons", name), 2)
            board.paste(im, (x, 290), im)
            x += 104
    label(16, 400, "Iconos de talento 16x16 (x4)")
    x = 16
    kit = os.path.join(ROOT, "assets/ui/kit/icons")
    for name in sorted(os.listdir(kit)):
        if name.startswith("t_") and name.endswith(".png"):
            im = up(os.path.join(kit, name), 4)
            board.paste(im, (x, 430), im)
            x += 72
    # efectos en el juego y bichos
    label(16, 510, "Efectos en el juego (recortes de los vídeos del Combat Lab)")
    x = 16
    for name, box in (("greatsword_3.4.png", (300, 120, 620, 340)), ("flamethrower_2.2.png", (360, 10, 620, 270)),
                      ("dagger_2.2.png", (290, 40, 530, 300)), ("daggers_3.4.png", (200, 40, 520, 300))):
        p = os.path.join(REF, "fx", name)
        if os.path.exists(p):
            im = Image.open(p).convert("RGB")
            im = im.crop(box)
            board.paste(im, (x, 540))
            x += im.width + 16
    label(16, 830, "Bichos actuales (x2)")
    mobs = Image.open(os.path.join(REF, "screens/mobs/mobs_closeup.png")).convert("RGB")
    board.paste(mobs.resize((660, 420), Image.NEAREST), (16, 860))
    pal = Image.open(os.path.join(REF, "palette.png")).convert("RGB")
    k = min(1.0, 520 / pal.height)
    pal = pal.resize((int(pal.width * k), int(pal.height * k)), Image.NEAREST)
    label(700, 830, "Paleta (STYLE.md §3)")
    board.paste(pal, (700, 860))
    board.save(os.path.join(REF, "style_board.png"))
    print("style_board.png")


if __name__ == "__main__":
    make_palette()
    make_board()
