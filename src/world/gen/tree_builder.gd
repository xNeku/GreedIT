class_name TreeBuilder
extends RefCounted
## Hace por código las mallas de los árboles y cactus (las mismas formas que el laboratorio de suelos): piezas low poly
## (cilindros, conos, bolas deformadas) con caras planas. El color no va en la malla: el shader tree.gdshader pinta
## el dibujo pixel art proyectado desde el mundo con las rampas de cada TreeData.
## Cada vértice lleva en UV qué dibujo usa (x = dibujo / 4) y si es madera o follaje (y = 0 / 1). (No va en COLOR:
## en un MultiMesh sin colores por copia, el color de los vértices llega a 0.)

const BARK := 0
const LEAVES := 1
const NEEDLES := 2
const RIBS := 3

var _rng := RandomNumberGenerator.new()
var _seed := 0
var _st: SurfaceTool


## Malla de un árbol de ese tipo; cada `variant` sale con otra forma.
static func build(data: TreeData, variant: int) -> ArrayMesh:
	return TreeBuilder.new()._build(data, variant)


func _build(data: TreeData, variant: int) -> ArrayMesh:
	_seed = 7 + variant * 101 + int(data.kind) * 13
	_rng.seed = hash([int(data.kind), variant])
	_st = SurfaceTool.new()
	_st.begin(Mesh.PRIMITIVE_TRIANGLES)
	match data.kind:
		TreeData.Kind.OAK: _oak()
		TreeData.Kind.PINE: _pine()
		TreeData.Kind.DEAD: _dead()
		TreeData.Kind.SAGUARO: _saguaro()
		TreeData.Kind.PRICKLY_PEAR: _pear()
		TreeData.Kind.BARREL: _barrel()
	return _st.commit()


func _r() -> float:
	return _rng.randf()


# --- Formas (como BUILD en el laboratorio) ------------------------------------------------------------------

func _oak() -> void:
	var th := 1.8 + _r() * 1.2
	var lean := (_r() - 0.5) * 0.25
	_part(_cylinder(0.13, 0.22, th, 6, 2), BARK, Vector3(0, th / 2, 0), Vector3(0, 0, lean))
	for i in 2:
		var a := _r() * TAU
		_part(_cylinder(0.05, 0.08, 1.0, 5), BARK, Vector3(cos(a) * 0.35, th * 0.8, sin(a) * 0.35),
			Vector3(sin(a) * 0.7, 0, -cos(a) * 0.7))
	var n := 3 + int(_r() * 3)
	for i in n:
		var rr := 0.8 + _r() * 0.6
		var a := _r() * TAU
		var o := 0.0 if i == 0 else 0.6 + _r() * 0.4
		var blob := _lumpy(_icosahedron(rr), 0.45, _seed + i * 7 + int(_r() * 99))
		_part(blob, LEAVES, Vector3(cos(a) * o + sin(lean) * -th, th + 0.4 + _r() * 0.9, sin(a) * o))


func _pine() -> void:
	var n := 3 + int(_r() * 2)
	var base := 0.9 + _r() * 0.5
	_part(_cylinder(0.1, 0.16, base + 0.4, 6), BARK, Vector3(0, (base + 0.4) / 2, 0))
	for i in n:
		var rad := 1.45 - i * (0.95 / n) + _r() * 0.15
		var h := 1.5 + _r() * 0.3
		var cone := _lumpy(_cylinder(0.0, rad, h, 7), 0.2, _seed + i * 13 + int(_r() * 99))
		_part(cone, NEEDLES, Vector3(0, base + i * 0.85 + h / 2, 0), Vector3(0, _r() * 3.0, 0))


func _dead() -> void:
	var th := 2.2 + _r() * 1.2
	_part(_cylinder(0.07, 0.17, th, 5), BARK, Vector3(0, th / 2, 0), Vector3(0, 0, (_r() - 0.5) * 0.2))
	for i in 4:
		var a := _r() * TAU
		var y := th * (0.45 + _r() * 0.45)
		var l := 0.6 + _r() * 0.7
		_part(_cylinder(0.03, 0.06, l, 4), BARK, Vector3(cos(a) * l * 0.4, y + l * 0.3, sin(a) * l * 0.4),
			Vector3(sin(a) * 0.9, 0, -cos(a) * 0.9))


