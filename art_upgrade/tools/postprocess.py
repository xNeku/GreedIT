"""Postproceso del arte v2: de lo que deja Gemini en incoming/ a la imagen final del juego.

Para cada entrada del manifest (manifest.json) con su archivo en incoming/:
  1. quita el fondo (llave magenta #FF00FF, con los bordes rosados que deja el suavizado);
  2. ajusta cada píxel a los colores que permite su prompt (los #hex del prompt; las pieles se reducen a N colores);
  3. reduce a la rejilla final por mayoría de cada bloque (no promedia: no salen colores nuevos ni bordes suaves);
  4. las tiras (rejillas de fotogramas) las corta en celdas iguales, recorta TODAS con el mismo marco (así no
     bailan) y las monta en una tira horizontal;
  5. deja el resultado en processed/<archivo>, una vista ampliada en processed/preview/ (y un .gif si tiene
     fotogramas) y las medidas en processed/report.json.

Revisar y aprobar (lo hace Claude):
  python3 art_upgrade/tools/postprocess.py                 todo lo que haya en incoming/
  python3 art_upgrade/tools/postprocess.py A1 H03          solo esas entradas
  python3 art_upgrade/tools/postprocess.py --approve A1    copia processed/ a assets_v2/ y la marca "aprobado"
  python3 art_upgrade/tools/postprocess.py --repeat A1     la marca "repetir" (el prompt se reescribe en manifest_data)
"""
import json
import os
import re
import shutil
import sys

import numpy as np
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
ART = os.path.dirname(HERE)
ROOT = os.path.dirname(ART)
INCOMING = os.path.join(ART, "incoming")
OUT = os.path.join(ART, "processed")
V2 = os.path.join(ROOT, "assets_v2")
KEYS = {"magenta": (255, 0, 255), "green": (0, 255, 0)}
# Píxeles más lejos que esto de cualquier color permitido cuentan como "fuera de paleta" en el informe.
OFF_PALETTE = 48.0


def load_manifest():
    return json.load(open(os.path.join(ART, "manifest.json")))


def prompt_palette(entry):
    """Colores permitidos: los #hex del prompt, sin los del fondo."""
    found = re.findall(r"#([0-9a-fA-F]{6})\b", entry["prompt"])
    cols = []
    for h in found:
        rgb = tuple(int(h[i:i + 2], 16) for i in (0, 2, 4))
        if rgb not in KEYS.values() and rgb not in cols:
            cols.append(rgb)
    return np.array(cols, dtype=np.float32)


def key_out(rgb, key):
    """Máscara de lo que NO es fondo. Quita la llave y los bordes teñidos de ella."""
    k = np.array(key, dtype=np.float32)
    dist = np.sqrt(((rgb - k) ** 2).sum(-1))
    r, g, b = rgb[..., 0], rgb[..., 1], rgb[..., 2]
    if key == KEYS["magenta"]:
        tinted = (np.minimum(r, b) - g) > 70  # rosa/morado de mezcla con el fondo
    else:
        tinted = (g - np.maximum(r, b)) > 70
    return ~((dist < 110) | tinted)


def snap(rgb, palette):
    """Índice del color de la paleta más cercano (distancia con pesos de percepción) y la distancia."""
    w = np.array([0.30, 0.59, 0.11], dtype=np.float32) * 3
    d = (((rgb[..., None, :] - palette[None, None, :, :]) ** 2) * w).sum(-1)
    idx = d.argmin(-1)
    return idx, np.sqrt(np.take_along_axis(d, idx[..., None], -1)[..., 0])


