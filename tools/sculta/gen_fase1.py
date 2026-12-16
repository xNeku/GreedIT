# Genera los .sculta de las armas de la Fase 1 (láminas de Gemini en art_upgrade/reference/armas/<id>/).
# Ejecutar desde la raíz del repo: python3 tools/sculta/gen_fase1.py
# Ejes de siempre: Z = largo (origen = punto de agarre de la lámina), X = ancho (filo de las hachas a +X), Y = grosor.
# Arcos: Y = hacia la cuerda. Rifle: como gen_rifle.py (-Y = hacia la boca, Z = arriba). Metros.
import math

OUT = "tools/sculta/"

# --- paletas ---------------------------------------------------------------------------------------------------
IRON_DARK, IRON, IRON_EDGE, IRON_SHINE = "#2b2d30", "#5f6266", "#8e9195", "#b9bbbb"
BLACK, WOOD, BRASS, DARK_WOOD = "#1f1c1b", "#a8794c", "#b08d4a", "#4a3120"
C_BLACK, C_IRON, C_EDGE, C_RUST, C_BRASS = "#22201e", "#4a4540", "#736b61", "#5c321d", "#a07c3b"


def col(h: str) -> str:
    return "(" + ", ".join(f"{int(h[i:i + 2], 16) / 255:.3f}" for i in (1, 3, 5)) + ")"


def M(name: str, h: str) -> str:
    return f'mat("{name}", color={col(h)})'


def f4(v: float) -> str:
    return f"{v:.4f}"


def pts(p) -> str:
    return "[" + ", ".join(f"({f4(a)}, {f4(b)})" for a, b in p) + "]"


def flat(p, t: float, y: float = 0.0) -> str:
    """Polígono en el plano XZ (puntos (x, z)) con grosor t en Y."""
    s = f"extrude2d({pts(p)}, {f4(-t / 2)}, {f4(t / 2)}) | rot(90, 0, 0)"
    return s + (f" | move(0, {f4(y)}, 0)" if y else "")


def box(w, d, h, x=0.0, y=0.0, z=0.0) -> str:
    return f"box({f4(w)}, {f4(d)}, {f4(h)}, at=({f4(x)}, {f4(y)}, {f4(z)}))"


def boxes(w, d, h, at) -> str:
    return f"box({f4(w)}, {f4(d)}, {f4(h)}, at=[" + ", ".join(f"({f4(x)}, {f4(y)}, {f4(z)})" for x, y, z in at) + "])"


def cyl(r, z0, z1, segs=8) -> str:
    return f"cyl({f4(r)}, {f4(z1 - z0)}, segs={segs}, z0={f4(z0)})"


def rings(r, h, zs, segs=8) -> str:
    return f"cyl({f4(r)}, {f4(h)}, segs={segs}, at=[" + ", ".join(f"(0, 0, {f4(z - h / 2)})" for z in zs) + "])"


def rev(profile, segs=10) -> str:
    return f"revolve({pts(profile)}, segs={segs})"


class Model:
    def __init__(self, title: str):
        self.lines = [f"# {title} (lámina de Gemini). Lo genera tools/sculta/gen_fase1.py."]

    def part(self, name: str, expr: str, mat: str) -> None:
        self.lines.append(f"{name} = {expr}\n  | {mat}")

    def save(self, wid: str) -> None:
        open(OUT + wid + ".sculta", "w").write("\n".join(self.lines) + "\n")


def blade_outline(z0, z1, prof, inset=0.0, teeth=None):
    """prof = [(f, media anchura)] de f=0 (base) a f=1 (punta). teeth = (f0, f1, n, hondo) en el lado izquierdo."""
    L = z1 - z0
    right, left = [], []
    for f, hw in prof:
        w = max(hw - inset, 0.0008)
        z = z0 + f * (L - inset * 2.5)
        right.append((w, z))
        left.append((-w, z))
    if teeth:
        a, b, n, depth = teeth
        new_left = []
        for (x, z) in left:
            f = (z - z0) / L
            if a <= f <= b:
                continue
            new_left.append((x, z))
        za, zb = z0 + a * L, z0 + b * L
        hw_at = lambda z: next(abs(x) for x, zz in left if zz >= z) if any(zz >= z for _, zz in left) else 0.001
        tooth = []
        for i in range(n):
            zt = za + (zb - za) * i / n
            zm = za + (zb - za) * (i + 0.5) / n
            tooth.append((-hw_at(zt), zt))
            tooth.append((-(hw_at(zm) - depth), zm))
        tooth.append((-hw_at(zb), zb))
        new_left = [p for p in new_left if p[1] < za] + tooth + [p for p in new_left if p[1] > zb]
        left = new_left
    tip = (0.0, z1 - inset * 2.5)
    return right[:-1] + [tip] + list(reversed(left[:-1]))