func _saguaro() -> void:
	var h := 2.4 + _r() * 1.4
	_part(_cylinder(0.24, 0.27, h, 8), RIBS, Vector3(0, h / 2, 0))
	_part(_sphere(0.24, 8, 4, 1.6), RIBS, Vector3(0, h, 0))
	var n := 1 + int(_r() * 2.2)
	for i in n:
		var a := (PI if i > 0 else 0.0) + (_r() - 0.5) * 0.8
		var y := h * (0.35 + _r() * 0.25)
		var l := 0.45 + _r() * 0.2
		var up := 0.7 + _r() * 0.7
		var cx := cos(a)
		var cz := sin(a)
		_part(_cylinder(0.15, 0.15, l, 7), RIBS, Vector3(cx * (l / 2 + 0.15), y, cz * (l / 2 + 0.15)),
			Vector3(cz * 1.5708, 0, -cx * 1.5708))
		_part(_cylinder(0.15, 0.15, up, 7), RIBS, Vector3(cx * (l + 0.15), y + up / 2, cz * (l + 0.15)))
		_part(_sphere(0.15, 7, 4, 1.6), RIBS, Vector3(cx * (l + 0.15), y + up, cz * (l + 0.15)))


func _pear() -> void:
	var pads: Array[Vector4] = [Vector4(0, 0.45, 0, 0)]
	var n := 4 + int(_r() * 4)
	for i in range(1, n):
		var p := pads[int(_r() * pads.size())]
		var a := _r() * TAU
		pads.append(Vector4(p.x + cos(a) * 0.3, p.y + 0.45 + _r() * 0.1, p.z + sin(a) * 0.3, a))
	for p in pads:
		var pad := _scaled(_sphere(0.34, 7, 5, PI), Vector3(1, 1.25, 0.38))
		_part(pad, RIBS, Vector3(p.x, p.y, p.z), Vector3(0, p.w + 1.57, (_r() - 0.5) * 0.6))


func _barrel() -> void:
	var s := 0.35 + _r() * 0.25
	_part(_scaled(_sphere(s, 9, 6, PI), Vector3(1, 0.85, 1)), RIBS, Vector3(0, s * 0.7, 0))


# --- Piezas -------------------------------------------------------------------------------------------------

## Añade una pieza (triángulos con la cara de fuera en sentido antihorario) girada (X, luego Y, luego Z) y movida.
func _part(tris: PackedVector3Array, pattern: int, at: Vector3, rot := Vector3.ZERO) -> void:
	var basis := Basis(Vector3.BACK, rot.z) * Basis(Vector3.UP, rot.y) * Basis(Vector3.RIGHT, rot.x)
	var uv := Vector2(pattern / 4.0, 0.0 if pattern == BARK else 1.0)
	for i in range(0, tris.size(), 3):
		var a := basis * tris[i] + at
		var b := basis * tris[i + 1] + at
		var c := basis * tris[i + 2] + at
		var normal := (b - a).cross(c - a).normalized()
		# Godot dibuja de frente los triángulos en sentido horario
		for v in [a, c, b]:
			_st.set_uv(uv)
			_st.set_normal(normal)
			_st.add_vertex(v)


## Pone cada triángulo mirando hacia fuera (respecto al centro de la pieza).
func _outward(tris: PackedVector3Array) -> PackedVector3Array:
	for i in range(0, tris.size(), 3):
		var a := tris[i]
		var b := tris[i + 1]
		var c := tris[i + 2]
		if (b - a).cross(c - a).dot(a + b + c) < 0.0:
			tris[i + 1] = c
			tris[i + 2] = b
	return tris


func _tri(out: PackedVector3Array, a: Vector3, b: Vector3, c: Vector3) -> void:
	if (b - a).cross(c - a).length_squared() < 1e-10:
		return
	out.append_array([a, b, c])


## Cilindro (o cono si arriba mide 0) centrado en el origen, a lo largo de Y, con tapas.
func _cylinder(top: float, bottom: float, height: float, segments: int, rows := 1) -> PackedVector3Array:
	var out := PackedVector3Array()
	var ring := func(k: int, s: int) -> Vector3:
		var t := float(k) / rows
		var r := lerpf(bottom, top, t)
		var a := TAU * s / segments
		return Vector3(sin(a) * r, -height / 2 + height * t, cos(a) * r)
	for k in rows:
		for s in segments:
			var a: Vector3 = ring.call(k, s)
			var b: Vector3 = ring.call(k, s + 1)
			var c: Vector3 = ring.call(k + 1, s + 1)
			var d: Vector3 = ring.call(k + 1, s)
			_tri(out, a, b, c)
			_tri(out, a, c, d)
	for s in segments:
		if top > 0.0:
			_tri(out, Vector3(0, height / 2, 0), ring.call(rows, s), ring.call(rows, s + 1))
		if bottom > 0.0:
			_tri(out, Vector3(0, -height / 2, 0), ring.call(0, s), ring.call(0, s + 1))
	return _outward(out)


