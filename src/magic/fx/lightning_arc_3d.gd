class_name LightningArc3D
extends MeshInstance3D
## Rayo de verdad entre puntos: una cinta que mira a la cámara con el tramo del rayo repetido a lo largo (el
## dibujo de su material: `variants` filas de `tile_px`, que entran y salen por la mitad de sus bordes y por eso
## empalman a cualquier distancia). El camino se quiebra al azar y se vuelve a sortear cada `swap_time` con otra
## variante: así parpadea como un rayo. La cinta se mide en píxeles de pantalla (el tramo sale 1:1 en cualquier
## dirección).
##
## Tres formas de usarlo:
## - de usar y tirar: quien lo crea le pone `points` (en el mundo) y se borra a los `lifetime` s (la cadena);
## - en la escena con `circle_radius` > 0: un anillo en el suelo alrededor del nodo (el borde de Wang);
## - en la escena con `body_radius` > 0: arcos cortos que saltan al azar por un cuerpo (auras).

## Tamaño de cada tramo del dibujo (px) y cuántas variantes trae (filas).
@export var tile_px := Vector2(128, 24)
@export var variants := 4
@export var pixels_per_meter := 40.0
## Grosor (x el del dibujo).
@export var width_scale := 1.0
## Segundos entre cambios de variante y de quiebros.
@export var swap_time := 0.05
## Segundos que dura (0 = hasta que lo borren). Los últimos `fade_time` se come con tramado.
@export var lifetime := 0.2
@export var fade_time := 0.08
## Metros entre quiebros del camino y cuánto se desvían (m).
@export var kink_every := 1.1
@export var jitter := 0.22
@export_group("Anillo en el suelo")
## Radio del anillo (m). 0 = no es anillo.
@export var circle_radius := 0.0
## Puntos del anillo.
@export var circle_points := 20
@export var circle_height := 0.12
@export_group("Arcos por el cuerpo")
## Radio (m) del cilindro por el que saltan los arcos. 0 = no.
@export var body_radius := 0.0
@export var body_height := Vector2(0.3, 1.7)
## Arcos a la vez y parte del tiempo que se ven (parpadean).
@export var body_arcs := 2
@export_range(0.0, 1.0) var body_duty := 0.45

## Camino en coordenadas del mundo (la cadena: mano y enemigos).
var points := PackedVector3Array()
var _time := 0.0
var _swap := 0.0
var _mesh: ImmediateMesh


func _ready() -> void:
	_mesh = ImmediateMesh.new()
	mesh = _mesh
	cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_rebuild()


func _process(delta: float) -> void:
	_time += delta
	if lifetime > 0.0 and _time >= lifetime:
		queue_free()
		return
	_swap -= delta
	if _swap <= 0.0 or (lifetime > 0.0 and _time > lifetime - fade_time):
		_rebuild()


func _rebuild() -> void:
	_swap = swap_time
	_mesh.clear_surfaces()
	var alpha := 1.0
	if lifetime > 0.0 and fade_time > 0.0:
		alpha = clampf((lifetime - _time) / fade_time, 0.0, 1.0)
	var paths: Array[PackedVector3Array] = []
	if circle_radius > 0.0:
		var ring := PackedVector3Array()
		for i in circle_points + 1:
			var angle := TAU * float(i % circle_points) / float(circle_points)
			ring.append(global_position + Vector3(cos(angle), 0.0, sin(angle)) * circle_radius
				+ Vector3(0, circle_height, 0))
		paths.append(ring)
	elif body_radius > 0.0:
		for i in body_arcs:
			if randf() > body_duty:
				continue
			var a := randf() * TAU
			var b := a + randf_range(0.6, 2.0) * (1.0 if randf() < 0.5 else -1.0)
			var from := Vector3(cos(a) * body_radius, randf_range(body_height.x, body_height.y), sin(a) * body_radius)
			var to := Vector3(cos(b) * body_radius, randf_range(body_height.x, body_height.y), sin(b) * body_radius)
			paths.append(PackedVector3Array([global_transform * from, global_transform * to]))
	elif points.size() >= 2:
		paths.append(points)
	if paths.is_empty():
		return
	var cam := get_viewport().get_camera_3d() if is_inside_tree() else null
	var view_basis := cam.global_basis if cam else Basis.from_euler(Vector3(deg_to_rad(-30), deg_to_rad(45), 0))
	var inv := global_transform.affine_inverse()
	_mesh.surface_begin(Mesh.PRIMITIVE_TRIANGLES)
	for path in paths:
		_add_path(_kinked(path, view_basis), view_basis, inv, alpha)
	_mesh.surface_end()


## El camino con quiebros al azar (en el plano de la cámara), cada `kink_every` m.
func _kinked(path: PackedVector3Array, view_basis: Basis) -> PackedVector3Array:
	var out := PackedVector3Array()
	var forward := -view_basis.z
	for i in path.size() - 1:
		var a := path[i]
		var b := path[i + 1]
		var d := b - a
		var side := forward.cross(d).normalized()
		var n := maxi(1, roundi(d.length() / kink_every))
		out.append(a)
		for k in range(1, n):
			out.append(a + d * (float(k) / n) + side * randf_range(-jitter, jitter))
	out.append(path[path.size() - 1])
	return out


## La cinta: un quad por tramo del camino, de cara a la cámara, con el dibujo repetido (1 tramo = `tile_px.x` px de
## pantalla) y la misma variante en todo el rayo.
func _add_path(path: PackedVector3Array, view_basis: Basis, inv: Transform3D, alpha: float) -> void:
	var forward := -view_basis.z
	var half := tile_px.y / pixels_per_meter * 0.5 * width_scale
	var row := float(randi() % maxi(variants, 1))
	var v0 := row / variants
	var v1 := (row + 1.0) / variants
	var u := randf() # que no empiecen todos los rayos igual
	var color := Color(1, 1, 1, alpha)
	for i in path.size() - 1:
		var a := path[i]
		var b := path[i + 1]
		var d := b - a
		var on_screen := d - forward * d.dot(forward)
		var length_px := on_screen.length() * pixels_per_meter
		if length_px < 0.5:
			continue
		var side := forward.cross(on_screen).normalized() * half
		var u1 := u + length_px / tile_px.x
		var corners := [inv * (a - side), inv * (a + side), inv * (b + side), inv * (b - side)]
		var uvs := [Vector2(u, v1), Vector2(u, v0), Vector2(u1, v0), Vector2(u1, v1)]
		for k in [0, 1, 2, 0, 2, 3]:
			_mesh.surface_set_color(color)
			_mesh.surface_set_uv(uvs[k])
			_mesh.surface_add_vertex(corners[k])
		u = u1
