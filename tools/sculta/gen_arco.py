# Genera tools/sculta/arco_madera.sculta (ejecutar desde la raíz del repo): los brazos del arco son lofts cuyas
# secciones siguen la curva. Las palas son más gruesas que en la lámina (0,032 m) para que se lean en la vista isométrica. Z = largo (origen = centro del agarre), Y = hacia la cuerda (+Y), X = ancho. Metros.
HALF, GRIP, DEPTH = 0.675, 0.105, 0.2

def curve_y(z: float) -> float:
    return DEPTH * (abs(z) / HALF) ** 1.8

def sec(z: float, w: float, t: float, dy: float) -> str:
    y = curve_y(z) + dy
    pts = [(w / 2, y), (w / 2, y + t * 0.4), (w * 0.3, y + t / 2), (-w * 0.3, y + t / 2), (-w / 2, y + t * 0.4), (-w / 2, y), (-w * 0.3, y - t / 2), (w * 0.3, y - t / 2)]
    return f"({z:.4f}, [" + ", ".join(f"({a:.4f}, {b:.4f})" for a, b in pts) + "])"

def limb(sign: int, w0: float, t0: float, dy: float) -> str:
    n = 9
    secs = []
    for i in range(n + 1):
        f = i / n
        z = sign * (GRIP * 0.9 + (HALF - GRIP * 0.9) * f)
        w = w0 + (0.026 - w0) * f
        secs.append(sec(z, w, t0 * (1 - 0.45 * f), dy))
    if sign < 0:
        secs.reverse()
    return "loft([" + ", ".join(secs) + "], segs=8)"

s = ["# Arco de madera (lámina de Gemini). Lo genera tools/sculta/gen_arco.py. Z = largo (origen = centro del agarre),",
     "# Y = hacia la cuerda, X = ancho. Metros.",
     "_knot = (0.165, 0.098, 0.055)\n_wood = (0.357, 0.227, 0.125)\n_back = (0.506, 0.341, 0.184)\n_hemp = (0.627, 0.486, 0.231)\n_string = (0.451, 0.420, 0.380)",
     f"limb_up = {limb(1, 0.052, 0.04, 0.0)}\n  | mat(\"madera\", color=_wood)",
     f"limb_down = {limb(-1, 0.052, 0.04, 0.0)}\n  | mat(\"madera\", color=_wood)",
     f"back_up = {limb(1, 0.04, 0.018, -0.014)}\n  | mat(\"dorso\", color=_back)",
     f"back_down = {limb(-1, 0.04, 0.018, -0.014)}\n  | mat(\"dorso\", color=_back)",
     "grip = box(0.056, 0.046, 0.21, at=(0, 0, 0)) | mat(\"cuero\", color=_knot)",
     "grip_lines = box(0.058, 0.048, 0.004, at=[(0, 0, -0.07 + i * 0.028) for i in range(6)]) | mat(\"madera\", color=_wood)",
     "bindings = box(0.06, 0.05, 0.016, at=[(0, 0, -0.105), (0, 0, 0.105)]) | mat(\"canamo\", color=_hemp)",
]
tip = curve_y(HALF)
s.append(f"nocks = box(0.028, 0.028, 0.026, at=[(0, {tip:.4f}, {HALF - 0.03:.4f}), (0, {tip:.4f}, {-HALF + 0.03:.4f})]) | mat(\"canamo\", color=_hemp)")
s.append(f"bowstring = box(0.01, 0.01, {2 * HALF - 0.07:.4f}, at=(0, {tip + 0.002:.4f}, 0)) | mat(\"cuerda\", color=_string)")
knots = [0.3, 0.45, -0.3, -0.45]
s.append("knots = box(0.05, 0.016, 0.018, at=[" + ", ".join(f"(0, {curve_y(z) - 0.008:.4f}, {z:.4f})" for z in knots) + "]) | mat(\"nudos\", color=_knot)")
open("tools/sculta/arco_madera.sculta", "w").write("\n".join(s) + "\n")