def metal_blade(m: Model, z0, z1, prof, th, teeth=None, fuller=None, colors=(IRON, IRON_EDGE, IRON_SHINE, IRON_DARK)):
    plate, edge, shine, dark = colors
    m.part("blade_shine", flat(blade_outline(z0, z1, prof, 0.0, teeth), th * 0.35), M("brillo", shine))
    m.part("blade_edge", flat(blade_outline(z0, z1, prof, 0.003, teeth), th * 0.7), M("filo", edge))
    m.part("blade", flat(blade_outline(z0, z1, prof, 0.007), th), M("hierro", plate))
    if fuller:
        fw, fz0, fz1 = fuller
        m.part("fuller", box(fw, th * 1.05, fz1 - fz0, z=(fz0 + fz1) / 2), M("hierro_oscuro", dark))


def spiral(m: Model, name, r, z0, z1, n, h, color, name_mat):
    zs = [z0 + (z1 - z0) * (i + 0.5) / n for i in range(n)]
    m.part(name, rings(r, h, zs), M(name_mat, color))


# --- Daga I ------------------------------------------------------------------------------------------------------
def daga_1():
    m = Model("Daga I: hierro limpio, medio dentada")
    m.part("pommel", rev([(0.0, -0.064), (0.008, -0.062), (0.012, -0.054), (0.009, -0.044), (0.0, -0.042)], 8), M("hierro", IRON))
    m.part("grip", cyl(0.0105, -0.043, 0.043), M("cuero_negro", BLACK))
    spiral(m, "grip_band", 0.0115, -0.04, 0.04, 5, 0.004, IRON_DARK, "hierro_oscuro")
    m.part("guard", box(0.072, 0.014, 0.014, z=0.049), M("hierro_oscuro", IRON_DARK))
    m.part("guard_rivets", boxes(0.005, 0.016, 0.005, [(-0.024, 0, 0.049), (0.024, 0, 0.049)]), M("brillo", IRON_SHINE))
    prof = [(0.0, 0.014), (0.35, 0.014), (0.6, 0.012), (0.85, 0.007), (1.0, 0.0)]
    metal_blade(m, 0.056, 0.276, prof, 0.005, teeth=(0.08, 0.5, 5, 0.004), fuller=(0.004, 0.06, 0.19))
    m.save("daga_1")


# --- Espada I ----------------------------------------------------------------------------------------------------
def espada_1():
    m = Model("Espada I: espada de una mano de hierro limpio")
    m.part("pommel", cyl(0.025, -0.009, 0.009, 10) + " | rot(90, 0, 0) | move(0, 0, -0.089)", M("hierro", IRON))
    m.part("pommel_dot", cyl(0.011, -0.0105, 0.0105, 8) + " | rot(90, 0, 0) | move(0, 0, -0.089)", M("brillo", IRON_SHINE))
    m.part("grip", cyl(0.0135, -0.066, 0.062), M("cuero_negro", BLACK))
    spiral(m, "grip_band", 0.0145, -0.06, 0.056, 6, 0.005, IRON_DARK, "hierro_oscuro")
    m.part("guard", flat([(-0.1, 0.056), (-0.085, 0.072), (-0.06, 0.08), (0.06, 0.08), (0.085, 0.072), (0.1, 0.056),
                          (0.096, 0.052), (0.06, 0.062), (-0.06, 0.062), (-0.096, 0.052)], 0.022, 0), M("hierro_oscuro", IRON_DARK))
    m.part("guard_shine", box(0.12, 0.024, 0.004, z=0.077), M("brillo", IRON_SHINE))
    prof = [(0.0, 0.03), (0.75, 0.027), (0.9, 0.018), (1.0, 0.0)]
    metal_blade(m, 0.08, 0.786, prof, 0.008, fuller=(0.009, 0.09, 0.62))
    m.save("espada_1")


