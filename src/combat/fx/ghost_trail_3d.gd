class_name GhostTrail3D
extends Node3D
## Fantasmas (estela de siluetas): copia la pose del personaje en ese momento y la deja quieta, fundiéndose con
## tramado. Sale sola al ir muy rápido (esquivas, carrerillas) o cuando alguien la pide con `burst()` (ataques con
## embestida, giros, teletransportes). Al teletransportarse deja una silueta en el sitio de salida y un destello en
## los dos sitios. Funciona igual en todos los peers (en las copias mide la velocidad con la posición que llega).
## Rendimiento: las siluetas se reutilizan (`pool_size`) y la pose se copia en la CPU solo cuando hace falta.

## Apagado = no deja siluetas (el destello del teletransporte sigue saliendo). Apagado por ahora en el jugador:
## el dueño lo quitó porque fallaba.
@export var enabled := true
## Personaje del que se copian las mallas (Avatar3D).
@export var source: Node3D
## Cuerpo que se mueve (para medir la velocidad y los teletransportes).
@export var mover: Node3D
## Material de las siluetas (fx_ghost.gdshader); cada silueta usa una copia para fundirse sola.
@export var material: ShaderMaterial
## Segundos que tarda en desaparecer cada silueta.
@export var life := 0.3
## Segundos entre siluetas.
@export var interval := 0.05
## Velocidad (m/s) a partir de la que salen solas.
@export var speed_threshold := 8.5
## Distancia (m) en un paso de física que cuenta como teletransporte.
@export var teleport_distance := 2.5
## Destello al teletransportarse (BurstFX).
@export var teleport_fx: PackedScene
@export var pool_size := 10

var _pool: Array[Dictionary] = []
var _next := 0
var _forced := 0.0
var _timer := 0.0
var _last := Vector3.INF
var _live := 0


func _ready() -> void:
	if DisplayServer.get_name() == "headless":
		set_physics_process(false) # sin pantalla no hay nada que ver (tests)
	if material:
		material = material.duplicate() # cada jugador tiñe las suyas
	top_level = true
	global_transform = Transform3D.IDENTITY


## Color de las siluetas (el de la estela del arma).
func set_color(c: Color) -> void:
	if material == null:
		return
	# más saturado que la estela: las siluetas tienen que leerse sobre la hierba
	var tint := Color.from_hsv(c.h, maxf(c.s, 0.65), 0.85)
	for mat: ShaderMaterial in [material] + _pool.map(func(g: Dictionary) -> ShaderMaterial: return g.mat):
		mat.set_shader_parameter(&"color", tint)
		mat.set_shader_parameter(&"rim_color", tint.lightened(0.6))


## Olvida dónde estaba (tras colocarlo a mano: que no cuente como teletransporte).
func reset() -> void:
	_last = Vector3.INF


## Siluetas durante `seconds` aunque no vaya rápido.
func burst(seconds: float) -> void:
	_forced = maxf(_forced, seconds)


func _physics_process(delta: float) -> void:
	if mover == null or source == null:
		return
	var here := mover.global_position
	var moved := 0.0 if _last == Vector3.INF else Vector2(here.x - _last.x, here.z - _last.z).length()
	if moved > teleport_distance:
		snapshot(_last - here) # silueta donde estaba
		BurstFX.spawn(teleport_fx, get_parent(), _last + Vector3(0, 0.9, 0))
		BurstFX.spawn(teleport_fx, get_parent(), here + Vector3(0, 0.9, 0))
	_last = here
	_forced = maxf(0.0, _forced - delta)
	_timer -= delta
	var fast := moved / maxf(delta, 0.0001) > speed_threshold and moved <= teleport_distance
	if (fast or _forced > 0.0) and _timer <= 0.0:
		_timer = interval
		snapshot()
	_fade(delta)


## Deja una silueta con la pose de ahora (desplazada `offset`).
func snapshot(offset := Vector3.ZERO) -> void:
	if not enabled or not source.is_visible_in_tree():
		return
	if _pool.size() < pool_size:
		var root := Node3D.new()
		add_child(root)
		_pool.append({"root": root, "parts": [], "mat": material.duplicate(), "t": 0.0})
	var ghost: Dictionary = _pool[_next]
	_next = (_next + 1) % pool_size
	var parts: Array = ghost.parts
	var used := 0
	for node in source.find_children("*", "MeshInstance3D", true, false):
		var mesh_instance := node as MeshInstance3D
		if mesh_instance.mesh == null or not mesh_instance.is_visible_in_tree():
			continue
		if mesh_instance.skin != null and mesh_instance.get_skin_reference() == null:
			continue
		if used >= parts.size():
			var part := MeshInstance3D.new()
			part.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			part.material_override = ghost.mat
			(ghost.root as Node3D).add_child(part)
			parts.append(part)
		var part := parts[used] as MeshInstance3D
		used += 1
		if mesh_instance.skin != null:
			var old := part.mesh as ArrayMesh if part.has_meta(&"baked") else null
			part.mesh = mesh_instance.bake_mesh_from_current_skeleton_pose(old)
			part.set_meta(&"baked", true)
		else:
			part.mesh = mesh_instance.mesh
			part.remove_meta(&"baked")
		part.global_transform = Transform3D(Basis(), offset) * mesh_instance.global_transform
		part.visible = true
	for i in range(used, parts.size()):
		(parts[i] as MeshInstance3D).visible = false
	(ghost.root as Node3D).visible = true
	ghost.t = life
	(ghost.mat as ShaderMaterial).set_shader_parameter(&"fade", 1.0)
	_live = pool_size


func _fade(delta: float) -> void:
	if _live <= 0:
		return
	var any := false
	for ghost in _pool:
		if ghost.t <= 0.0:
			continue
		ghost.t -= delta
		any = true
		if ghost.t <= 0.0:
			(ghost.root as Node3D).visible = false
		else:
			(ghost.mat as ShaderMaterial).set_shader_parameter(&"fade", ghost.t / life)
	if not any:
		_live = 0
