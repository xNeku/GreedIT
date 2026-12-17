#!/usr/bin/env python3
"""Anim Lab: de los fotogramas que graba tests/anim_lab.tscn saca, por arma y vista, una tira de fotogramas
(WebP, en rejilla de 8 por fila, para pasarlos uno a uno en la página) y una hoja de contactos PNG con la fase de cada
fotograma marcada (arranque, golpe, recuperación). También escribe lab.json con los datos de cada grabación.

Uso: python3 tools/anim_lab_sheets.py <carpeta de anim_lab> <carpeta de salida>
"""
import json
import sys
from pathlib import Path

from PIL import Image, ImageDraw

# recorte (en píxeles del juego, 960x540) alrededor del centro de la pantalla
CROP = {"iso": (300, 220), "side": (420, 260)}
PHASE_COLORS = {"idle": (90, 90, 90), "windup": (70, 140, 230), "hit": (235, 70, 60),
                "recovery": (240, 180, 50), "rest": (120, 120, 120)}


def load_frame(path: Path, view: str) -> Image.Image:
    im = Image.open(path).convert("RGB")
    # la captura está ampliada x2 sin suavizar: se reduce a la rejilla de píxeles del juego
    im = im.resize((im.width // 2, im.height // 2), Image.NEAREST)
    w, h = CROP[view]
    cx, cy = im.width // 2, im.height // 2
    if view == "iso":
        cy += 10
    return im.crop((cx - w // 2, cy - h // 2, cx + w // 2, cy + h // 2))


def main() -> None:
    src, out = Path(sys.argv[1]), Path(sys.argv[2])
    out.mkdir(parents=True, exist_ok=True)
    clips = json.loads((src / "clips.json").read_text())
    lab = []
    for c in clips:
        frames = c["frames"]
        imgs = [load_frame(src / c["dir"] / ("%03d.png" % f["f"]), c["view"]) for f in frames]
        w, h = imgs[0].size
        # rejilla de 8 por fila (WebP no pasa de 16383 px de ancho)
        grid = 8
        strip = Image.new("RGB", (w * min(grid, len(imgs)), h * ((len(imgs) + grid - 1) // grid)))
        for i, im in enumerate(imgs):
            strip.paste(im, ((i % grid) * w, (i // grid) * h))
        name = "%s_%s" % (c["weapon"], c["view"])
        strip.save(out / (name + ".webp"), quality=88, method=6)
        # hoja de contactos: 8 por fila, mitad de tamaño, barra de color con la fase
        cols, tw, th = 8, w // 2, h // 2
        rows = (len(imgs) + cols - 1) // cols
        sheet = Image.new("RGB", (cols * tw, rows * (th + 6)), (20, 20, 20))
        d = ImageDraw.Draw(sheet)
        for i, (im, f) in enumerate(zip(imgs, frames)):
            x, y = (i % cols) * tw, (i // cols) * (th + 6)
            sheet.paste(im.resize((tw, th), Image.NEAREST), (x, y))
            d.rectangle((x, y + th, x + tw - 1, y + th + 5), fill=PHASE_COLORS.get(f["phase"], (0, 0, 0)))
            d.text((x + 3, y + 2), str(f["f"]), fill=(255, 255, 255))
        sheet.save(out / (name + "_sheet.png"))
        lab.append({k: c[k] for k in ("weapon", "name", "view", "clip", "speed", "windup", "hit_time",
                                      "hit_window", "recovery_clip", "attack")}
                   | {"file": name + ".webp", "w": w, "h": h, "grid": grid,
                      "phases": [f["phase"] for f in frames], "t": [f["t"] for f in frames]})
        print(name, len(imgs), "fotogramas")
    (out / "lab.json").write_text(json.dumps(lab, ensure_ascii=False))


if __name__ == "__main__":
    main()