# --- Espadón I ---------------------------------------------------------------------------------------------------
def espadon_1():
    m = Model("Espadón I: a dos manos, recazo de cuero negro")
    m.part("pommel", rev([(0.0, -0.247), (0.012, -0.245), (0.02, -0.225), (0.016, -0.192), (0.0, -0.187)], 8), M("hierro", IRON))
    m.part("grip", cyl(0.017, -0.19, 0.104), M("cuero_negro", BLACK))
    spiral(m, "grip_band", 0.018, -0.18, 0.09, 9, 0.006, IRON_DARK, "hierro_oscuro")
    m.part("grip_ring", rings(0.019, 0.01, [-0.06]), M("hierro", IRON_EDGE))
    m.part("guard", flat([(-0.17, 0.104), (-0.16, 0.134), (0.16, 0.134), (0.17, 0.104)], 0.03), M("hierro_oscuro", IRON_DARK))
    m.part("guard_rivets", boxes(0.008, 0.032, 0.008, [(-0.11, 0, 0.119), (0.11, 0, 0.119)]), M("brillo", IRON_SHINE))
    m.part("ricasso", box(0.06, 0.016, 0.14, z=0.204), M("cuero_negro", BLACK))
    m.part("ricasso_lines", boxes(0.062, 0.018, 0.005, [(0, 0, 0.15 + i * 0.03) for i in range(4)]), M("hierro_oscuro", IRON_DARK))
    m.part("ricasso_cap", box(0.07, 0.018, 0.012, z=0.278), M("hierro_oscuro", IRON_DARK))
    prof = [(0.0, 0.05), (0.82, 0.046), (0.93, 0.03), (1.0, 0.0)]
    metal_blade(m, 0.284, 1.253, prof, 0.011, fuller=(0.016, 0.31, 1.0))
    m.save("espadon_1")


# --- Martillo I --------------------------------------------------------------------------------------------------
def martillo_1():
    m = Model("Martillo I: cabeza de hierro con pico, langets y mango de madera clara")
    m.part("haft", cyl(0.016, -0.15, 0.55), M("madera", WOOD))
    m.part("butt", cyl(0.018, -0.162, -0.142), M("hierro", IRON))
    m.part("grip", cyl(0.0175, -0.09, 0.09), M("banda_negra", IRON_DARK))
    spiral(m, "grip_lines", 0.0182, -0.085, 0.085, 6, 0.004, BLACK, "cuero_negro")
    m.part("langets", boxes(0.006, 0.02, 0.22, [(0.017, 0, 0.438), (-0.017, 0, 0.438)]), M("hierro", IRON))
    m.part("langet_rivets", boxes(0.008, 0.012, 0.008, [(s * 0.019, 0, z) for s in (1, -1) for z in (0.36, 0.44, 0.52)]), M("brillo", IRON_SHINE))
    m.part("collar", box(0.04, 0.034, 0.03, z=0.535), M("hierro_oscuro", IRON_DARK))
    m.part("head", box(0.07, 0.08, 0.09, x=0.0, z=0.594), M("hierro_oscuro", IRON_DARK))
    m.part("face", box(0.05, 0.072, 0.082, x=0.06, z=0.594), M("hierro", IRON))
    m.part("face_rim", box(0.012, 0.08, 0.09, x=0.09, z=0.594), M("cara", IRON_EDGE))
    m.part("pick", flat([(-0.035, 0.574), (-0.16, 0.596), (-0.035, 0.618)], 0.03), M("pico", IRON_EDGE))
    m.part("pick_shine", flat([(-0.1, 0.594), (-0.16, 0.596), (-0.1, 0.6)], 0.034), M("brillo", IRON_SHINE))
    m.part("spike", "cone(0.012, 0.001, 0.03) | move(0, 0, 0.639)", M("pico", IRON_EDGE))
    m.save("martillo_1")


# --- Garrote I ---------------------------------------------------------------------------------------------------
def garrote_1():
    m = Model("Garrote I: maza de seis aletas")
    m.part("pommel", rev([(0.0, -0.135), (0.014, -0.133), (0.02, -0.122), (0.015, -0.11), (0.0, -0.11)], 8), M("hierro", IRON))
    m.part("grip", cyl(0.016, -0.112, 0.1), M("cuero_negro", IRON_DARK))
    spiral(m, "grip_lines", 0.0168, -0.1, 0.09, 7, 0.004, BLACK, "cuero")
    m.part("ring", cyl(0.019, 0.1, 0.12), M("laton", BRASS))
    m.part("shaft", cyl(0.012, 0.118, 0.36), M("hierro", IRON))
    m.part("shaft_shine", box(0.004, 0.026, 0.22, x=0.006, z=0.24), M("filo", IRON_EDGE))
    m.part("collar", cyl(0.02, 0.335, 0.36), M("hierro_oscuro", IRON_DARK))
    m.part("core", cyl(0.022, 0.355, 0.548, 8), M("hierro_oscuro", IRON_DARK))
    fl = [(0.015, 0.358), (0.05, 0.378), (0.075, 0.42), (0.075, 0.49), (0.05, 0.53), (0.015, 0.548)]
    fl_s = [(0.06, 0.4), (0.077, 0.42), (0.077, 0.49), (0.06, 0.51)]
    for i in range(6):
        a = i * 60
        m.part(f"flange{i}", flat(fl, 0.012) + f" | rot(0, 0, {a})", M("aleta", IRON_EDGE if i % 2 == 0 else IRON))
        m.part(f"flange{i}_shine", flat(fl_s, 0.008) + f" | rot(0, 0, {a})", M("brillo", IRON_SHINE))
    m.part("spike", "cone(0.016, 0.001, 0.022) | move(0, 0, 0.546)", M("filo", IRON_EDGE))
    m.save("garrote_1")