## Esfera (o el casquete de arriba hasta el ángulo `theta`) centrada en el origen.
func _sphere(radius: float, w_segments: int, h_segments: int, theta: float) -> PackedVector3Array:
	var out := PackedVector3Array()
	var point := func(iy: int, ix: int) -> Vector3:
		var th := theta * iy / h_segments
		var ph := TAU * ix / w_segments
		return Vector3(-radius * cos(ph) * sin(th), radius * cos(th), radius * sin(ph) * sin(th))
	for iy in h_segments:
		for ix in w_segments:
			var a: Vector3 = point.call(iy, ix)
			var b: Vector3 = point.call(iy, ix + 1)
			var c: Vector3 = point.call(iy + 1, ix + 1)
			var d: Vector3 = point.call(iy + 1, ix)
			_tri(out, a, b, c)
			_tri(out, a, c, d)
	if theta < PI - 0.01:
		# tapa de abajo del casquete
		var y := radius * cos(theta)
		for ix in w_segments:
			_tri(out, Vector3(0, y, 0), point.call(h_segments, ix), point.call(h_segments, ix + 1))
	return _outward(out)


## Icosaedro partido una vez (80 caras), como IcosahedronGeometry(r, 1).
func _icosahedron(radius: float) -> PackedVector3Array:
	var t := (1.0 + sqrt(5.0)) / 2.0
	var v: Array[Vector3] = [Vector3(-1, t, 0), Vector3(1, t, 0), Vector3(-1, -t, 0), Vector3(1, -t, 0),
		Vector3(0, -1, t), Vector3(0, 1, t), Vector3(0, -1, -t), Vector3(0, 1, -t),
		Vector3(t, 0, -1), Vector3(t, 0, 1), Vector3(-t, 0, -1), Vector3(-t, 0, 1)]
	var faces := [[0, 11, 5], [0, 5, 1], [0, 1, 7], [0, 7, 10], [0, 10, 11], [1, 5, 9], [5, 11, 4], [11, 10, 2],
		[10, 7, 6], [7, 1, 8], [3, 9, 4], [3, 4, 2], [3, 2, 6], [3, 6, 8], [3, 8, 9], [4, 9, 5], [2, 4, 11],
		[6, 2, 10], [8, 6, 7], [9, 8, 1]]
	var out := PackedVector3Array()
	for f in faces:
		var a := v[f[0]].normalized()
		var b := v[f[1]].normalized()
		var c := v[f[2]].normalized()
		var ab := (a + b).normalized()
		var bc := (b + c).normalized()
		var ca := (c + a).normalized()
		for tri in [[a, ab, ca], [ab, b, bc], [ca, bc, c], [ab, bc, ca]]:
			_tri(out, tri[0] * radius, tri[1] * radius, tri[2] * radius)
	return _outward(out)


func _scaled(tris: PackedVector3Array, s: Vector3) -> PackedVector3Array:
	for i in tris.size():
		tris[i] *= s
	return tris


## Deforma una pieza con ruido (mismas posiciones = mismo desplazamiento, así no se abren grietas).
func _lumpy(tris: PackedVector3Array, amount: float, seed: int) -> PackedVector3Array:
	for i in tris.size():
		var p := tris[i]
		var d := 1.0 + (_vn(p.x * 2.1 + p.z * 1.3 + 7.0, p.y * 2.1 - p.z * 0.7, seed) - 0.5) * amount
		tris[i] = Vector3(p.x * d, p.y * (1.0 + (d - 1.0) * 0.6), p.z * d)
	return tris


# --- Ruido (el mismo del laboratorio) -----------------------------------------------------------------------

static func _imul(a: int, b: int) -> int:
	return ((a & 0xFFFFFFFF) * b) & 0xFFFFFFFF


static func _hash(x: int, y: int, s: int) -> float:
	var h := _imul(x, 374761393) ^ _imul(y, 668265263) ^ _imul(s, 1442695041)
	h = _imul(h ^ (h >> 13), 1274126177)
	h ^= h >> 16
	return h / 4294967296.0


static func _vn(x: float, y: float, s: int) -> float:
	var xi := floori(x)
	var yi := floori(y)
	var xf := x - xi
	var yf := y - yi
	var u := xf * xf * (3.0 - 2.0 * xf)
	var v := yf * yf * (3.0 - 2.0 * yf)
	var a := _hash(xi, yi, s)
	var b := _hash(xi + 1, yi, s)
	var c := _hash(xi, yi + 1, s)
	var d := _hash(xi + 1, yi + 1, s)
	return a + (b - a) * u + (c - a) * v + (a - b - c + d) * u * v
