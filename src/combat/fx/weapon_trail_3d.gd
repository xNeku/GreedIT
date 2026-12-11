class_name WeaponTrail3D
extends MeshInstance3D
## Estela de un arma: una cinta entre dos puntos del arma (base y punta) que se queda atrás unas centésimas al
## moverla. Se dibuja en el mundo (top_level) con una malla que se rehace cada frame, suavizada con curvas entre
## muestras para que los barridos rápidos salgan redondos. La enciende y la apaga PlayerCombat3D (en todos los peers).

## Segundos que dura cada trozo de la estela.
@export var duration := 0.14
## Puntos extra entre dos muestras (curva Catmull-Rom).
@export var subdivisions := 4
## Distancia mínima entre muestras (m).
@export var min_step := 0.02

## Nodo que marca la base de la cinta y nodo de la punta (los pone el jugador al equipar el arma).
var base_node: Node3D
var tip_node: Node3D
## Si el arma se dibuja interpolada (física a menos Hz que la pantalla), este nodo corrige la posición.
var anchor: Node3D
var emitting := false
var color := Color(1, 1, 1, 1)

var _bases: PackedVector3Array = []
var _tips: PackedVector3Array = []
var _times: PackedFloat32Array = []
var _clock := 0.0
var _mesh: ImmediateMesh
var _base_material: Material


func _ready() -> void:
	top_level = true
	global_transform = Transform3D.IDENTITY
	cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_mesh = ImmediateMesh.new()
	mesh = _mesh
	_base_material = material_override
	set_process(false)


## Empieza o sigue la estela con ese color (alfa = fuerza) y, si se da, otro material (la estela de rayo).
func emit(with_color: Color, with_material: Material = null) -> void:
	color = with_color
	var want := with_material if with_material else _base_material
	if material_override != want:
		material_override = want
	if not emitting:
		emitting = true
		set_process(true)


func stop() -> void:
	emitting = false


func set_points(base: Node3D, tip: Node3D) -> void:
	base_node = base
	tip_node = tip
	_clear()


func _clear() -> void:
	_bases.clear()
	_tips.clear()
	_times.clear()
	_mesh.clear_surfaces()


func _process(delta: float) -> void:
	_clock += delta
	if emitting and is_instance_valid(base_node) and is_instance_valid(tip_node) and tip_node.is_visible_in_tree():
		var fix := Transform3D.IDENTITY
		if anchor:
			fix = anchor.get_global_transform_interpolated() * anchor.global_transform.affine_inverse()
		var b := fix * base_node.global_position
		var t := fix * tip_node.global_position
		if _tips.is_empty() or _tips[_tips.size() - 1].distance_to(t) > min_step:
			_bases.append(b)
			_tips.append(t)
			_times.append(_clock)
		else:
			_times[_times.size() - 1] = _clock
	while not _times.is_empty() and _clock - _times[0] > duration:
		_bases.remove_at(0)
		_tips.remove_at(0)
		_times.remove_at(0)
	_rebuild()
	if not emitting and _times.size() < 2:
		_clear()
		set_process(false)


func _rebuild() -> void:
	_mesh.clear_surfaces()
	var n := _times.size()
	if n < 2:
		return
	_mesh.surface_begin(Mesh.PRIMITIVE_TRIANGLE_STRIP)
	for i in n - 1:
		var steps := subdivisions + 1 if i < n - 2 else subdivisions + 2
		for s in steps:
			var f := float(s) / float(subdivisions + 1)
			var b := _curve(_bases, i, f)
			var t := _curve(_tips, i, f)
			var age := clampf((_clock - lerpf(_times[i], _times[i + 1], f)) / duration, 0.0, 1.0)
			_mesh.surface_set_color(color)
			_mesh.surface_set_uv(Vector2(age, 0.0))
			_mesh.surface_add_vertex(b)
			_mesh.surface_set_color(color)
			_mesh.surface_set_uv(Vector2(age, 1.0))
			_mesh.surface_add_vertex(t)
	_mesh.surface_end()


## Punto de la curva Catmull-Rom entre las muestras i e i+1.
func _curve(points: PackedVector3Array, i: int, f: float) -> Vector3:
	var p0 := points[maxi(i - 1, 0)]
	var p1 := points[i]
	var p2 := points[i + 1]
	var p3 := points[mini(i + 2, points.size() - 1)]
	return p1.cubic_interpolate(p2, p0, p3, f)