# --- Hachas ------------------------------------------------------------------------------------------------------
def hacha_1():
    m = Model("Hacha I: media luna con agujero, mango largo de madera clara")
    m.part("haft", cyl(0.0225, -0.37, 0.69), M("madera", WOOD))
    m.part("butt", rev([(0.0, -0.41), (0.016, -0.405), (0.024, -0.385), (0.024, -0.37), (0.0, -0.37)], 8), M("hierro", IRON))
    m.part("band", cyl(0.024, -0.1, 0.1), M("banda_negra", IRON_DARK))
    spiral(m, "band_lines", 0.0248, -0.09, 0.09, 6, 0.004, BLACK, "cuero_negro")
    m.part("eye", box(0.075, 0.058, 0.16, x=-0.004, z=0.52), M("hierro_oscuro", IRON_DARK))
    m.part("eye_rivets", boxes(0.01, 0.062, 0.01, [(0.0, 0, 0.56), (0.0, 0, 0.48)]), M("brillo", IRON_SHINE))
    m.part("back", flat([(-0.04, 0.46), (-0.065, 0.48), (-0.065, 0.56), (-0.04, 0.58)], 0.05), M("hierro_oscuro", IRON_DARK))
    shape = lambda d: [(0.03, 0.6 - d), (0.13, 0.64 - d), (0.24 - d, 0.685 - d * 1.5), (0.275 - d, 0.6), (0.29 - d, 0.52),
                       (0.275 - d, 0.44), (0.24 - d, 0.355 + d * 1.5), (0.13, 0.4 + d), (0.03, 0.44 + d)]
    hole = "cyl(0.039, 0.1, segs=10, axis=y) | move(0.15, -0.05, 0.52)"
    m.part("head_shine", flat(shape(0.0), 0.006) + f" | cut({hole})", M("brillo", IRON_SHINE))
    m.part("head_edge", flat(shape(0.012), 0.012) + f" | cut({hole})", M("filo", IRON_EDGE))
    m.part("head", flat(shape(0.04), 0.02) + f" | cut({hole})", M("hierro", IRON))
    m.save("hacha_1")


def hacha_pequena_1():
    m = Model("Hacha pequeña I: cabeza en barba con pico, mango de madera clara algo curvado")
    haft = [(-0.012, -0.105), (0.016, -0.1), (0.01, -0.04), (0.004, 0.05), (0.012, 0.15), (0.012, 0.345),
            (-0.012, 0.345), (-0.012, 0.15), (-0.02, 0.05), (-0.016, -0.04)]
    m.part("haft", flat(haft, 0.026), M("madera", WOOD))
    m.part("band", flat([(-0.019, -0.05), (0.012, -0.05), (0.009, 0.05), (-0.021, 0.05)], 0.029), M("banda_negra", IRON_DARK))
    m.part("band_lines", boxes(0.034, 0.031, 0.004, [(-0.004, 0, -0.035 + i * 0.022) for i in range(4)]), M("cuero_negro", BLACK))
    m.part("eye", box(0.04, 0.03, 0.065, z=0.28), M("hierro_oscuro", IRON_DARK))
    m.part("eye_rivets", boxes(0.007, 0.034, 0.007, [(0.0, 0, 0.295), (0.0, 0, 0.265)]), M("brillo", IRON_SHINE))
    m.part("spike", flat([(-0.018, 0.268), (-0.075, 0.282), (-0.018, 0.3)], 0.02), M("filo", IRON_EDGE))
    shape = lambda d: [(0.018, 0.305 - d), (0.06, 0.315 - d), (0.1 - d, 0.33 - d * 1.5), (0.108 - d, 0.29), (0.104 - d, 0.24),
                       (0.09 - d, 0.19 + d * 1.5), (0.055, 0.22 + d), (0.018, 0.255 + d)]
    m.part("head_shine", flat(shape(0.0), 0.005), M("brillo", IRON_SHINE))
    m.part("head_edge", flat(shape(0.008), 0.01), M("filo", IRON_EDGE))
    m.part("head", flat(shape(0.025), 0.016), M("hierro", IRON))
    m.save("hacha_pequena_1")


