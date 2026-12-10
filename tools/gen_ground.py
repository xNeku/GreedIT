#!/usr/bin/env python3
"""Genera los dibujos (patrones) del suelo, de los árboles y de las matas en assets/world/ground/.

Es el mismo código que el laboratorio de suelos (https://claude.ai/artifact/CfXXEhpv7dnYhTYm6WzKnr), pasado a Python.
Cada patrón es una imagen gris de 128x128 que se repite: cada píxel guarda un ÍNDICE de la rampa de color
(0..4, guardado como (índice + 1) * 50; 0 = junta o grieta). Los colores NO van aquí: van en los recursos del juego
(GroundVariant y TreeData), así se puede cambiar la paleta en el inspector sin volver a generar nada.

Uso:  python3 tools/gen_ground.py      (necesita Pillow)
Si cambias un dibujo, vuelve a ejecutarlo y Godot reimporta los PNG solo.
"""
import math
import os
from PIL import Image

ROOT = os.path.join(os.path.dirname(__file__), "..", "assets", "world", "ground")
T = 128
M32 = 0xFFFFFFFF
SEED = 7  # la semilla del laboratorio


# ---------- ruido (idéntico al del laboratorio) ----------
def imul(a, b):
    return ((a & M32) * (b & M32)) & M32


def hsh(x, y, s):
    h = imul(x, 374761393) ^ imul(y, 668265263) ^ imul(s, 1442695041)
    h = imul(h ^ (h >> 13), 1274126177)
    h ^= h >> 16
    return h / 4294967296.0


def vn(x, y, s, p=0):
    xi, yi = math.floor(x), math.floor(y)
    xf, yf = x - xi, y - yi
    u, v = xf * xf * (3 - 2 * xf), yf * yf * (3 - 2 * yf)
    p = int(p)
    w = (lambda q: int(q) % p) if p else (lambda q: int(q))
    x0, x1, y0, y1 = w(xi), w(xi + 1), w(yi), w(yi + 1)
    a, b, c, d = hsh(x0, y0, s), hsh(x1, y0, s), hsh(x0, y1, s), hsh(x1, y1, s)
    return a + (b - a) * u + (c - a) * v + (a - b - c + d) * u * v


def fbm(x, y, s, o, p=0):
    t, a, f, n = 0.0, 0.5, 1.0, 0.0
    for i in range(o):
        t += a * vn(x * f, y * f, s + i * 31, p * f if p else 0)
        n += a
        a *= 0.5
        f *= 2
    return t / n


def rng(seed):
    st = [seed & M32]

    def r():
        s = (st[0] + 0x6D2B79F5) & M32
        st[0] = s
        t = imul(s ^ (s >> 15), 1 | s)
        t = ((t + imul(t ^ (t >> 7), 61 | t)) & M32) ^ t
        return ((t ^ (t >> 14)) & M32) / 4294967296.0
    return r


def clamp(v, a, b):
    return a if v < a else b if v > b else v


def jround(v):  # Math.round de JS
    return math.floor(v + 0.5)


def new():
    return [0] * (T * T)


def put(m, x, y, v):
    m[(y % T) * T + (x % T)] = v


# ---------- dibujos del suelo (índices 0..4; -1 = junta o grieta) ----------
def dirt(s):
    m, r = new(), rng(s)
    for y in range(T):
        for x in range(T):
            v = fbm(x / T * 4, y / T * 4, s, 3, 4)
            m[y * T + x] = clamp(jround(1.6 + (v - .5) * 5 + (hsh(x, y, s + 9) - .5) * 1.3), 0, 4)
    for _ in range(22):
        x, y = int(r() * T), int(r() * T)
        put(m, x, y, 4); put(m, x + 1, y, 3)
        if r() < .6:
            put(m, x, y + 1, 3); put(m, x + 1, y + 1, 3)
        put(m, x + 2, y, 0)
    for _ in range(5):
        x, y = int(r() * T), int(r() * T)
        n = 5 + int(r() * 9)
        for _k in range(n):
            put(m, x, y, 0)
            x += 1
            y += (1 if r() < .5 else -1) if r() < .5 else 0
    return m


def grass(s):
    m, r = new(), rng(s)
    for y in range(T):
        for x in range(T):
            v = fbm(x / T * 8, y / T * 8, s, 2, 8)
            m[y * T + x] = 2 if v + (hsh(x, y, s) - .5) * .3 > .5 else 1
            if hsh(x, y, s + 3) < .05:
                m[y * T + x] = 0
    for _ in range(int(T * T * .11) + 1):
        x, y = int(r() * T), int(r() * T)
        n = 2 + int(r() * 3)
        for k in range(n):
            if k == n - 1:
                v = 4 if r() < .5 else 3
            elif k == 0:
                v = 1
            else:
                v = 2 + (1 if r() < .4 else 0)
            put(m, x - k, y + k, v)
    return m


