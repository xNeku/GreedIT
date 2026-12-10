extends SceneTree
## Genera los modelos low poly de las armas que no tenían modelo propio (arco corto, arco largo, rifle, pistola láser y
## lanzallamas) con el material del juego (world_lit), caras planas y pocos polígonos. Como los demás generadores:
## se cambia este script y se vuelve a ejecutar. Salen en src/equipment/weapons/<nombre>.tscn.
##
## Convención (la de KayKit): el origen es donde agarra la mano derecha, las hojas van hacia +Y y los cañones y las
## flechas hacia +Z.
## Uso:   godot --headless --path . -s tools/gen_weapon_models.gd

const WORLD_LIT := preload("res://assets/materials/world_lit.gdshader")
const DIR := "res://src/equipment/weapons/"

const WOOD := Color(0.56, 0.34, 0.18)
const WOOD_DARK := Color(0.36, 0.2, 0.11)
const LEATHER := Color(0.32, 0.18, 0.1)
const STRING := Color(0.92, 0.89, 0.8)
const BRASS := Color(0.86, 0.66, 0.28)
const STEEL := Color(0.62, 0.66, 0.7)
const STEEL_DARK := Color(0.26, 0.28, 0.32)
const GUNMETAL := Color(0.18, 0.19, 0.22)
const GREEN := Color(0.3, 0.62, 0.3)
const RED := Color(0.72, 0.16, 0.12)
const WHITE_PLASTIC := Color(0.86, 0.88, 0.9)

## Material -> SurfaceTool del modelo que se está haciendo.
var _surfaces: Dictionary = {}
var _materials: Dictionary = {}


func _init() -> void:
	_short_bow()
	_long_bow()
	_rifle()
	_laser_pistol()
	_flamethrower()
	print("gen_weapon_models: listo")
	quit()


# --- Materiales y mallas -----------------------------------------------------------------------------

func _mat(color: Color, glow := false) -> Material:
	var key := "%s%s" % [color.to_html(), glow]
	if _materials.has(key):
		return _materials[key]
	var mat: Material
	if glow:
		var std := StandardMaterial3D.new()
		std.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		std.albedo_color = color
		mat = std
	else:
		var sm := ShaderMaterial.new()
		sm.shader = WORLD_LIT
		sm.set_shader_parameter(&"albedo_color", color)
		mat = sm
	_materials[key] = mat
	return mat


func _st(color: Color, glow := false) -> SurfaceTool:
	var mat := _mat(color, glow)
	if not _surfaces.has(mat):
		var st := SurfaceTool.new()
		st.begin(Mesh.PRIMITIVE_TRIANGLES)
		st.set_smooth_group(-1) # caras planas
		_surfaces[mat] = st
	return _surfaces[mat]


func _tri(st: SurfaceTool, a: Vector3, b: Vector3, c: Vector3) -> void:
	st.add_vertex(a)
	st.add_vertex(b)
	st.add_vertex(c)


func _quad(st: SurfaceTool, a: Vector3, b: Vector3, c: Vector3, d: Vector3) -> void:
	_tri(st, a, b, c)
	_tri(st, a, c, d)


## Prisma de 4 lados entre dos puntos (sección `w0`x`h0` en `a` y `w1`x`h1` en `b`). `up` orienta la sección.
func beam(color: Color, a: Vector3, b: Vector3, w0: float, h0: float, w1 := -1.0, h1 := -1.0, up := Vector3.UP,
		glow := false) -> void:
	if w1 < 0.0:
		w1 = w0
	if h1 < 0.0:
		h1 = h0
	var st := _st(color, glow)
	var dir := (b - a).normalized()
	var side := dir.cross(up)
	if side.length() < 0.01:
		side = dir.cross(Vector3.FORWARD)
	side = side.normalized()
	var top := side.cross(dir).normalized()
	var ra := [a + (-side * w0 - top * h0) * 0.5, a + (side * w0 - top * h0) * 0.5,
		a + (side * w0 + top * h0) * 0.5, a + (-side * w0 + top * h0) * 0.5]
	var rb := [b + (-side * w1 - top * h1) * 0.5, b + (side * w1 - top * h1) * 0.5,
		b + (side * w1 + top * h1) * 0.5, b + (-side * w1 + top * h1) * 0.5]
	for i in 4:
		var j := (i + 1) % 4
		_quad(st, ra[i], ra[j], rb[j], rb[i])
	_quad(st, ra[3], ra[2], ra[1], ra[0])
	_quad(st, rb[0], rb[1], rb[2], rb[3])


func box(color: Color, center: Vector3, size: Vector3, glow := false) -> void:
	beam(color, center - Vector3(0, 0, size.z * 0.5), center + Vector3(0, 0, size.z * 0.5), size.x, size.y,
		-1.0, -1.0, Vector3.UP, glow)