# --- Lanza cutre -------------------------------------------------------------------------------------------------
def lanza_1():
    m = Model("Lanza cutre: asta tosca, punta de hierro ennegrecido atada con cordel")
    m.part("shaft", cyl(0.018, -0.715, 0.56), M("madera", C_RUST))
    m.part("grain", boxes(0.004, 0.037, 0.3, [(0.008, 0, -0.35), (-0.007, 0, 0.3)]), M("vetas", C_BLACK))
    m.part("grip", cyl(0.0195, -0.06, 0.06), M("cuero", C_BLACK))
    m.part("butt", rev([(0.0, -0.82), (0.012, -0.815), (0.022, -0.715), (0.0, -0.715)], 6), M("chapa", C_IRON))
    m.part("socket", cyl(0.02, 0.53, 0.62), M("chapa", C_IRON))
    spiral(m, "lashing", 0.021, 0.535, 0.615, 4, 0.008, C_BRASS, "cordel")
    leaf = lambda d: [(0.0, 0.6 + d), (0.03 - d, 0.66), (0.035 - d, 0.72), (0.022 - d, 0.8), (0.0, 0.88 - d * 2),
                      (-0.022 + d, 0.8), (-0.035 + d, 0.72), (-0.03 + d, 0.66)]
    m.part("head_edge", flat(leaf(0.0), 0.005), M("filo", C_EDGE))
    m.part("head", flat(leaf(0.008), 0.012), M("hierro", C_IRON))
    m.part("head_spine", box(0.008, 0.014, 0.2, z=0.72), M("hierro_negro", C_BLACK))
    m.part("rust", boxes(0.02, 0.0135, 0.025, [(-0.012, 0, 0.7), (0.014, 0, 0.75)]), M("oxido", C_RUST))
    m.save("lanza_1")


# --- Varas -------------------------------------------------------------------------------------------------------
def vara_1():
    m = Model("Vara I: bō de madera oscura con casquillos y anillos de hierro")
    m.part("shaft", cyl(0.018, -0.79, 0.79), M("madera", DARK_WOOD))
    m.part("caps", rings(0.021, 0.13, [-0.735, 0.735]), M("hierro", IRON))
    m.part("cap_shine", boxes(0.005, 0.044, 0.11, [(0.016, 0, -0.735), (0.016, 0, 0.735)]), M("filo", IRON_EDGE))
    m.part("cap_rivets", boxes(0.008, 0.046, 0.008, [(0, 0, -0.72), (0, 0, 0.72)]), M("brillo", IRON_SHINE))
    m.part("rings", rings(0.022, 0.025, [-0.27, 0.27]), M("hierro", IRON))
    m.part("band", cyl(0.0195, -0.14, 0.14), M("banda_negra", IRON_DARK))
    spiral(m, "band_lines", 0.0202, -0.13, 0.13, 7, 0.004, BLACK, "cuero_negro")
    m.part("band_rings", rings(0.021, 0.01, [-0.145, 0.145]), M("filo", IRON_EDGE))
    m.save("vara_1")


def vara_madera():
    m = Model("Vara de madera: bō tallado con vendas y cáñamo")
    m.part("shaft", rev([(0.0, -0.8), (0.011, -0.798), (0.013, -0.76), (0.018, 0.0), (0.013, 0.76), (0.011, 0.798), (0.0, 0.8)], 8),
           M("madera", "#5b3a20"))
    m.part("tips", rings(0.0135, 0.05, [-0.775, 0.775]), M("puntas", "#2a190e"))
    m.part("bevel", boxes(0.004, 0.03, 0.4, [(0.014, 0, -0.42), (0.014, 0, 0.42)]), M("bisel", "#81572f"))
    m.part("wraps", rings(0.0195, 0.3, [0.0]) + " | add(" + rings(0.016, 0.1, [-0.62, 0.62]) + ")", M("vendas", C_EDGE))
    m.part("wrap_lines", rings(0.0202, 0.005, [-0.12 + i * 0.04 for i in range(7)]), M("puntas", "#2a190e"))
    m.part("hemp", rings(0.021, 0.012, [-0.15, 0.15]) + " | add(" + rings(0.0175, 0.01, [-0.67, -0.57, 0.57, 0.67]) + ")",
           M("canamo", C_BRASS))
    m.save("vara_madera")


# --- Arcos (Z = largo, Y = hacia la cuerda) ----------------------------------------------------------------------
def bow_curve(z, half, depth, recurve=0.0):
    a = abs(z) / half
    y = depth * a ** 1.8
    if recurve and a > 0.78:
        y += recurve * ((a - 0.78) / 0.22) ** 2
    return y


