# Genera tools/sculta/rifle_caza_cutre.sculta (ejecutar desde la raíz del repo). El rifle se escribe con ejes propios
# (f = hacia la boca, u = arriba, s = lado; origen = empuñadura tras el gatillo) y se pasa a los de Sculta
# (x = s, y = -f, z = u) para que el .glb salga como los demás modelos de rifle: cañón hacia +Z y arriba +Y en Godot.

def P(f, u, s=0.0):
    return f"({s:.4f}, {-f:.4f}, {u:.4f})"

def B(s_w, f_l, u_h, f, u, s=0.0):
    return f"box({s_w:.4f}, {f_l:.4f}, {u_h:.4f}, at={P(f, u, s)})"

def side_poly(pts, half):
    # polígono en el plano (f, u), extruido de lado: extrude2d trabaja en XY; rot(0, 90, 0) lleva (px, py, pz) a (pz, py, -px)
    return "extrude2d([" + ", ".join(f"({-u:.4f}, {-f:.4f})" for f, u in pts) + f"], {-half:.4f}, {half:.4f}) | rot(0, 90, 0)"

s = ["# Rifle de caza cutre (lámina de Gemini). Lo genera tools/sculta/gen_rifle.py: -Y = hacia la boca, Z = arriba.",
     "_black = (0.133, 0.125, 0.118)\n_iron = (0.290, 0.271, 0.251)\n_rust = (0.361, 0.196, 0.114)\n_wood = (0.506, 0.341, 0.184)\n_brass = (0.627, 0.486, 0.231)\n_shine = (0.561, 0.529, 0.482)"]
stock = [(-0.29, -0.008), (-0.1, -0.02), (0.0, -0.03), (0.12, -0.014), (0.6, -0.01), (0.62, -0.03), (0.6, -0.036), (0.1, -0.045), (0.0, -0.06), (-0.15, -0.092), (-0.29, -0.122)]
s.append(f"stock = {side_poly(stock, 0.019)}\n  | mat(\"madera\", color=_wood)")
s.append(f"butt_plate = {side_poly([(-0.31, -0.004), (-0.288, -0.006), (-0.288, -0.124), (-0.31, -0.13)], 0.021)}\n  | mat(\"hierro_negro\", color=_black)")
s.append(f"grain = {B(0.0395, 0.12, 0.004, -0.17, -0.07)} | mat(\"oxido\", color=_rust)")
s.append(f"barrel = cyl(0.011, 0.69, segs=8, z0=0.12) | rot(90, 0, 0) | mat(\"hierro\", color=_iron)")
s.append(f"barrel_top = {B(0.012, 0.69, 0.006, 0.465, 0.008)} | mat(\"brillo\", color=_shine)")
s.append(f"muzzle = cyl(0.013, 0.02, segs=8, z0=0.79) | rot(90, 0, 0) | mat(\"hierro_negro\", color=_black)")
s.append(f"rust = {B(0.024, 0.07, 0.008, 0.22, 0.007)} | add({B(0.024, 0.06, 0.008, 0.52, 0.007)}) | add({B(0.024, 0.05, 0.008, 0.7, 0.007)})\n  | mat(\"oxido\", color=_rust)")
s.append(f"lock = {B(0.046, 0.12, 0.036, 0.06, -0.004)} | mat(\"hierro_negro\", color=_black)")
s.append(f"hammer = {side_poly([(0.0, 0.012), (0.02, 0.012), (0.035, 0.05), (0.018, 0.052)], 0.008)}\n  | mat(\"hierro\", color=_iron)")
s.append(f"trigger_guard = {B(0.008, 0.08, 0.006, 0.05, -0.085)} | add({B(0.008, 0.006, 0.04, 0.012, -0.065)}) | add({B(0.008, 0.006, 0.04, 0.088, -0.065)})\n  | add({B(0.006, 0.006, 0.03, 0.045, -0.06)}) | mat(\"hierro_negro\", color=_black)")
s.append(f"bands = {B(0.044, 0.018, 0.05, -0.06, -0.034)} | add({B(0.044, 0.018, 0.05, 0.27, -0.016)}) | add({B(0.044, 0.018, 0.05, 0.53, -0.014)})\n  | mat(\"laton\", color=_brass)")
s.append(f"sight = {side_poly([(0.76, 0.01), (0.785, 0.01), (0.772, 0.026)], 0.004)} | mat(\"hierro_negro\", color=_black)")
open("tools/sculta/rifle_caza_cutre.sculta", "w").write("\n".join(s) + "\n")