## Cilindro de `sides` lados entre dos puntos (radios distintos = cono).
func cylinder(color: Color, a: Vector3, b: Vector3, r0: float, r1 := -1.0, sides := 8, glow := false) -> void:
	if r1 < 0.0:
		r1 = r0
	var st := _st(color, glow)
	var dir := (b - a).normalized()
	var side := dir.cross(Vector3.UP if absf(dir.y) < 0.9 else Vector3.RIGHT).normalized()
	var top := side.cross(dir).normalized()
	var ring_a: Array[Vector3] = []
	var ring_b: Array[Vector3] = []
	for i in sides:
		var ang := TAU * i / sides
		var off := side * cos(ang) + top * sin(ang)
		ring_a.append(a + off * r0)
		ring_b.append(b + off * r1)
	for i in sides:
		var j := (i + 1) % sides
		_quad(st, ring_a[i], ring_a[j], ring_b[j], ring_b[i])
		_tri(st, a, ring_a[j], ring_a[i])
		_tri(st, b, ring_b[i], ring_b[j])


## Esfera muy simple (octaedro partido) para gemas y luces.
func gem(color: Color, center: Vector3, radius: float, glow := false) -> void:
	var st := _st(color, glow)
	var pts := [Vector3.RIGHT, Vector3.FORWARD, Vector3.LEFT, Vector3.BACK]
	for i in 4:
		var p0: Vector3 = center + pts[i] * radius
		var p1: Vector3 = center + pts[(i + 1) % 4] * radius
		_tri(st, center + Vector3.UP * radius * 1.3, p1, p0)
		_tri(st, center + Vector3.DOWN * radius * 1.3, p0, p1)


## Curva de un arco: lista de puntos en el plano YZ (y de -h a h), con las puntas hacia atrás (-Z) y un
## remate hacia delante (recurvo).
func bow_curve(half: float, depth: float, recurve: float, steps: int) -> Array[Vector3]:
	var pts: Array[Vector3] = []
	for i in steps + 1:
		var t := lerpf(-1.0, 1.0, float(i) / steps)
		var z := -depth * t * t
		if absf(t) > 0.82:
			z += recurve * (absf(t) - 0.82) / 0.18
		pts.append(Vector3(0, t * half, z))
	return pts


func save(model_name: String) -> void:
	var mesh := ArrayMesh.new()
	for mat: Material in _surfaces:
		var st := _surfaces[mat] as SurfaceTool
		st.generate_normals()
		st.set_material(mat)
		st.commit(mesh)
	var root := Node3D.new()
	root.name = model_name.to_pascal_case()
	var mi := MeshInstance3D.new()
	mi.name = "Mesh"
	mi.mesh = mesh
	root.add_child(mi)
	mi.owner = root
	var packed := PackedScene.new()
	packed.pack(root)
	var tris := 0
	for s in mesh.get_surface_count():
		tris += mesh.surface_get_array_len(s) / 3
	print("  %s.tscn (%d triángulos) -> %s" % [model_name, tris, error_string(ResourceSaver.save(packed, DIR + model_name + ".tscn"))])
	root.free()
	_surfaces.clear()


# --- Modelos --------------------------------------------------------------------------------------------

func _bow_limbs(pts: Array[Vector3], color: Color, w_mid: float, w_tip: float, thick: float) -> void:
	var n := pts.size() - 1
	for i in n:
		var t := absf(float(i) / n * 2.0 - 1.0)
		var t2 := absf(float(i + 1) / n * 2.0 - 1.0)
		beam(color, pts[i], pts[i + 1], thick, lerpf(w_mid, w_tip, t), thick, lerpf(w_mid, w_tip, t2), Vector3.FORWARD)


func _short_bow() -> void:
	var pts := bow_curve(0.72, 0.26, 0.1, 10)
	_bow_limbs(pts, WOOD, 0.1, 0.045, 0.07)
	# tiras de madera oscura en los brazos
	beam(WOOD_DARK, pts[2], pts[3], 0.08, 0.09, -1, -1, Vector3.FORWARD)
	beam(WOOD_DARK, pts[7], pts[8], 0.08, 0.09, -1, -1, Vector3.FORWARD)
	# empuñadura de cuero y puntas de latón
	beam(LEATHER, Vector3(0, -0.13, 0), Vector3(0, 0.13, 0), 0.1, 0.12, -1, -1, Vector3.FORWARD)
	beam(BRASS, Vector3(0, 0.13, 0), Vector3(0, 0.16, 0), 0.11, 0.13, -1, -1, Vector3.FORWARD)
	beam(BRASS, Vector3(0, -0.16, 0), Vector3(0, -0.13, 0), 0.11, 0.13, -1, -1, Vector3.FORWARD)
	gem(BRASS, pts[0], 0.035)
	gem(BRASS, pts[pts.size() - 1], 0.035)
	# cuerda tensa entre las puntas
	beam(STRING, pts[0] + Vector3(0, 0.02, 0), pts[pts.size() - 1] - Vector3(0, 0.02, 0), 0.015, 0.015)
	# flecha preparada
	beam(WOOD, Vector3(0, 0.0, -0.26), Vector3(0, 0.0, 0.42), 0.025, 0.025)
	cylinder(STEEL, Vector3(0, 0, 0.42), Vector3(0, 0, 0.52), 0.035, 0.0, 4)
	beam(GREEN, Vector3(0, 0, -0.25), Vector3(0, 0, -0.13), 0.005, 0.07, 0.005, 0.03)
	save("short_bow")