def bow_sec(z, w, t, y):
    p = [(w / 2, y), (w / 2, y + t * 0.4), (w * 0.3, y + t / 2), (-w * 0.3, y + t / 2), (-w / 2, y + t * 0.4), (-w / 2, y),
         (-w * 0.3, y - t / 2), (w * 0.3, y - t / 2)]
    return f"({f4(z)}, {pts(p)})"


def bow_limb(sign, z_from, z_to, half, depth, rec, w0, w1, t0, t1, dy=0.0, n=8):
    secs = []
    for i in range(n + 1):
        f = i / n
        z = sign * (z_from + (z_to - z_from) * f)
        secs.append(bow_sec(z, w0 + (w1 - w0) * f, t0 + (t1 - t0) * f, bow_curve(z, half, depth, rec) + dy))
    if sign < 0:
        secs.reverse()
    return "loft([" + ", ".join(secs) + "], segs=8)"


def bow_parts(m, half, depth, rec, grip, w0, w1, t0, t1, wood, back=None, tips=None, tip_len=0.0):
    zt = half - tip_len if tips else half
    for s, nm in ((1, "up"), (-1, "down")):
        m.part(f"limb_{nm}", bow_limb(s, grip * 0.9, zt, half, depth, rec, w0, w1, t0, t1), wood)
        if back:
            m.part(f"back_{nm}", bow_limb(s, grip * 0.9, zt, half, depth, rec, w0 * 0.75, w1 * 0.75, t0 * 0.4, t1 * 0.4, -t0 * 0.35), back)
        if tips:
            m.part(f"tip_{nm}", bow_limb(s, zt - 0.005, half, half, depth, rec, w1 * 1.05, w1 * 0.8, t1 * 1.1, t1, n=3), tips)
    tip_y = bow_curve(half, half, depth, rec)
    return tip_y


def arco_1():
    m = Model("Arco I: recurvo de madera clara con puntas y pletina de hierro")
    half, depth, rec = 0.65, 0.12, 0.06
    tip_y = bow_parts(m, half, depth, rec, 0.12, 0.05, 0.026, 0.034, 0.02, M("madera", WOOD), tips=M("hierro", IRON), tip_len=0.12)
    m.part("riser", box(0.054, 0.04, 0.24), M("hierro", IRON))
    m.part("riser_edge", boxes(0.056, 0.042, 0.012, [(0, 0, -0.114), (0, 0, 0.114)]), M("filo", IRON_EDGE))
    m.part("grip", box(0.058, 0.046, 0.16), M("banda_negra", IRON_DARK))
    m.part("grip_lines", boxes(0.06, 0.048, 0.004, [(0, 0, -0.06 + i * 0.03) for i in range(5)]) + " | rot(0, 0, 0)", M("cuero_negro", BLACK))
    m.part("rivets", boxes(0.01, 0.044, 0.01, [(0, 0, -0.1), (0, 0, 0.1)]), M("brillo", IRON_SHINE))
    m.part("bowstring", box(0.008, 0.008, 2 * half - 0.05, y=tip_y), M("cuerda", IRON_SHINE))
    m.save("arco_1")


def arco_cutre():
    m = Model("Arco cutre: madera tosca con chapas clavadas y cuerda de tripa")
    half, depth = 0.55, 0.17
    tip_y = bow_parts(m, half, depth, 0.0, 0.09, 0.048, 0.022, 0.04, 0.02, M("madera", C_RUST))
    m.part("grip", box(0.054, 0.048, 0.18), M("cuero", C_BLACK))
    m.part("wire", boxes(0.058, 0.052, 0.014, [(0, 0, -0.09), (0, 0, 0.09)]), M("laton", C_BRASS))
    m.part("grip_lines", boxes(0.056, 0.05, 0.004, [(0, 0, -0.06 + i * 0.03) for i in range(5)]), M("madera", C_RUST))
    for s, nm in ((1, "up"), (-1, "down")):
        z = s * 0.3
        y = bow_curve(z, half, depth) - 0.012
        m.part(f"patch_{nm}", box(0.05, 0.012, 0.13, y=y, z=z) + f" | rot({-s * 18}, 0, 0)", M("chapa", C_IRON))
        m.part(f"nails_{nm}", boxes(0.008, 0.016, 0.008, [(0, y, z - 0.04), (0, y, z + 0.04)]), M("laton", C_BRASS))
        zk = s * 0.43
        m.part(f"knot_{nm}", box(0.04, 0.014, 0.018, y=bow_curve(zk, half, depth) - 0.01, z=zk), M("nudos", C_BLACK))
    m.part("bowstring", box(0.007, 0.007, 2 * half - 0.04, y=tip_y), M("tripa", C_EDGE))
    m.save("arco_cutre")