def gravel(s):
    m, r = new(), rng(s)
    for y in range(T):
        for x in range(T):
            m[y * T + x] = 0 if hsh(x, y, s) < .35 else 1
    for _ in range(int(T * T * .07) + 1):
        x, y = int(r() * T), int(r() * T)
        b = 2 if r() < .5 else 3
        put(m, x, y, b)
        if r() < .5:
            put(m, x + 1, y, b); put(m, x, y + 1, 2)
        put(m, x - 1, y, 3); put(m, x + 1, y + 1, 0)
    return m


def snow(s):
    m = new()
    for y in range(T):
        for x in range(T):
            v, w = fbm(x / T * 4, y / T * 4, s, 3, 4), fbm(x / T * 8, y / T * 8, s + 3, 2, 8)
            band = math.sin(2 * math.pi * 3 * (x + 2 * y) / T + w * 7)
            i = jround(2.6 + (v - .5) * 3.4 + (hsh(x, y, s + 1) - .5) * .6)
            if band > .93:
                i = min(i, 2)
            elif band < -.9:
                i = max(i, 3)
            if hsh(x, y, s + 2) < .012:
                i = 4
            m[y * T + x] = clamp(i, 1, 4)
    return m


def ice(s):
    m, r = new(), rng(s)
    for y in range(T):
        for x in range(T):
            v = fbm(x / T * 3, y / T * 3, s, 2, 3)
            m[y * T + x] = 3 if v > .55 else 2 if v > .4 else 1
    for _ in range(26):
        x, y = int(r() * T), int(r() * T)
        n = 4 + int(r() * 10)
        for k in range(n):
            put(m, x + k, y - k, 3 if k % 7 == 6 else 4)
    for _ in range(6):
        x, y = int(r() * T), int(r() * T)
        n = 8 + int(r() * 14)
        for _k in range(n):
            put(m, x, y, 0)
            x += 1 if r() < .5 else 0
            y += 1 if r() < .6 else 0
    return m


def sand(s):
    m = new()
    for y in range(T):
        for x in range(T):
            w = fbm(x / T * 4, y / T * 4, s, 2, 4)
            ph = 2 * math.pi * 5 * (2 * x + y) / T + w * 9
            i = jround(2 + (fbm(x / T * 2, y / T * 2, s + 5, 2, 2) - .5) * 2.4 + (hsh(x, y, s + 1) - .5) * .7)
            if math.sin(ph) > .9:
                i = 4
            elif math.sin(ph - .55) > .92:
                i = 1
            m[y * T + x] = clamp(i, 0, 4)
    return m


def stone(s, size, mw, tones):
    """Piedras por celdas (adoquín, losas, barro cuarteado...)."""
    m, g = new(), max(2, jround(T / size))
    c, r, pts = T / g, rng(s), []
    for j in range(g):
        for i in range(g):
            pts.append(((i + .2 + .6 * r()) * c, (j + .2 + .6 * r()) * c, tones[0] + int(r() * (tones[1] - tones[0] + .99))))
    L = (-.95, .3)
    for y in range(T):
        for x in range(T):
            ci, cj = math.floor(x / c), math.floor(y / c)
            d1 = d2 = 1e9
            best, bx, by = None, 0.0, 0.0
            for dj in (-1, 0, 1):
                for di in (-1, 0, 1):
                    ii, jj = ci + di, cj + dj
                    p = pts[(jj % g) * g + (ii % g)]
                    dx = x - (p[0] + math.floor(ii / g) * T)
                    dy = y - (p[1] + math.floor(jj / g) * T)
                    d = math.sqrt(dx * dx + dy * dy)
                    if d < d1:
                        d2, d1, best, bx, by = d1, d, p, dx, dy
                    elif d < d2:
                        d2 = d
            e = d2 - d1
            if e < mw:
                m[y * T + x] = -1
                continue
            v = best[2]
            if e < mw + 2.2:
                ln = math.hypot(bx, by) or 1
                k = (bx * L[0] + by * L[1]) / ln
                if k > .35:
                    v += 1
                elif k < -.35:
                    v -= 1
            if hsh(x, y, s + 5) < .07:
                v += 1 if hsh(x, y, s + 6) < .5 else -1
            m[y * T + x] = clamp(v, 0, 4)
    return m


def cobble(s, size):
    return stone(s, size, max(1.1, size * .14), (1, 3))


def clay(s, size):
    return stone(s, size, 1, (2, 3))