func _long_bow() -> void:
	var pts := bow_curve(1.0, 0.3, 0.14, 14)
	_bow_limbs(pts, WOOD_DARK, 0.09, 0.04, 0.065)
	# vetas claras y adornos de latón
	for k in [2, 4, 10, 12]:
		beam(BRASS, pts[k], pts[k] + (pts[k + 1] - pts[k]) * 0.3, 0.075, 0.1, -1, -1, Vector3.FORWARD)
	beam(GREEN, Vector3(0, -0.15, 0), Vector3(0, 0.15, 0), 0.095, 0.115, -1, -1, Vector3.FORWARD)
	beam(LEATHER, Vector3(0, -0.06, 0), Vector3(0, 0.06, 0), 0.1, 0.12, -1, -1, Vector3.FORWARD)
	# gema verde que brilla encima de la empuñadura (las flechas cargadas)
	gem(Color(0.5, 1, 0.45), Vector3(0, 0.22, 0.04), 0.045, true)
	beam(BRASS, Vector3(0, 0.17, 0), Vector3(0, 0.2, 0), 0.1, 0.12, -1, -1, Vector3.FORWARD)
	beam(STRING, pts[0] + Vector3(0, 0.02, 0), pts[pts.size() - 1] - Vector3(0, 0.02, 0), 0.015, 0.015)
	save("long_bow")


func _rifle() -> void:
	# culata
	beam(WOOD, Vector3(0, -0.02, -0.55), Vector3(0, 0.06, -0.12), 0.09, 0.2, 0.08, 0.12)
	beam(WOOD_DARK, Vector3(0, -0.08, -0.56), Vector3(0, -0.08, -0.5), 0.1, 0.12)
	# empuñadura (aquí va la mano: el origen)
	beam(WOOD_DARK, Vector3(0, -0.14, -0.04), Vector3(0, 0.05, 0.02), 0.07, 0.09, 0.07, 0.08, Vector3.BACK)
	# cajón de los mecanismos y gatillo
	box(GUNMETAL, Vector3(0, 0.1, 0.12), Vector3(0.1, 0.13, 0.36))
	beam(STEEL_DARK, Vector3(0, 0.0, 0.08), Vector3(0, -0.06, 0.1), 0.02, 0.02)
	beam(STEEL, Vector3(0.0, 0.17, 0.0), Vector3(0.0, 0.17, 0.22), 0.06, 0.02)
	# cargador
	beam(GUNMETAL, Vector3(0, 0.04, 0.2), Vector3(0, -0.14, 0.26), 0.06, 0.1, 0.06, 0.09, Vector3.BACK)
	# guardamanos de madera y cañón largo
	box(WOOD, Vector3(0, 0.08, 0.45), Vector3(0.09, 0.09, 0.32))
	cylinder(GUNMETAL, Vector3(0, 0.12, 0.28), Vector3(0, 0.12, 1.05), 0.025, 0.025, 6)
	cylinder(STEEL_DARK, Vector3(0, 0.12, 1.0), Vector3(0, 0.12, 1.1), 0.04, 0.04, 6)
	# anillas de latón y mira telescópica
	for z in [0.32, 0.58]:
		cylinder(BRASS, Vector3(0, 0.1, z), Vector3(0, 0.1, z + 0.03), 0.06, 0.06, 6)
	cylinder(GUNMETAL, Vector3(0, 0.25, 0.02), Vector3(0, 0.25, 0.32), 0.035, 0.035, 6)
	cylinder(GUNMETAL, Vector3(0, 0.25, -0.03), Vector3(0, 0.25, 0.02), 0.05, 0.035, 6)
	cylinder(GUNMETAL, Vector3(0, 0.25, 0.32), Vector3(0, 0.25, 0.38), 0.035, 0.05, 6)
	gem(Color(1, 0.3, 0.2), Vector3(0, 0.25, 0.385), 0.025, true)
	beam(STEEL_DARK, Vector3(0, 0.17, 0.08), Vector3(0, 0.22, 0.08), 0.03, 0.03)
	beam(STEEL_DARK, Vector3(0, 0.17, 0.24), Vector3(0, 0.22, 0.24), 0.03, 0.03)
	save("rifle")


