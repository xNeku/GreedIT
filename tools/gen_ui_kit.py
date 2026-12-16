#!/usr/bin/env python3
"""Genera el kit de arte de la interfaz (pixel art) en assets/ui/kit/.

Todo sale de un "mapa de alturas" iluminado desde arriba a la izquierda, con rampas de 5 tonos y tramado
(dithering) como el suelo del juego: hierro ennegrecido con óxido y algún toque de latón viejo.
Los iconos se dibujan aquí como máscaras de texto (# = relleno) y el script les pone sombra, brillo y contorno.

Uso:  python3 tools/gen_ui_kit.py      (necesita numpy y Pillow)
Si cambias algo, vuelve a ejecutarlo y Godot reimporta los PNG solo.
"""
import os
import numpy as np
from PIL import Image

OUT = os.path.join(os.path.dirname(__file__), "..", "assets", "ui", "kit")
ICONS = os.path.join(OUT, "icons")
SEED = 7


def hexc(h):
    return np.array([int(h[i:i + 2], 16) for i in (1, 3, 5)], float)


# --- Paleta (rampas de oscuro a claro) -----------------------------------------------------------------
OUTLINE = hexc("#090807")
IRON = [hexc(c) for c in ("#151413", "#22201e", "#33302c", "#4a4540", "#6c655c")]
RUST = [hexc(c) for c in ("#24140e", "#3d2215", "#5c321d", "#7d4527")]
BRASS = [hexc(c) for c in ("#2a1f10", "#4a3619", "#735626", "#a07c3b", "#cfad66")]
BG = [hexc(c) for c in ("#0b0a09", "#100f0e", "#151312", "#1a1816")]
INSET = [hexc(c) for c in ("#060605", "#0a0909", "#0e0d0c", "#131110")]

RAMPS = {
    "fuerza": [hexc(c) for c in ("#2a0c0a", "#5a1712", "#93261a", "#c9452a", "#f08a55")],
    "agilidad": [hexc(c) for c in ("#2b1d07", "#5b3e0e", "#94681a", "#cf9d33", "#f3d27a")],
    "vida": [hexc(c) for c in ("#0b2110", "#16441d", "#25702c", "#43a344", "#9ad67a")],
    "magia": [hexc(c) for c in ("#0d1230", "#1b2a63", "#2d4a9e", "#4d7fd6", "#a3c8f5")],
    "hierro": [hexc(c) for c in ("#1a1918", "#2d2a27", "#4a4540", "#736b61", "#aaa194")],
    "madera": [hexc(c) for c in ("#1e120a", "#3a2414", "#5b3a20", "#81572f", "#ad8150")],
    "fuego": [hexc(c) for c in ("#3a0c05", "#7a1d08", "#c2410e", "#f2861f", "#ffd36b")],
    "rayo": [hexc(c) for c in ("#10213f", "#1f4c86", "#3d8fd0", "#8fd0f5", "#f2fbff")],
    "oro": [hexc(c) for c in ("#2a1f10", "#5a4119", "#8e6a2c", "#c49a48", "#f0d58c")],
    "oso": [hexc(c) for c in ("#1c120c", "#352218", "#553624", "#7a5236", "#a3774f")],
    "lobo": [hexc(c) for c in ("#18191b", "#2f3134", "#4f5256", "#7c7f82", "#b3b4b2")],
}

BAYER = np.array([[0, 8, 2, 10], [12, 4, 14, 6], [3, 11, 1, 9], [15, 7, 13, 5]], float) / 16.0 + 1.0 / 32.0