# ---------- dibujos de los árboles ----------
def leaves(s):
    m, r = new(), rng(s)
    for y in range(T):
        for x in range(T):
            m[y * T + x] = 2 if fbm(x / T * 8, y / T * 8, s, 2, 8) + (hsh(x, y, s) - .5) * .25 > .5 else 1
    for _ in range(int(T * T * .09) + 1):
        x, y = int(r() * T), int(r() * T)
        put(m, x, y, 4 if r() < .4 else 3); put(m, x + 1, y, 3); put(m, x, y - 1, 2); put(m, x + 1, y - 1, 1)
    for _ in range(int(T * T * .03) + 1):
        put(m, int(r() * T), int(r() * T), 0)
    return m


def needles(s):
    m, r = new(), rng(s)
    for y in range(T):
        for x in range(T):
            m[y * T + x] = 1 if hsh(x, y, s) < .5 else 2
    for _ in range(int(T * T * .1) + 1):
        x, y = int(r() * T), int(r() * T)
        d = 1 if r() < .5 else -1
        put(m, x, y, 3); put(m, x + d, y - 1, 4 if r() < .3 else 3); put(m, x - d, y + 1, 0)
    return m


def bark(s):
    m = new()
    for y in range(T):
        for x in range(T):
            v = fbm(x / T * 16, y / T * 3, s, 2, 16)
            m[y * T + x] = 0 if vn(x * .5, y * .05, s + 3, 64) < .22 else clamp(jround(1 + v * 2.6 + (hsh(x, y, s) - .5) * .6), 1, 4)
    return m


def ribs(s):
    m = new()
    for y in range(T):
        for x in range(T):
            c = x % 4
            v = 1 if c == 0 else 3 if c == 1 else 2
            if hsh(x, y, s) < .035:
                v = 4
            if hsh(x, y, s + 1) < .03:
                v = 0
            m[y * T + x] = v
    return m


def tuft(s):
    """Mata de hierba de 12x10 (índice de rampa por píxel; -2 = vacío)."""
    W, H = 12, 10
    m, r = [-2] * (W * H), rng(s)
    for _ in range(7):
        bx = 2 + int(r() * 8)
        h = 3 + int(r() * 6)
        for k in range(h):
            v = clamp(1 + math.floor(k / h * 3.2) + (1 if r() < .2 else 0), 0, 4)
            if 0 <= bx < W:
                m[(H - 1 - k) * W + bx] = v
            if r() < .25:
                bx += 1 if r() < .5 else -1
    return m


def save(m, name, w=T, h=T):
    img = Image.new("L", (w, h))
    img.putdata([0 if v == -2 else (v + 1) * 50 for v in m] if w != T else [(v + 1) * 50 for v in m])
    path = os.path.join(ROOT, name)
    img.save(path)
    print("  ", os.path.relpath(path))


def save_tufts(path):
    """Las tres matas en una tira de 36x10 (gris = índice, alfa = hay mata)."""
    W, H = 12, 10
    img = Image.new("LA", (W * 3, H))
    for k in range(3):
        m = tuft(SEED * 5 + k)
        for y in range(H):
            for x in range(W):
                v = m[y * W + x]
                img.putpixel((k * W + x, y), (0, 0) if v == -2 else ((v + 1) * 50, 255))
    img.save(path)
    print("  ", os.path.relpath(path))


def main():
    os.makedirs(ROOT, exist_ok=True)
    # Semillas como en el laboratorio: capa i -> SEED * 5 + i + 1 (fondo, mancha 2, mancha 1, camino)
    s = [SEED * 5 + i + 1 for i in range(4)]
    print("Suelo:")
    save(dirt(s[0]), "dirt.png")
    save(snow(s[0]), "snow.png")
    save(sand(s[0]), "sand.png")
    save(gravel(s[1]), "gravel.png")
    save(ice(s[1]), "ice.png")
    save(grass(s[2]), "grass.png")
    save(dirt(s[2]), "dirt_patch.png")
    save(clay(s[2], 15), "clay_15.png")
    save(stone(s[2], 22, max(1.1, 22 * .14), (1, 3)), "slabs_22.png")
    for size in (8, 9, 13, 15, 16):
        save(cobble(s[3], size), "cobble_%d.png" % size)
    save(snow(s[3]), "snow_path.png")
    print("Árboles (una tira de 512x128: corteza, hojas, agujas, costillas de cactus):")
    strip = Image.new("L", (T * 4, T))
    for k, (fn, seed) in enumerate(((bark, SEED * 3 + 4), (leaves, SEED * 3 + 6), (needles, SEED * 3 + 7), (ribs, SEED * 3 + 4))):
        tile = Image.new("L", (T, T))
        tile.putdata([(v + 1) * 50 for v in fn(seed)])
        strip.paste(tile, (k * T, 0))
    strip.save(os.path.join(ROOT, "tree_patterns.png"))
    print("   assets/world/ground/tree_patterns.png")
    print("Matas:")
    save_tufts(os.path.join(ROOT, "tufts.png"))


if __name__ == "__main__":
    main()