def majority(labels, out_w, out_h):
    """Reduce un mapa de etiquetas (-1 = transparente) a out_w x out_h por mayoría de cada bloque."""
    h, w = labels.shape
    ys = np.linspace(0, h, out_h + 1).astype(int)
    xs = np.linspace(0, w, out_w + 1).astype(int)
    out = np.full((out_h, out_w), -1, dtype=np.int32)
    for j in range(out_h):
        for i in range(out_w):
            # se mira el centro del bloque (los bordes de bloque son los que Gemini suaviza)
            y0, y1, x0, x1 = ys[j], ys[j + 1], xs[i], xs[i + 1]
            my, mx = max(0, (y1 - y0) // 5), max(0, (x1 - x0) // 5)
            block = labels[y0 + my: max(y0 + my + 1, y1 - my), x0 + mx: max(x0 + mx + 1, x1 - mx)].ravel()
            if block.size:
                vals, counts = np.unique(block, return_counts=True)
                out[j, i] = vals[counts.argmax()]
    return out


def bbox(mask):
    ys, xs = np.nonzero(mask)
    if ys.size == 0:
        return None
    return xs.min(), ys.min(), xs.max() + 1, ys.max() + 1


def to_rgba(labels, palette):
    h, w = labels.shape
    img = np.zeros((h, w, 4), dtype=np.uint8)
    solid = labels >= 0
    img[solid, :3] = palette[labels[solid]].astype(np.uint8)
    img[solid, 3] = 255
    return Image.fromarray(img, "RGBA")


def fit_box(box, out_w, out_h, fit, pad):
    """Rectángulo de origen a muestrear y dónde cae en la salida, según el modo de encaje."""
    x0, y0, x1, y1 = box
    bw, bh = x1 - x0, y1 - y0
    if fit == "fill":
        return box, (0, 0, out_w, out_h)
    room_w, room_h = out_w - 2 * pad, out_h - 2 * pad
    s = min(room_w / bw, room_h / bh)
    tw, th = max(1, round(bw * s)), max(1, round(bh * s))
    ox, oy = (out_w - tw) // 2, (out_h - th) // 2
    return box, (ox, oy, ox + tw, oy + th)


def process_cell(labels, solid, box, out_w, out_h, fit, pad):
    src, dst = fit_box(box, out_w, out_h, fit, pad)
    x0, y0, x1, y1 = src
    lab = np.where(solid, labels, -1)[y0:y1, x0:x1]
    small = majority(lab, dst[2] - dst[0], dst[3] - dst[1])
    out = np.full((out_h, out_w), -1, dtype=np.int32)
    out[dst[1]:dst[3], dst[0]:dst[2]] = small
    return out


def process(entry):
    post = entry["post"]
    src_path = os.path.join(INCOMING, entry["file"])
    img = Image.open(src_path).convert("RGB")
    rgb = np.asarray(img, dtype=np.float32)
    report = {"id": entry["id"], "source": list(img.size)}
    mode = post["mode"]

    if mode == "design":
        shutil.copy(src_path, os.path.join(OUT, entry["file"]))
        report["note"] = "lámina de diseño: se copia tal cual"
        return report

    if mode == "skin":  # textura entera: sin llave, se estira y se reduce a N colores sin tramado
        w, h = post["size"]
        small = img.resize((w, h), Image.LANCZOS)
        q = small.quantize(colors=post.get("colors", 32), dither=Image.Dither.NONE).convert("RGBA")
        q.save(os.path.join(OUT, entry["file"]))
        report["colors"] = len(q.getcolors(1 << 16))
        report["template_diff"] = template_diff(entry, small)
        save_preview(entry, q, 1)
        return report

    palette = prompt_palette(entry)
    solid = key_out(rgb, KEYS[post.get("key", "magenta")])
    labels, dist = snap(rgb, palette)
    report["off_palette_pct"] = round(float((dist[solid] > OFF_PALETTE).mean() * 100), 2) if solid.any() else 0
    report["bg_left_pct"] = round(float(((np.minimum(rgb[..., 0], rgb[..., 2]) - rgb[..., 1]) > 70)[solid].mean()
                                        * 100), 2) if solid.any() else 0
    fit = post.get("fit", "fit")
    pad = post.get("pad", 1 if fit == "fit" else 0)

    if "grid" in post:  # tira: celdas iguales, mismo marco en todas
        cols, rows = post["grid"]
        fw, fh = post["frame"]
        H, W = solid.shape
        cells = []
        for r in range(rows):
            for c in range(cols):
                cells.append((c * W // cols, r * H // rows, (c + 1) * W // cols, (r + 1) * H // rows))
        cells = cells[:post["frames"]]
        boxes = []
        for (cx0, cy0, cx1, cy1) in cells:
            b = bbox(solid[cy0:cy1, cx0:cx1])
            boxes.append(b)
        if not any(boxes):
            raise ValueError("no hay nada dibujado")
        # marco común relativo a la celda: unión de todos los recortes (centrado en la celda para no bailar)
        cw, ch = W // cols, H // rows
        ux0 = min(b[0] for b in boxes if b)
        uy0 = min(b[1] for b in boxes if b)
        ux1 = max(b[2] for b in boxes if b)
        uy1 = max(b[3] for b in boxes if b)
        half_w = max(cw / 2 - ux0, ux1 - cw / 2)
        half_h = max(ch / 2 - uy0, uy1 - ch / 2)
        if post.get("keep_cell"):  # la posición en la celda importa (puntos de unión, pies): la celda entera
            common = (0, 0, cw, ch)
        elif post["mode"] == "digits":  # los dígitos comparten línea base: marco por arriba y abajo, no centrado
            common = (ux0, uy0, ux1, uy1)
        else:
            common = (round(cw / 2 - half_w), round(ch / 2 - half_h), round(cw / 2 + half_w), round(ch / 2 + half_h))
        strip = np.full((fh, fw * len(cells)), -1, dtype=np.int32)
        frames = []
        for n, (cx0, cy0, cx1, cy1) in enumerate(cells):
            sub_l = labels[cy0:cy1, cx0:cx1]
            sub_s = solid[cy0:cy1, cx0:cx1]
            box = (max(0, common[0]), max(0, common[1]), min(cw, common[2]), min(ch, common[3]))
            cell = process_cell(sub_l, sub_s, box, fw, fh, "fit", pad)
            strip[:, n * fw:(n + 1) * fw] = cell
            frames.append(to_rgba(cell, palette))
        out = to_rgba(strip, palette)
        report["frames_empty"] = [i for i, b in enumerate(boxes) if not b]
        save_gif(entry, frames)
    else:
        b = bbox(solid)
        if post.get("keep_cell"):  # la posición importa (el cuerpo de la guía): la imagen entera, sin recortar
            b = (0, 0, solid.shape[1], solid.shape[0])
            fit, pad = "fill", 0
        if b is None:
            raise ValueError("no hay nada dibujado")
        if mode == "icon":  # se dibuja a la rejilla del arte (16x16) y se amplía sin suavizar al tamaño final
            aw, ah = post["art"]
            out = to_rgba(process_cell(labels, solid, b, aw, ah, "fit", 1), palette)
            out = out.resize(tuple(post["size"]), Image.NEAREST)
        else:
            w, h = post["size"]
            out = to_rgba(process_cell(labels, solid, b, w, h, fit, pad), palette)
        report["content_px"] = [int(b[2] - b[0]), int(b[3] - b[1])]
    out.save(os.path.join(OUT, entry["file"]))
    arr = np.asarray(out)
    report["size"] = list(out.size)
    report["colors"] = int(len({tuple(p) for p in arr.reshape(-1, 4) if p[3]}))
    save_preview(entry, out, max(1, 512 // max(out.size)))
    return report


def template_diff(entry, small):
    """Cuánto se parece la silueta de la piel a su plantilla (las islas del UV no se deben mover)."""
    tpl = [r for r in entry["refs"] if "templates/" in r]
    if not tpl:
        return None
    t = Image.open(os.path.join(ART, tpl[0])).convert("L").resize(small.size)
    a = np.asarray(small.convert("L"), dtype=np.float32) > 24  # lo que no es hueco oscuro
    b = np.asarray(t, dtype=np.float32) > 24
    return round(float((a ^ b).mean() * 100), 2)  # % de píxeles donde cambia hueco/isla


def checker(size, cell=8):
    w, h = size
    y, x = np.mgrid[0:h, 0:w]
    c = ((x // cell + y // cell) % 2).astype(np.uint8)
    arr = np.where(c[..., None] == 1, np.array([58, 54, 50], np.uint8), np.array([38, 35, 33], np.uint8))
    return Image.fromarray(arr.astype(np.uint8), "RGB").convert("RGBA")


def save_preview(entry, img, k):
    os.makedirs(os.path.join(OUT, "preview"), exist_ok=True)
    big = img.resize((img.width * k, img.height * k), Image.NEAREST)
    bg = checker(big.size)
    bg.alpha_composite(big)
    bg.convert("RGB").save(os.path.join(OUT, "preview", entry["file"]))


def save_gif(entry, frames):
    os.makedirs(os.path.join(OUT, "preview"), exist_ok=True)
    k = max(1, 256 // max(frames[0].size))
    shots = []
    for f in frames:
        big = f.resize((f.width * k, f.height * k), Image.NEAREST)
        bg = checker(big.size)
        bg.alpha_composite(big)
        shots.append(bg.convert("RGB"))
    shots[0].save(os.path.join(OUT, "preview", entry["file"][:-4] + ".gif"), save_all=True,
                  append_images=shots[1:], duration=90, loop=0)


def set_status(ids, state):
    path = os.path.join(ART, "status.json")
    status = json.load(open(path))
    for i in ids:
        status[i] = state
    json.dump(status, open(path, "w"), indent=1, ensure_ascii=False)


def approve(entries, ids):
    """Copia lo procesado a assets_v2/ y apunta el cambio en assets_v2/map.json (lo usa la tecla F9)."""
    map_path = os.path.join(V2, "map.json")
    mapping = json.load(open(map_path)) if os.path.exists(map_path) else {}
    for e in entries:
        if e["id"] not in ids:
            continue
        src = os.path.join(OUT, e["file"])
        if not os.path.exists(src):
            print("%s: no está procesada" % e["id"])
            continue
        if e["dest"].startswith("("):
            print("%s: no va al juego (%s)" % (e["id"], e["dest"]))
            set_status([e["id"]], "aprobado")
            continue
        dest = os.path.join(V2, e["dest"])
        os.makedirs(os.path.dirname(dest), exist_ok=True)
        shutil.copy(src, dest)
        original = e["original"]
        key = "res://" + original if original.startswith(("assets/", "src/")) and original.endswith(".png") \
            else "id:" + e["id"]
        mapping[key] = "res://assets_v2/" + e["dest"]
        set_status([e["id"]], "aprobado")
        print("%s → assets_v2/%s" % (e["id"], e["dest"]))
    os.makedirs(V2, exist_ok=True)
    json.dump(mapping, open(map_path, "w"), indent=1, ensure_ascii=False, sort_keys=True)


def main():
    args = sys.argv[1:]
    entries = load_manifest()
    if args[:1] == ["--approve"]:
        approve(entries, set(args[1:]))
        return
    if args[:1] == ["--repeat"]:
        set_status(args[1:], "repetir")
        return
    os.makedirs(OUT, exist_ok=True)
    report_path = os.path.join(OUT, "report.json")
    reports = json.load(open(report_path)) if os.path.exists(report_path) else {}
    done = []
    for e in entries:
        if args and e["id"] not in args:
            continue
        if not os.path.exists(os.path.join(INCOMING, e["file"])):
            continue
        try:
            reports[e["id"]] = process(e)
            done.append(e["id"])
            print(e["id"], json.dumps(reports[e["id"]], ensure_ascii=False))
        except Exception as exc:  # una imagen rota no para las demás
            reports[e["id"]] = {"id": e["id"], "error": str(exc)}
            print(e["id"], "ERROR", exc)
    json.dump(reports, open(report_path, "w"), indent=1, ensure_ascii=False)
    if done:
        status = json.load(open(os.path.join(ART, "status.json")))
        set_status([i for i in done if status.get(i) == "pendiente"], "generado")
    print("procesadas: %d" % len(done))


if __name__ == "__main__":
    main()