def ramp_pick(ramp, v):
    """v (0..1, array) -> colores de la rampa con tramado ordenado."""
    n = len(ramp)
    h, w = v.shape
    t = np.clip(v, 0, 1) * (n - 1)
    lo = np.floor(t).astype(int)
    frac = t - lo
    th = np.tile(BAYER, (h // 4 + 1, w // 4 + 1))[:h, :w]
    idx = np.clip(lo + (frac > th), 0, n - 1)
    arr = np.array(ramp)
    return arr[idx]


def tile_noise(h, w, cell, rng, period=None):
    """Ruido de valor suave que se repite (para que las texturas encajen al repetirse)."""
    ph = (period or h) // cell
    pw = (period or w) // cell
    grid = rng.random((max(ph, 1), max(pw, 1)))
    ys = np.arange(h) / cell
    xs = np.arange(w) / cell
    y0 = np.floor(ys).astype(int)
    x0 = np.floor(xs).astype(int)
    fy = (ys - y0)[:, None]
    fx = (xs - x0)[None, :]
    fy = fy * fy * (3 - 2 * fy)
    fx = fx * fx * (3 - 2 * fx)
    g = lambda yy, xx: grid[np.ix_(yy % grid.shape[0], xx % grid.shape[1])]
    a = g(y0, x0)
    b = g(y0, x0 + 1)
    c = g(y0 + 1, x0)
    d = g(y0 + 1, x0 + 1)
    return (a * (1 - fx) + b * fx) * (1 - fy) + (c * (1 - fx) + d * fx) * fy


def profile(d, a, b):
    """Perfil redondeado (media caña) entre a y b."""
    c = (a + b) / 2.0
    r = (b - a) / 2.0 + 0.5
    return np.sqrt(np.clip(1 - ((d - c) / r) ** 2, 0, 1))


def light(hmap, strength=1.0):
    gy, gx = np.gradient(hmap)
    nx, ny, nz = -gx * strength, -gy * strength, np.ones_like(hmap)
    ln = np.sqrt(nx * nx + ny * ny + nz * nz)
    L = np.array([-0.55, -0.65, 0.52])
    L = L / np.linalg.norm(L)
    return (nx * L[0] + ny * L[1] + nz * L[2]) / ln


def shade(hmap, mat, rng, rust_amount=0.22, period=None, base=0.5, contrast=1.25):
    """Pinta un mapa de alturas: mat 1 = hierro, 2 = latón, 3 = hueco oscuro, 4 = fondo de panel."""
    hgt, wid = hmap.shape
    lit = light(hmap, 1.6)
    flat = light(np.zeros_like(hmap))
    v = base + (lit - flat) * contrast + hmap * 0.06
    grain = tile_noise(hgt, wid, 2, rng, period) - 0.5
    v += grain * 0.18
    img = np.zeros((hgt, wid, 4))
    iron = mat == 1
    img[iron, :3] = ramp_pick(IRON, v)[iron]
    # óxido: manchas de ruido, más en lo hundido
    rn = tile_noise(hgt, wid, 4, rng, period) * 0.7 + tile_noise(hgt, wid, 2, rng, period) * 0.3
    rusty = iron & (rn + (1 - np.clip(hmap / 3, 0, 1)) * 0.12 > 1 - rust_amount)
    img[rusty, :3] = ramp_pick(RUST, v * 0.9 + 0.05)[rusty]
    brass = mat == 2
    img[brass, :3] = ramp_pick(BRASS, v)[brass]
    inset = mat == 3
    img[inset, :3] = ramp_pick(INSET, 0.45 + (lit - flat)[...] * 0.8 + grain * 0.5)[inset]
    bg = mat == 4
    bgn = tile_noise(hgt, wid, 8, rng, period) * 0.55 + tile_noise(hgt, wid, 3, rng, period) * 0.3 + grain * 0.6
    img[bg, :3] = ramp_pick(BG, bgn * 0.9 + 0.08)[bg]
    img[mat > 0, 3] = 255
    return img


def outline(img, mask, color=OUTLINE):
    """Contorno de 1 px alrededor de la máscara (por fuera)."""
    m = mask
    o = np.zeros_like(m)
    o[1:, :] |= m[:-1, :]
    o[:-1, :] |= m[1:, :]
    o[:, 1:] |= m[:, :-1]
    o[:, :-1] |= m[:, 1:]
    o &= ~m
    img[o, :3] = color
    img[o, 3] = 255
    return img


def save(img, name, folder=OUT):
    os.makedirs(folder, exist_ok=True)
    Image.fromarray(np.clip(img, 0, 255).astype(np.uint8), "RGBA").save(os.path.join(folder, name))


def rivet(hmap, mat, cx, cy, r=1.6, h=2.2, m=1):
    yy, xx = np.mgrid[0:hmap.shape[0], 0:hmap.shape[1]]
    d = np.sqrt((xx - cx) ** 2 + (yy - cy) ** 2)
    bump = np.sqrt(np.clip(1 - (d / (r + 0.4)) ** 2, 0, 1)) * h
    sel = bump > 0
    hmap[sel] = np.maximum(hmap[sel], bump[sel] + 1.0)
    mat[sel & (d <= r + 0.3)] = m


def cheb(w, h):
    yy, xx = np.mgrid[0:h, 0:w]
    return np.minimum(np.minimum(xx, yy), np.minimum(w - 1 - xx, h - 1 - yy)), xx, yy


# --- Marco del panel (9-patch 64x64, margen 16, bordes que se repiten cada 32) -------------------------
def panel_frame(rng):
    W = H = 64
    d, xx, yy = cheb(W, H)
    hmap = np.zeros((H, W))
    mat = np.full((H, W), 4)
    band = (d >= 1) & (d <= 6)
    hmap[band] = profile(d, 1, 6)[band] * 3.0
    mat[band] = 1
    groove = d == 7
    hmap[groove] = 0.2
    mat[groove] = 1
    inner = (d >= 8) & (d <= 9)
    hmap[inner] = profile(d, 8, 9)[inner] * 1.4 + 0.4
    mat[inner] = 1
    # remaches a lo largo de la banda (cada 16 px, encajan al repetir el borde)
    for t in range(8, 64, 16):
        if 16 <= t < 48:
            for (cx, cy) in ((t, 3.5), (t, H - 4.5), (3.5, t), (W - 4.5, t)):
                rivet(hmap, mat, cx, cy, 1.3, 1.6)
    # esquinas: placa remachada con un clavo en punta de diamante
    for (ox, oy) in ((0, 0), (W - 15, 0), (0, H - 15), (W - 15, H - 15)):
        px = xx - ox
        py = yy - oy
        sel = (px >= 0) & (px < 15) & (py >= 0) & (py < 15)
        dd = np.minimum(np.minimum(px, py), np.minimum(14 - px, 14 - py))
        plate = sel & (dd >= 1)
        hmap[plate] = 3.2 + np.clip(dd[plate], 0, 2) * 0.5
        mat[plate] = 1
        stud = sel & (np.abs(px - 7) + np.abs(py - 7) <= 3)
        hmap[stud] = 6.5 - (np.abs(px - 7) + np.abs(py - 7))[stud] * 0.9
        mat[stud] = 2
        hmap[sel & (dd == 0)] = 0.0
        mat[sel & (dd == 0)] = 1
    img = shade(hmap, mat, rng, 0.24, period=32)
    edge = (d == 0)
    img[edge, :3] = OUTLINE
    # sombra que el marco deja sobre el fondo
    sh = d == 10
    img[sh, :3] = img[sh, :3] * 0.45
    for (ox, oy) in ((0, 0), (W - 15, 0), (0, H - 15), (W - 15, H - 15)):
        px = xx - ox
        py = yy - oy
        sel = (px >= 0) & (px < 15) & (py >= 0) & (py < 15)
        dd = np.minimum(np.minimum(px, py), np.minimum(14 - px, 14 - py))
        img[sel & (dd == 0) & (d > 0), :3] = OUTLINE
    save(img, "panel_frame.png")


# --- Marco fino (columnas del árbol, cajas internas) 9-patch 32x32 margen 8 ------------------------------
def thin_frame(rng, name="thin_frame.png", filled=False):
    W = H = 32
    d, xx, yy = cheb(W, H)
    hmap = np.zeros((H, W))
    mat = np.full((H, W), 4 if filled else 0)
    band = (d >= 1) & (d <= 3)
    hmap[band] = profile(d, 1, 3)[band] * 2.0
    mat[band] = 1
    for (cx, cy) in ((3, 3), (W - 4, 3), (3, H - 4), (W - 4, H - 4)):
        rivet(hmap, mat, cx, cy, 1.4, 1.8, 2)
    img = shade(hmap, mat, rng, 0.18, period=16)
    img[d == 0, :3] = OUTLINE
    img[d == 0, 3] = 255
    sh = d == 4
    if filled:
        img[sh, :3] = img[sh, :3] * 0.45
    else:
        img[sh] = [0, 0, 0, 150]
    save(img, name)


# --- Hueco (ranura) hundido 24x24, margen 6 ------------------------------------------------------------
def slot(rng, name="slot.png", rim_mat=1):
    W = H = 24
    d, xx, yy = cheb(W, H)
    hmap = np.zeros((H, W))
    mat = np.full((H, W), 3)
    rim = (d >= 1) & (d <= 2)
    hmap[rim] = profile(d, 1, 2)[rim] * 1.6 + 1.0
    mat[rim] = rim_mat
    wall = d == 3
    hmap[wall] = 0.2
    hole = d >= 4
    hmap[hole] = -0.6
    img = shade(hmap, mat, rng, 0.12, period=16)
    img[d == 0, :3] = OUTLINE
    # sombra interior arriba a la izquierda (el hueco es profundo)
    inner_shadow = (d >= 3) & (((yy == 3) | (xx == 3)) | ((yy == 4) | (xx == 4)) & (d <= 4))
    img[inner_shadow & (d >= 3), :3] = img[inner_shadow & (d >= 3), :3] * 0.55
    save(img, name)


def slot_glow():
    """Brillo interior blanco (se tiñe con el color de la rareza)."""
    W = H = 24
    d, xx, yy = cheb(W, H)
    img = np.zeros((H, W, 4))
    img[..., :3] = 255
    a = np.where(d == 3, 230, np.where(d == 4, 120, np.where(d == 5, 45, 0)))
    img[..., 3] = a
    save(img, "slot_glow.png")


# --- Placa de título 9-patch 48x18 margen 8 --------------------------------------------------------------
def title_plate(rng):
    W, H = 48, 18
    d, xx, yy = cheb(W, H)
    hmap = np.zeros((H, W))
    mat = np.full((H, W), 1)
    hmap[:] = 2.6
    edge = d <= 2
    hmap[edge] = profile(d, 0, 4)[edge] * 2.6
    face = d >= 3
    hmap[face] = 2.4 + tile_noise(H, W, 3, rng, None)[face] * 0.2
    for (cx, cy) in ((4.5, H / 2 - 0.5), (W - 5.5, H / 2 - 0.5)):
        rivet(hmap, mat, cx, cy, 1.5, 1.8, 2)
    img = shade(hmap, mat, rng, 0.3, base=0.42)
    img[d == 0, :3] = OUTLINE
    save(img, "title_plate.png")


# --- Botón de cerrar 14x14 ----------------------------------------------------------------------------
def close_button(rng):
    W = H = 14
    d, xx, yy = cheb(W, H)
    hmap = profile(np.minimum(d, 3), 0, 6) * 2.5
    mat = np.full((H, W), 1)
    img = shade(hmap, mat, rng, 0.0)
    inner = (d >= 3)
    a = (xx - yy == 0) | (xx - yy == 1)
    b = (xx + yy == W - 1) | (xx + yy == W - 2)
    xmask = (a | b) & inner
    red = [hexc(c) for c in ("#4a120c", "#7d1e12", "#b3361e", "#e0663f")]
    v = 0.95 - (xx + yy) / (2 * W) * 0.6
    img[xmask, :3] = ramp_pick(red, v)[xmask]
    sh = np.zeros_like(xmask)
    sh[1:, 1:] = xmask[:-1, :-1]
    sh &= ~xmask & (d >= 2)
    img[sh, :3] = OUTLINE
    img[d == 0, :3] = OUTLINE
    save(img, "close_button.png")


# --- Zócalo del orbe 96x96 (aro de hierro con labio de latón y remaches) ------------------------------
def orb_socket(rng):
    S = 96
    yy, xx = np.mgrid[0:S, 0:S]
    c = (S - 1) / 2.0
    r = np.sqrt((xx - c) ** 2 + (yy - c) ** 2)
    hmap = np.zeros((S, S))
    mat = np.zeros((S, S), int)
    ring = (r >= 37.0) & (r <= 45.0)
    hmap[ring] = profile(r, 37.0, 45.0)[ring] * 4.0
    mat[ring] = 1
    lip = (r >= 35.0) & (r < 37.0)
    hmap[lip] = 1.5
    mat[lip] = 2
    ang = np.arctan2(yy - c, xx - c)
    for k in range(8):
        a = np.pi / 4 * k + np.pi / 8
        rivet(hmap, mat, c + np.cos(a) * 41, c + np.sin(a) * 41, 1.6, 2.0)
    img = shade(hmap, mat, rng, 0.2)
    edge = (r > 45.0) & (r <= 46.2)
    img[edge, :3] = OUTLINE
    img[edge, 3] = 255
    inner = (r >= 34.0) & (r < 35.0)
    img[inner, :3] = OUTLINE
    img[inner, 3] = 255
    save(img, "orb_socket.png")


def gem(rng):
    """Gema blanca en diamante (se tiñe en Godot)."""
    S = 11
    yy, xx = np.mgrid[0:S, 0:S]
    md = np.abs(xx - 5) + np.abs(yy - 5)
    img = np.zeros((S, S, 4))
    inside = md <= 4
    v = np.where(xx + yy < 9, 0.85, 0.45) + np.where((xx - yy) < 0, 0.1, -0.1)
    v[(xx == 4) & (yy == 3)] = 1.2
    g = [hexc(c) for c in ("#3a3a3a", "#707070", "#a8a8a8", "#e0e0e0", "#ffffff")]
    img[inside, :3] = ramp_pick(g, np.clip(v, 0, 1))[inside]
    img[inside, 3] = 255
    img[md == 5, :3] = OUTLINE
    img[md == 5, 3] = 255
    save(img, "gem.png")
    # engaste de latón para la gema (se pone debajo)
    S2 = 15
    yy, xx = np.mgrid[0:S2, 0:S2]
    md = np.abs(xx - 7) + np.abs(yy - 7)
    hmap = np.where(md <= 6, 2.0 - np.clip(md - 4, 0, 2) * 0.8, 0)
    mat = np.where(md <= 6, 2, 0)
    img = shade(hmap, mat, rng, 0.0)
    img[md == 7, :3] = OUTLINE
    img[md == 7, 3] = 255
    save(img, "gem_setting.png")


# --- Carcasa de barra horizontal 9-patch 32x14, margen 8 izq/dcha, 5 arriba/abajo ---------------------
def bar_frame(rng):
    W, H = 32, 14
    yy, xx = np.mgrid[0:H, 0:W]
    hmap = np.zeros((H, W))
    mat = np.zeros((H, W), int)
    top = (yy >= 1) & (yy <= 3)
    bot = (yy >= H - 4) & (yy <= H - 2)
    for sel, a, b in ((top, 1, 3), (bot, H - 4, H - 2)):
        hmap[sel] = profile(yy, a, b)[sel] * 2.0
        mat[sel] = 1
    caps = ((xx >= 1) & (xx <= 6)) | ((xx >= W - 7) & (xx <= W - 2))
    caps &= (yy >= 1) & (yy <= H - 2)
    hmap[caps] = 2.6
    mat[caps] = 1
    rivet(hmap, mat, 3.5, H / 2 - 0.5, 1.4, 1.6, 2)
    rivet(hmap, mat, W - 4.5, H / 2 - 0.5, 1.4, 1.6, 2)
    img = shade(hmap, mat, rng, 0.2, period=16)
    shape = mat > 0
    img = outline(img, shape)
    img[(yy == 0) | (yy == H - 1) | (xx == 0) | (xx == W - 1), :3] = OUTLINE
    img[(yy == 0) | (yy == H - 1) | (xx == 0) | (xx == W - 1), 3] = 255
    # sombra del borde de arriba sobre el líquido
    s = (yy == 4) & ~caps
    img[s] = [0, 0, 0, 140]
    save(img, "bar_frame.png")


# --- Tubo vertical de la experiencia: 9-patch 20x64, márgenes arriba/abajo 18 ---------------------------
def tube_frame(rng):
    W, H = 20, 64
    yy, xx = np.mgrid[0:H, 0:W]
    hmap = np.zeros((H, W))
    mat = np.zeros((H, W), int)
    walls = ((xx >= 1) & (xx <= 4)) | ((xx >= W - 5) & (xx <= W - 2))
    walls &= (yy >= 12) & (yy <= H - 13)
    lw = (xx >= 1) & (xx <= 4)
    hmap[walls & lw] = profile(xx, 1, 4)[walls & lw] * 2.2
    rw = (xx >= W - 5) & (xx <= W - 2)
    hmap[walls & rw] = profile(xx, W - 5, W - 2)[walls & rw] * 2.2
    mat[walls] = 1
    for t in range(24, H - 18, 16):
        rivet(hmap, mat, 2.5, t, 1.2, 1.4)
        rivet(hmap, mat, W - 3.5, t, 1.2, 1.4)
    for top in (True, False):
        # tapa con remate en punta (como una lanza)
        y0 = 8 if top else H - 13
        cap = (yy >= y0) & (yy <= y0 + 4) & (xx >= 1) & (xx <= W - 2)
        hmap[cap] = 2.8 + profile(yy, y0, y0 + 4)[cap] * 0.8
        mat[cap] = 1
        cx = (W - 1) / 2
        if top:
            spike = (yy < 8) & (np.abs(xx - cx) <= (yy + 0.5) * 0.55) & (yy >= 1)
        else:
            spike = (yy > H - 9) & (np.abs(xx - cx) <= (H - 1 - yy + 0.5) * 0.55) & (yy <= H - 2)
        hmap[spike] = 3.0 + (2.5 - np.abs(xx - cx))[spike] * 0.5
        mat[spike] = 1
        rivet(hmap, mat, cx, y0 + 2, 1.5, 1.6, 2)
    img = shade(hmap, mat, rng, 0.22, period=16)
    img = outline(img, mat > 0)
    s = (yy >= 13) & (yy <= H - 14) & (xx == 5)
    img[s] = [0, 0, 0, 150]
    save(img, "tube_frame.png")


# --- Marcos de los talentos: cuadrado (26), redondo grande (30) ------------------------------------------
def node_frame(rng, name, metal):
    S = 26
    d, xx, yy = cheb(S, S)
    hmap = np.zeros((S, S))
    mat = np.zeros((S, S), int)
    band = (d >= 1) & (d <= 3)
    hmap[band] = profile(d, 1, 3)[band] * 2.2
    mat[band] = metal
    for (cx, cy) in ((2, 2), (S - 3, 2), (2, S - 3), (S - 3, S - 3)):
        rivet(hmap, mat, cx, cy, 1.1, 1.0, metal)
    img = shade(hmap, mat, rng, 0.15 if metal == 1 else 0.0)
    img[d == 0, :3] = OUTLINE
    img[d == 0, 3] = 255
    img[d == 4] = [0, 0, 0, 170]
    save(img, name)


def capstone_frame(rng, name, metal):
    S = 30
    yy, xx = np.mgrid[0:S, 0:S]
    c = (S - 1) / 2
    r = np.sqrt((xx - c) ** 2 + (yy - c) ** 2)
    hmap = np.zeros((S, S))
    mat = np.zeros((S, S), int)
    band = (r >= 10.5) & (r <= 14.0)
    hmap[band] = profile(r, 10.5, 14.0)[band] * 2.6
    mat[band] = metal
    for k in range(4):
        a = np.pi / 2 * k - np.pi / 2
        rivet(hmap, mat, c + np.cos(a) * 12.3, c + np.sin(a) * 12.3, 1.2, 1.3, 2)
    img = shade(hmap, mat, rng, 0.15 if metal == 1 else 0.0)
    edge = (r > 14.0) & (r <= 15.0)
    img[edge, :3] = OUTLINE
    img[edge, 3] = 255
    inner = (r >= 9.6) & (r < 10.5)
    img[inner] = [0, 0, 0, 200]
    save(img, name)


# --- Divisor horizontal (línea grabada) 16x4 --------------------------------------------------------------
def divider():
    img = np.zeros((4, 16, 4))
    img[1, :, :3] = OUTLINE
    img[1, :, 3] = 255
    img[2, :, :3] = IRON[2]
    img[2, :, 3] = 255
    save(img, "divider.png")


# --- Fondo de árbol (silueta de árbol con raíces) para las columnas de talentos ---------------------------
def tree_bg(name, seed):
    W, H = 104, 264
    rng = np.random.default_rng(seed)
    img = np.zeros((H, W, 4))
    acc = np.zeros((H, W))

    def stroke(x0, y0, x1, y1, w0, w1):
        n = int(max(abs(x1 - x0), abs(y1 - y0)) * 2) + 1
        for i in range(n + 1):
            t = i / n
            x = x0 + (x1 - x0) * t
            y = y0 + (y1 - y0) * t
            w = w0 + (w1 - w0) * t
            y_a, y_b = max(0, int(y - w - 1)), min(H, int(y + w + 2))
            x_a, x_b = max(0, int(x - w - 1)), min(W, int(x + w + 2))
            if y_a >= y_b or x_a >= x_b:
                continue
            ys, xs = np.mgrid[y_a:y_b, x_a:x_b]
            dd = np.sqrt((xs - x) ** 2 + (ys - y) ** 2)
            v = np.clip(1 - dd / max(w, 0.6), 0, 1)
            acc[ys, xs] = np.maximum(acc[ys, xs], (v > 0) * (0.55 + 0.45 * v))

    def branch(x, y, ang, length, width, depth):
        x1 = x + np.cos(ang) * length
        y1 = y + np.sin(ang) * length
        stroke(x, y, x1, y1, width, width * 0.72)
        if depth == 0 or width < 0.7:
            return
        for k in range(2 if depth > 1 else 3):
            na = ang + rng.uniform(-0.5, 0.5) + (k - 0.5) * 0.45
            na = -np.pi / 2 + np.clip(na + np.pi / 2, -1.1, 1.1) if ang < 0 else na
            branch(x1, y1, na, length * rng.uniform(0.62, 0.8), width * 0.68, depth - 1)

    base_y = H * 0.74
    stroke(W / 2, H - 4, W / 2, base_y, 6.0, 5.0)
    branch(W / 2, base_y, -np.pi / 2, 44, 5.0, 6)
    branch(W / 2, base_y + 4, -np.pi / 2 - 0.55, 26, 3.4, 5)
    branch(W / 2, base_y + 4, -np.pi / 2 + 0.55, 26, 3.4, 5)
    for k in range(5):
        a = np.pi / 2 + (k - 2) * 0.42 + rng.uniform(-0.15, 0.15)
        branch(W / 2, H * 0.86, a, 18, 2.6, 3)
    # tono: claro en el centro del trazo, tramado
    v = acc * 0.9
    g = [hexc(c) for c in ("#000000", "#3a3a3a", "#6a6a6a", "#9a9a9a", "#d0d0d0")]
    on = acc > 0
    img[on, :3] = ramp_pick(g, v)[on]
    img[on, 3] = 255
    save(img, name)


# --- Iconos (máscaras 14x14 -> 16x16 con contorno) ---------------------------------------------------------
MASKS = {
    # Ranuras de equipo (siluetas)
    "slot_head": """
....######....
...########...
..##########..
.############.
.############.
.###......###.
.##..####..##.
.##..####..##.
.##...##...##.
.###..##..###.
..##..##..##..
..##......##..
...#......#...
..............""",
    "slot_neck": """
.#..........#.
.#..........#.
..#........#..
..#........#..
...#......#...
....#....#....
.....#..#.....
......##......
.....####.....
....######....
....######....
.....####.....
......##......
..............""",
    "slot_shoulders": """
..............
....######....
..##########..
.############.
##############
##############
###########...
##########....
.########.....
..######......
...##.##......
...##.##......
..............
..............""",
    "slot_chest": """
..###....###..
.####....####.
##############
##############
.############.
..##########..
..##########..
..##########..
..##########..
..##########..
..##########..
..####..####..
..###....###..
..............""",
    "slot_back": """
...########...
..##########..
..##########..
..##########..
.############.
.############.
.############.
.############.
##############
##############
##############
###.######.###
##...####...##
#.....##.....#""",
    "slot_wrists": """
..............
...########...
..##########..
..##.####.##..
..##########..
..##########..
..##.####.##..
..##########..
..##########..
..##.####.##..
..##########..
...########...
..............
..............""",
    "slot_hands": """
....#.#.#.....
...##.#.##....
...##.#.##.#..
...##.#.##.##.
...#########..
...########...
...########...
...#######....
....######....
....######....
...########...
...########...
..............
..............""",
    "slot_waist": """
..............
..............
..............
##############
##############
#####....#####
#####.##.#####
#####....#####
##############
##############
..............
..............
..............
..............""",
    "slot_legs": """
..##########..
..##########..
..##########..
..####..####..
..####..####..
..####..####..
..####..####..
..####..####..
..####..####..
..####..####..
..####..####..
..####..####..
..####..####..
..............""",
    "slot_feet": """
...######.....
...######.....
...######.....
...######.....
...######.....
...######.....
...#######....
...########...
...#########..
..###########.
..############
..############
..............
..............""",
    "slot_ring": """
......##......
.....####.....
......##......
....######....
...##....##...
..##......##..
..#........#..
..#........#..
..#........#..
..##......##..
...##....##...
....######....
..............
..............""",
    "slot_talisman": """
......##......
.....#..#.....
......##......
....######....
...########...
..####..####..
..###.##.###..
..###.##.###..
..####..####..
..##########..
...########...
....######....
.....####.....
..............""",
    "slot_potion": """
.....####.....
.....####.....
......##......
......##......
.....####.....
....######....
...########...
..##########..
..##########..
..##########..
..##########..
...########...
....######....
..............""",
    "slot_main_hand": """
...........###
..........####
.........####.
........####..
.......####...
......####....
..#..####.....
..######......
...####.......
...###........
..##.##.......
.##...........
##............
#.............""",
    "slot_off_hand": """
.############.
##############
###..####..###
##############
######..######
#####....#####
#####....#####
######..######
##############
.############.
..##########..
...########...
....######....
......##......""",
    "slot_spell": """
......#.......
......##......
.....###......
.....####.#...
....#####.##..
...#########..
...##########.
..###########.
..#####.#####.
..####...####.
..####...####.
...###...###..
....#######...
..............""",
    # Talentos
    "fist": """
..............
...##.##.##...
..###.##.###..
..###.##.###..
..##########..
.###########..
.############.
.############.
..##########..
...#########..
...########...
....######....
....######....
....######....""",
    "hammer": """
..#########...
.###########..
.###########..
.###########..
..#########...
.....###......
.....###......
.....###......
.....###......
.....###......
.....###......
.....###......
....#####.....
.....###......""",
    "skull": """
....######....
..##########..
.############.
.############.
.###..##..###.
.##....#...##.
.###..##..###.
..####..####..
...###..###...
...#########..
...#.#.#.#.#..
....#######...
..............
..............""",
    "horned_helm": """
#............#
##..........##
.##..####..##.
..##########..
...########...
..##########..
..##########..
..###....###..
..##..##..##..
..##..##..##..
..###.##.###..
...##....##...
..............
..............""",
    "dagger": """
............##
...........###
..........###.
.........###..
........###...
.......###....
......###.....
..#..###......
..#####.......
...###........
..##.#........
.##...........
##............
..............""",
    "eye": """
..............
..............
....######....
..###....###..
.##..####..##.
##..##..##..##
#..###..###..#
##..##..##..##
.##..####..##.
..###....###..
....######....
..............
..............
..............""",
    "crossed_daggers": """
##..........##
###........###
.###......###.
..###....###..
...###..###...
....######....
.....####.....
....######....
...###..###...
.####....####.
.##........##.
##..........##
#............#
..............""",
    "heart": """
..............
..###....###..
.#####..#####.
##############
##############
##############
.############.
..##########..
...########...
....######....
.....####.....
......##......
..............
..............""",
    "leaf": """
..........####
.......#######
.....#########
....######.###
...######.####
..######.#####
..#####.######
.#####.######.
.####.######..
.###.#######..
..#.#######...
.#..#####.....
#.............
..............""",
    "feather": """
...........##.
.........####.
........#####.
.......######.
......######..
.....######...
....######....
...######.....
...#####......
..#####.......
..####........
.##...........
##............
..............""",
    "tree": """
....######....
..##########..
.############.
##############
##############
.############.
..####.#####..
....######....
......##......
......##......
......##......
.....####.....
...##.##.##...
..............""",
    "crystal": """
......##......
.....####.....
....######....
...########...
..##########..
..##########..
..##########..
..##########..
..##########..
...########...
....######....
.....####.....
......##......
..............""",
    "swirl": """
....######....
..###....###..
.##........##.
.#...####...#.
##..##..##..##
#..##....#..##
#..#..##.#..#.
#..#..#..#..#.
#..##...##..#.
##..#####..##.
.##.......##..
..###...###...
....#####.....
..............""",
    "star": """
......##......
......##......
.....####.....
.....####.....
##############
.############.
..##########..
...########...
...########...
..####..####..
..###....###..
.##........##.
.#..........#.
..............""",
    "orb": """
....######....
..##########..
.############.
.############.
##############
##############
##############
##############
.############.
.############.
..##########..
....######....
.....####.....
...########...""",
    "bolt": """
.......#####..
......#####...
.....#####....
....#####.....
...#####......
..##########..
.....######...
....######....
...#####......
..####........
.###..........
.##...........
##............
..............""",
    # materiales (de prueba, hasta que haya iconos de verdad)
    "log": """
..............
..............
........####..
......##....#.
....##..##..#.
..##...#..#.#.
.#....#.##.##.
.#....#.#..#..
.#.....#..##..
..#.....###...
...######.....
..............
..............
..............""",
    "hide": """
..##......##..
.####....####.
..##########..
...########...
..##########..
.############.
.############.
..##########..
...########...
...########...
..###.##.###..
..##..##..##..
.##........##.
..............""",
}


def parse(mask):
    rows = [r for r in mask.strip("\n").split("\n")]
    m = np.array([[ch == "#" for ch in r.ljust(14, ".")[:14]] for r in rows[:14]])
    out = np.zeros((16, 16), bool)
    out[1:15, 1:15] = m
    return out


def icon(mask_name, ramp, scale=1, name=None, folder=ICONS, highlight=True):
    m = parse(MASKS[mask_name])
    H, W = m.shape
    img = np.zeros((H, W, 4))
    # luz: arriba a la izquierda claro, abajo a la derecha oscuro, y un degradado vertical
    up = np.zeros_like(m)
    up[1:, 1:] = m[:-1, :-1]
    lit_edge = m & ~up  # el vecino de arriba-izquierda está vacío
    dn = np.zeros_like(m)
    dn[:-1, :-1] = m[1:, 1:]
    dark_edge = m & ~dn
    yy, xx = np.mgrid[0:H, 0:W]
    v = 0.62 - (yy + xx) / (H + W) * 0.35
    v = np.where(lit_edge & highlight, v + 0.32, v)
    v = np.where(dark_edge, v - 0.3, v)
    img[m, :3] = ramp_pick(ramp, v)[m]
    img[m, 3] = 255
    img = outline(img, m)
    if scale > 1:
        img = np.kron(img, np.ones((scale, scale, 1)))
    save(img, (name or mask_name) + ".png", folder)


def ghost(mask_name):
    """Silueta plana para las ranuras vacías."""
    m = parse(MASKS[mask_name])
    img = np.zeros((16, 16, 4))
    img[m, :3] = hexc("#3a3530")
    img[m, 3] = 255
    save(img, mask_name + ".png", ICONS)


TALENT_ICONS = {
    "fuerza": ["fist", "hammer", "skull", "horned_helm"],
    "agilidad": ["slot_feet", "dagger", "eye", "crossed_daggers"],
    "vida": ["heart", "leaf", "slot_potion", "feather", "tree"],
    "magia": ["crystal", "swirl", "slot_spell", "star", "orb"],
}


def main():
    rng = np.random.default_rng(SEED)
    os.makedirs(ICONS, exist_ok=True)
    panel_frame(rng)
    thin_frame(rng)
    thin_frame(rng, "box_frame.png", True)
    slot(rng)
    slot_glow()
    title_plate(rng)
    close_button(rng)
    orb_socket(rng)
    gem(rng)
    bar_frame(rng)
    tube_frame(rng)
    node_frame(rng, "node_frame.png", 1)
    node_frame(rng, "node_frame_gold.png", 2)
    capstone_frame(rng, "capstone_frame.png", 1)
    capstone_frame(rng, "capstone_frame_gold.png", 2)
    divider()
    for i, b in enumerate(["fuerza", "agilidad", "vida", "magia"]):
        tree_bg("tree_%s.png" % b, 100 + i)
    for k in MASKS:
        if k.startswith("slot_"):
            ghost(k)
    for branch, names in TALENT_ICONS.items():
        for n in names:
            icon(n, RAMPS[branch], name="t_%s_%s" % (branch, n.replace("slot_", "")))
    # iconos de objetos que no tenían (a 48x48 como los demás)
    icon("slot_off_hand", RAMPS["madera"], 3, "shield_round", os.path.join(OUT, "..", "icons"))
    icon("orb", RAMPS["fuego"], 3, "fireball", os.path.join(OUT, "..", "icons"))
    icon("slot_spell", RAMPS["fuego"], 3, "fire_bolt", os.path.join(OUT, "..", "icons"))
    icon("orb", RAMPS["rayo"], 3, "lightning_ball", os.path.join(OUT, "..", "icons"))
    icon("bolt", RAMPS["rayo"], 3, "lightning_bolt", os.path.join(OUT, "..", "icons"))
    icon("crystal", RAMPS["oro"], 1, "legacy_point")
    icon("log", RAMPS["madera"], 3, "madera", os.path.join(OUT, "..", "icons"))
    icon("hide", RAMPS["oso"], 3, "piel_oso", os.path.join(OUT, "..", "icons"))
    icon("hide", RAMPS["lobo"], 3, "piel_lobo", os.path.join(OUT, "..", "icons"))
    print("kit generado en", os.path.abspath(OUT))


if __name__ == "__main__":
    main()