def arco_pesado_1():
    m = Model("Arco pesado I: palas de hierro con refuerzos y agarre ancho de cuero negro")
    half, depth = 0.85, 0.26
    tip_y = bow_parts(m, half, depth, 0.0, 0.15, 0.06, 0.03, 0.05, 0.024, M("hierro", IRON), back=M("dorso", IRON_EDGE))
    m.part("grip", box(0.066, 0.06, 0.28), M("cuero_negro", BLACK))
    m.part("grip_lines", boxes(0.068, 0.062, 0.005, [(0, 0, -0.11 + i * 0.044) for i in range(6)]), M("banda_negra", IRON_DARK))
    m.part("shelf", box(0.08, 0.07, 0.016, y=0.006, z=0.148), M("dorso", IRON_EDGE))
    for s, nm in ((1, "up"), (-1, "down")):
        zs = [s * z for z in (0.3, 0.48, 0.66)]
        m.part(f"reinf_{nm}", boxes(0.062, 0.05, 0.05, [(0, bow_curve(z, half, depth), z) for z in zs]), M("refuerzo", IRON_DARK))
        m.part(f"rivets_{nm}", boxes(0.01, 0.054, 0.01, [(0, bow_curve(z, half, depth), z) for z in zs]), M("brillo", IRON_SHINE))
    m.part("bowstring", box(0.009, 0.009, 2 * half - 0.05, y=tip_y), M("cuerda", IRON_SHINE))
    m.save("arco_pesado_1")


# --- Rifle I (ejes de gen_rifle.py) ------------------------------------------------------------------------------
def P(f, u, s=0.0):
    return f"({f4(s)}, {f4(-f)}, {f4(u)})"


def B(s_w, f_l, u_h, f, u, s=0.0):
    return f"box({f4(s_w)}, {f4(f_l)}, {f4(u_h)}, at={P(f, u, s)})"


def side_poly(p, half):
    return "extrude2d([" + ", ".join(f"({f4(-u)}, {f4(-f)})" for f, u in p) + f"], {f4(-half)}, {f4(half)}) | rot(0, 90, 0)"


def rifle_1():
    m = Model("Rifle I: cerrojo de hierro, culata recta de madera clara (-Y = hacia la boca, Z = arriba)")
    stock = [(-0.3, 0.0), (0.0, -0.01), (0.1, 0.004), (0.4, 0.004), (0.4, -0.022), (0.1, -0.026), (0.0, -0.045), (-0.3, -0.1)]
    m.part("stock", side_poly(stock, 0.019), M("madera", WOOD))
    m.part("butt_plate", side_poly([(-0.318, 0.004), (-0.298, 0.002), (-0.298, -0.104), (-0.318, -0.11)], 0.021), M("cantonera", IRON_DARK))
    m.part("receiver", B(0.032, 0.16, 0.03, 0.12, 0.012), M("caja", IRON_DARK))
    m.part("barrel", f"cyl(0.011, 0.6, segs=8, z0=0.18) | rot(90, 0, 0) | move(0, 0, 0.012)", M("hierro", IRON))
    m.part("barrel_top", B(0.012, 0.6, 0.006, 0.48, 0.021), M("filo", IRON_EDGE))
    m.part("muzzle", f"cyl(0.013, 0.02, segs=8, z0=0.765) | rot(90, 0, 0) | move(0, 0, 0.012)", M("caja", IRON_DARK))
    m.part("bolt", B(0.02, 0.1, 0.012, 0.1, 0.028), M("filo", IRON_EDGE))
    m.part("bolt_arm", B(0.05, 0.008, 0.008, 0.06, 0.03, 0.028), M("filo", IRON_EDGE))
    m.part("bolt_knob", f"cyl(0.011, 0.02, segs=8, axis=y) | move(0.055, -0.06, 0.03)", M("brillo", IRON_SHINE))
    m.part("trigger_guard", B(0.008, 0.07, 0.006, 0.07, -0.072) + f" | add({B(0.008, 0.006, 0.04, 0.035, -0.05)}) | add({B(0.008, 0.006, 0.04, 0.105, -0.05)})"
           + f" | add({B(0.006, 0.006, 0.03, 0.07, -0.045)})", M("caja", IRON_DARK))
    m.part("bands", B(0.042, 0.018, 0.048, 0.3, -0.004) + f" | add({B(0.042, 0.018, 0.048, 0.55, -0.004)})", M("abrazadera", IRON_DARK))
    m.part("sight", side_poly([(0.75, 0.022), (0.775, 0.022), (0.762, 0.04)], 0.004), M("caja", IRON_DARK))
    m.save("rifle_1")


