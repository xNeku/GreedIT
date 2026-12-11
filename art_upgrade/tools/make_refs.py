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
    label(16, 830, "Bichos actuales: orcos y elfos de Fantasy Races")
    mobs = Image.open(os.path.join(REF, "screens/mobs/mobs_closeup.png")).convert("RGB")
    board.paste(mobs.resize((612, 420), Image.NEAREST), (16, 860))
    pal = Image.open(os.path.join(REF, "palette.png")).convert("RGB")
    k = min(1.0, 520 / pal.height)
    pal = pal.resize((int(pal.width * k), int(pal.height * k)), Image.NEAREST)
    label(700, 830, "Paleta (STYLE.md §3)")
    board.paste(pal, (700, 860))
    board.save(os.path.join(REF, "style_board.png"))
    print("style_board.png")


# Originales que Gemini ve ampliados (sin suavizar) para copiar la rejilla de píxeles.
UPSCALE = ["ui/kit/orb_socket.png", "ui/kit/gem.png", "ui/kit/gem_setting.png", "ui/kit/bar_frame.png",
           "ui/kit/tube_frame.png", "ui/kit/slot.png", "ui/kit/slot_glow.png", "ui/kit/box_frame.png",
           "ui/kit/panel_frame.png", "ui/kit/thin_frame.png", "ui/kit/title_plate.png", "ui/kit/close_button.png",
           "ui/kit/divider.png", "ui/kit/node_frame.png", "ui/kit/node_frame_gold.png", "ui/kit/capstone_frame.png",
           "ui/kit/capstone_frame_gold.png", "ui/icons/dagger.png", "ui/icons/daggers.png", "ui/icons/fireball.png",
           "ui/icons/shield_round.png", "ui/kit/icons/t_agilidad_dagger.png", "ui/kit/icons/t_agilidad_crossed_daggers.png"]


def make_upscaled():
    out = os.path.join(REF, "upscaled")
    os.makedirs(out, exist_ok=True)
    for rel in UPSCALE:
        im = Image.open(os.path.join(ROOT, "assets", rel)).convert("RGBA")
        k = max(1, 768 // max(im.size))
        big = Image.new("RGBA", (im.width * k, im.height * k), (255, 0, 255, 255))
        big.alpha_composite(im.resize(big.size, Image.NEAREST))
        big.convert("RGB").save(os.path.join(out, os.path.basename(rel)[:-4] + "_x%d.png" % k))
    print("upscaled:", len(UPSCALE))


GREYS = ["#323232", "#646464", "#969696", "#c8c8c8", "#fafafa"]
RAMPS = {"in game: fire": ["#3a0c05", "#7a1d08", "#c2410e", "#f2861f", "#ffd36b"],
         "lightning": ["#10213f", "#1f4c86", "#3d8fd0", "#8fd0f5", "#f2fbff"],
         "gold": ["#2a1f10", "#5a4119", "#8e6a2c", "#c49a48", "#f0d58c"],
         "poison": ["#1a0a2a", "#3d1466", "#6a2aa8", "#bf59ff", "#efd0ff"]}


def make_grey_index():
    """Guía de los 5 grises: cada gris es un tono de la rampa (como el suelo); el juego los recolorea."""
    cell = 16
    star = [  # estrella de 4 puntas de ejemplo, 15x15, valores 0 (fondo) a 5 (núcleo)
        "000000010000000", "000000020000000", "000000020000000", "000000131000000", "000000232000000",
        "000001343100000", "000012454210000", "123344555443321", "000012454210000", "000001343100000",
        "000000232000000", "000000131000000", "000000020000000", "000000020000000", "000000010000000"]
    w = 15 * cell
    img = Image.new("RGB", (w * 5 + 6 * 24, w + 120), "#ff00ff")
    d = ImageDraw.Draw(img)
    f = font(18)
    for i, (name, ramp) in enumerate([("DRAW THIS: 5 greys", GREYS)] + list(RAMPS.items())):
        x0 = 24 + i * (w + 24)
        for y, row in enumerate(star):
            for x, v in enumerate(row):
                if v != "0":
                    d.rectangle((x0 + x * cell, 60 + y * cell, x0 + x * cell + cell - 1, 60 + y * cell + cell - 1),
                                fill=ramp[int(v) - 1])
        d.text((x0, 20), name, fill="#000000", font=f)
        for k, c in enumerate(ramp):
            d.rectangle((x0 + k * 40, w + 70, x0 + k * 40 + 36, w + 106), fill=c)
    img.save(os.path.join(REF, "grey_index.png"))
    print("grey_index.png")


# Plantillas de las pieles de los bichos: la textura que lleva cada uno en el juego, a 1024 para Gemini.
RACES = "assets/models/quaternius/Fantasy Races[Standard]/"
SKINS = {"brute": RACES + "Orc_Male_T_Orc_Male_BaseColor_1.png",
         "fatso": RACES + "Textures/T_Orc_Female_BaseColor_2.png",
         "runner": RACES + "Textures/T_Elf_Female_BaseColor_3.png",
         "shooter": RACES + "Textures/T_Elf_Male_BaseColor_2.png"}


def make_templates():
    out = os.path.join(REF, "templates")
    os.makedirs(out, exist_ok=True)
    for name, rel in SKINS.items():
        im = Image.open(os.path.join(ROOT, rel)).convert("RGB")
        im.resize((1024, 1024), Image.LANCZOS).save(os.path.join(out, "%s_skin_template.png" % name))
    print("templates:", len(SKINS))


if __name__ == "__main__":
    make_palette()
    make_board()
    make_upscaled()
    make_grey_index()
    make_templates()