func _laser_pistol() -> void:
	var cyan := Color(0.35, 0.95, 1.0)
	# empuñadura y cuerpo blanco con piezas oscuras
	beam(GUNMETAL, Vector3(0, -0.17, -0.06), Vector3(0, 0.04, 0.0), 0.08, 0.1, 0.08, 0.1, Vector3.BACK)
	box(WHITE_PLASTIC, Vector3(0, 0.1, 0.1), Vector3(0.12, 0.14, 0.38))
	box(GUNMETAL, Vector3(0, 0.18, 0.08), Vector3(0.08, 0.04, 0.3))
	beam(GUNMETAL, Vector3(0, 0.02, 0.06), Vector3(0, -0.05, 0.09), 0.02, 0.02)
	# depósito de energía detrás y bobinas brillantes en el cañón
	cylinder(GUNMETAL, Vector3(0, 0.1, -0.12), Vector3(0, 0.1, -0.06), 0.06, 0.06, 6)
	cylinder(cyan, Vector3(0, 0.1, -0.135), Vector3(0, 0.1, -0.12), 0.045, 0.045, 6, true)
	cylinder(STEEL_DARK, Vector3(0, 0.1, 0.28), Vector3(0, 0.1, 0.55), 0.035, 0.035, 6)
	for z in [0.31, 0.38, 0.45]:
		cylinder(cyan, Vector3(0, 0.1, z), Vector3(0, 0.1, z + 0.035), 0.06, 0.06, 6, true)
	cylinder(WHITE_PLASTIC, Vector3(0, 0.1, 0.5), Vector3(0, 0.1, 0.58), 0.055, 0.045, 6)
	cylinder(cyan, Vector3(0, 0.1, 0.58), Vector3(0, 0.1, 0.6), 0.03, 0.03, 6, true)
	# aletas
	beam(WHITE_PLASTIC, Vector3(0, 0.17, 0.16), Vector3(0, 0.26, 0.04), 0.02, 0.06, 0.02, 0.03)
	gem(cyan, Vector3(0.065, 0.12, 0.12), 0.02, true)
	save("laser_pistol")


func _flamethrower() -> void:
	var fire := Color(1.0, 0.6, 0.15)
	# empuñadura
	beam(LEATHER, Vector3(0, -0.15, -0.04), Vector3(0, 0.04, 0.0), 0.07, 0.09, 0.07, 0.08, Vector3.BACK)
	# depósito rojo bajo el cuerpo y cuerpo de metal
	cylinder(RED, Vector3(0, -0.06, 0.06), Vector3(0, -0.06, 0.4), 0.09, 0.09, 8)
	cylinder(BRASS, Vector3(0, -0.06, 0.4), Vector3(0, -0.06, 0.44), 0.06, 0.04, 8)
	cylinder(BRASS, Vector3(0, -0.06, 0.03), Vector3(0, -0.06, 0.06), 0.04, 0.09, 8)
	box(STEEL_DARK, Vector3(0, 0.1, 0.18), Vector3(0.1, 0.12, 0.44))
	beam(STEEL, Vector3(0, 0.04, 0.04), Vector3(0, -0.04, 0.07), 0.02, 0.02)
	# tubo hasta la boquilla ancha, con rejilla de latón
	cylinder(STEEL, Vector3(0, 0.12, 0.4), Vector3(0, 0.12, 0.78), 0.04, 0.04, 6)
	for z in [0.46, 0.54, 0.62]:
		cylinder(BRASS, Vector3(0, 0.12, z), Vector3(0, 0.12, z + 0.025), 0.06, 0.06, 6)
	cylinder(STEEL_DARK, Vector3(0, 0.12, 0.76), Vector3(0, 0.12, 0.9), 0.05, 0.08, 6)
	cylinder(Color(0.1, 0.08, 0.08), Vector3(0, 0.12, 0.899), Vector3(0, 0.12, 0.9), 0.07, 0.07, 6)
	# piloto encendido debajo de la boquilla
	beam(STEEL_DARK, Vector3(0, 0.04, 0.72), Vector3(0, 0.04, 0.86), 0.025, 0.025)
	gem(fire, Vector3(0, 0.04, 0.89), 0.03, true)
	# manguera
	var hose := [Vector3(0, -0.06, 0.45), Vector3(0, -0.02, 0.55), Vector3(0, 0.05, 0.6)]
	for i in hose.size() - 1:
		cylinder(Color(0.2, 0.2, 0.2), hose[i], hose[i + 1], 0.022, 0.022, 5)
	save("flamethrower")