# --- Lanzables (Z = arriba / eje de giro) ------------------------------------------------------------------------
def bomba_1():
    m = Model("Bomba I: esfera negra con mecha (más simple que la lámina, lo pidió el dueño)")
    r = 0.085
    prof = [(r * math.sin(a), -r * math.cos(a)) for a in [i * math.pi / 8 for i in range(9)]]
    prof[0] = (0.0, -r)
    prof[-1] = (0.0, r)
    m.part("body", rev(prof, 12), M("hierro_negro", BLACK))
    m.part("neck", cyl(0.02, 0.07, 0.098, 10), M("cuello", IRON_DARK))
    m.part("fuse", "cyl(0.005, 0.06, segs=6, z0=0.0) | rot(18, 0, 0) | move(0, 0, 0.095)", M("mecha", "#c8b089"))
    m.save("bomba_1")


def granada_1():
    m = Model("Granada I: cuerpo ovalado de hierro con gajos, palanca y anilla")
    rx, rz = 0.032, 0.047
    prof = [(rx * math.sin(a), -rz * math.cos(a)) for a in [i * math.pi / 8 for i in range(9)]]
    prof[0] = (0.0, -rz)
    prof[-1] = (0.0, rz)
    m.part("body", rev(prof, 12), M("hierro", IRON))
    m.part("grooves", rings(0.0305, 0.004, [-0.03, 0.0, 0.03]) + " | add(" + rings(0.0325, 0.004, [-0.015, 0.015]) + ")", M("surcos", IRON_DARK))
    ribs = [(0.031 * math.cos(a), 0.031 * math.sin(a), 0.0) for a in [i * math.pi / 3 for i in range(6)]]
    m.part("ribs", boxes(0.004, 0.004, 0.07, ribs), M("surcos", IRON_DARK))
    m.part("neck", cyl(0.016, 0.044, 0.058, 10), M("surcos", IRON_DARK))
    m.part("cap", box(0.04, 0.03, 0.014, z=0.064), M("palanca", IRON_EDGE))
    m.part("lever", flat([(0.012, 0.072), (0.03, 0.068), (0.04, 0.0), (0.034, -0.02), (0.028, 0.0), (0.02, 0.062), (0.012, 0.064)], 0.012),
           M("palanca", IRON_EDGE))
    m.part("lever_shine", box(0.004, 0.014, 0.06, x=0.038, z=0.03), M("brillo", IRON_SHINE))
    m.part("pin_ring", "pipe(0.011, 0.007, 0.004, segs=10) | rot(90, 0, 0) | move(-0.03, 0, 0.066)", M("laton", BRASS))
    m.save("granada_1")


def estrella_ninja_1():
    m = Model("Estrella ninja I: cuatro puntas de hierro ennegrecido con aro de latón (plana en XY, grosor en Z)")
    pt = lambda a, r: (r * math.cos(math.radians(a)), r * math.sin(math.radians(a)))
    star = lambda R, r: [pt(a, R if i % 2 == 0 else r) for i, a in enumerate(range(0, 360, 45))]
    hole = "cyl(0.0075, 0.02, segs=12, z0=-0.01)"
    m.lines.append(f"edge = extrude2d({pts(star(0.06, 0.02))}, -0.0012, 0.0012) | cut({hole})\n  | {M('filo', C_EDGE)}")
    m.lines.append(f"star = extrude2d({pts(star(0.05, 0.022))}, -0.0025, 0.0025) | cut({hole})\n  | {M('hierro', C_IRON)}")
    m.lines.append(f"core = extrude2d({pts([pt(a, 0.026) for a in (0, 90, 180, 270)])}, -0.003, 0.003) | rot(0, 0, 45) | cut({hole})\n"
                   f"  | {M('hierro_negro', C_BLACK)}")
    m.lines.append(f"ring = pipe(0.012, 0.0075, 0.0072, segs=12, z0=-0.0036)\n  | {M('laton', C_BRASS)}")
    m.lines.append(f"rust = box(0.012, 0.008, 0.0062, at=(0.004, 0.03, 0)) | rot(0, 0, 20) | add(box(0.012, 0.007, 0.0062, at=(0.028, -0.01, 0)))\n"
                   f"  | {M('oxido', C_RUST)}")
    m.save("estrella_ninja_1")


for fn in (daga_1, espada_1, espadon_1, martillo_1, garrote_1, hacha_1, hacha_pequena_1, lanza_1, vara_1, vara_madera,
           arco_1, arco_cutre, arco_pesado_1, rifle_1, bomba_1, granada_1, estrella_ninja_1):
    fn()
print("ok")
