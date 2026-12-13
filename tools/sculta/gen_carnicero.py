import sys
def gen(name, title, H, O, L, W, T, hole, rivets, notches, hw):
    # H mango, O origen desde la base, L hoja, W ancho, T grosor, hw ancho del mango
    sp = -hw / 2                     # lomo (x)
    xr = sp + W                      # filo (x)
    zb = H - O                       # base de la hoja
    zt = zb + L                      # punta
    r = round
    def outline(x_right):
        pts = [(sp, zb - 0.005), (sp + hw * 0.95, zb - 0.005), (sp + hw * 1.3, zb + L * 0.03), (sp + W * 0.45, zb + L * 0.04),
               (sp + W * 0.72, zb + L * 0.025), (x_right, zb + L * 0.01), (x_right, zt - W * 0.06), (x_right - W * 0.06, zt),
               (sp + W * 0.07, zt), (sp, zt - W * 0.07)]
        return "[" + ", ".join(f"({x:.4f}, {z:.4f})" for x, z in pts) + "]"
    s = []
    s.append(f"# {title} (lámina de Gemini). Z = largo (origen = agarre), X = ancho (lomo a -X, filo a +X), Y = grosor. Metros.")
    s.append("# Lo genera tools/sculta/gen_carnicero.py (desde la raíz del repo) a partir de las medidas de la lámina; hoja en tres capas para que el filo se vea metálico.")
    s.append("_black = (0.133, 0.125, 0.118)\n_plate = (0.290, 0.271, 0.251)\n_edge = (0.561, 0.529, 0.482)\n_shine = (0.741, 0.710, 0.651)\n_rust = (0.361, 0.196, 0.114)\n_brass = (0.627, 0.486, 0.231)")
    s.append(f"_hole = cyl({hole / 2:.4f}, {T * 4:.4f}, segs=12) | rot(90, 0, 0)")
    n = W * 0.12
    s.append(f"_notch = box({n:.4f}, {T * 4:.4f}, {n:.4f}) | rot(0, 45, 0)")
    hx = [(sp, -O), (sp + hw, -O + H * 0.04), (sp + hw * 1.15, -O + H * 0.25), (sp + hw * 0.95, zb - H * 0.35), (sp + hw * 0.95, zb), (sp, zb), (sp - hw * 0.08, -O + H * 0.4)]
    s.append("handle = extrude2d([" + ", ".join(f"({x:.4f}, {z:.4f})" for x, z in hx) + f"], {-T * 1.8:.4f}, {T * 1.8:.4f})\n  | rot(90, 0, 0) | mat(\"mango\", color=_black)")
    rz = [-O + H * (0.2 + 0.6 * i / max(rivets - 1, 1)) for i in range(rivets)]
    s.append(f"rivets = box({hw * 0.22:.4f}, {T * 3.8:.4f}, {hw * 0.22:.4f}, at=[" + ", ".join(f"({sp + hw * 0.5:.4f}, 0, {z:.4f})" for z in rz) + "]) | mat(\"laton\", color=_brass)")
    cuts_edge = "".join(f" | cut(_notch, at=({xr:.4f}, 0, {zb + L * f:.4f}))" for f in notches)
    s.append(f"blade_shine = extrude2d({outline(xr)}, {-T * 0.18:.4f}, {T * 0.18:.4f}) | rot(90, 0, 0){cuts_edge}\n  | mat(\"brillo\", color=_shine)")
    s.append(f"blade_edge = extrude2d({outline(xr - W * 0.04)}, {-T * 0.32:.4f}, {T * 0.32:.4f}) | rot(90, 0, 0){cuts_edge}\n  | mat(\"filo\", color=_edge)")
    hole_at = f"({sp + W * 0.2:.4f}, 0, {zt - W * 0.2:.4f})"
    s.append(f"blade = extrude2d({outline(xr - W * 0.2)}, {-T * 0.5:.4f}, {T * 0.5:.4f}) | rot(90, 0, 0) | cut(_hole, at={hole_at})\n  | mat(\"hierro\", color=_plate)")
    s.append(f"spine = box({W * 0.08:.4f}, {T * 1.06:.4f}, {L - W * 0.07:.4f}, at=({sp + W * 0.04:.4f}, 0, {zb + (L - W * 0.07) / 2:.4f})) | mat(\"lomo\", color=_black)")
    s.append(f"rust = box({W * 0.2:.4f}, {T * 1.1:.4f}, {L * 0.1:.4f}, at=({xr - W * 0.2:.4f}, 0, {zb + L * 0.82:.4f})) | add(box({W * 0.16:.4f}, {T * 1.1:.4f}, {L * 0.08:.4f}, at=({sp + W * 0.3:.4f}, 0, {zb + L * 0.15:.4f})))\n  | mat(\"oxido\", color=_rust)")
    open(f"tools/sculta/{name}.sculta", "w").write("\n".join(s) + "\n")
gen("carnicero_guerrero", "Machete de carnicero (gran guerrero)", 0.24, 0.155, 0.6, 0.22, 0.009, 0.044, 4, [0.55, 0.3], 0.055)
gen("carnicero_daga", "Machete de carnicero (daga de asesino)", 0.13, 0.065, 0.19, 0.095, 0.004, 0.018, 3, [0.45], 0.03)
