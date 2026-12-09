class_name MobDirector
extends Node
## Hace aparecer bichos alrededor de los jugadores que están fuera de la base, sin parar (estilo Terraria): grupos
## fuera de la cámara, hasta un tope por jugador, más fuertes cuanto más lejos (zona de dificultad del mapa), y los
## que se quedan lejos de todos desaparecen. Dentro del círculo seguro de la base no sale nada.
##
## RED: solo el host decide y crea los bichos con su MultiplayerSpawner (`spawner`); todos los peers los ven igual.

@export var land: WorldStreamer
@export var spawner: MultiplayerSpawner
@export var mob_scene: PackedScene
@export_group("Tipos")
## Tipos de bicho y lo a menudo que sale cada uno (mismo orden).
@export var types: Array[MobData] = []
@export var weights: PackedFloat32Array = []
@export_group("Reglas")
## Radio (m) alrededor de la base en el que no aparece nada.
@export var safe_radius := 30.0
## Bichos vivos como mucho alrededor de cada jugador (dentro de `count_radius`).
@export var max_per_player := 10
@export var count_radius := 40.0
## Bichos vivos como mucho en todo el mundo.
@export var max_total := 50
## Segundos entre intentos de hacer aparecer un grupo.
@export var spawn_interval := 1.5
## Distancia al jugador a la que aparecen (fuera de la pantalla).
@export var spawn_distance_min := 20.0
@export var spawn_distance_max := 28.0
## Bichos por grupo.
@export var pack_min := 1
@export var pack_max := 3
## Desaparecen si no hay ningún jugador a menos de esto (m).
@export var despawn_distance := 60.0
## Apagado no sale nada (los tests lo usan).
@export var enabled := true

var _timer := 0.0
var _counter := 0


func _ready() -> void:
	spawner.spawn_function = _spawn_mob


func _physics_process(delta: float) -> void:
	if not multiplayer.is_server() or land == null or land.map == null:
		return
	_timer -= delta
	if _timer > 0.0:
		return
	_timer = spawn_interval
	_despawn_far()
	if not enabled:
		return
	var mobs := get_tree().get_nodes_in_group(&"mobs")
	if mobs.size() >= max_total:
		return
	for node in get_tree().get_nodes_in_group(&"players"):
		var player := node as Player3D
		if player == null or player.is_dead():
			continue
		var p := player.global_position
		if Vector2(p.x, p.z).length() < safe_radius:
			continue
		var near := 0
		for mob in mobs:
			if (mob as Node3D).global_position.distance_to(p) < count_radius:
				near += 1
		if near >= max_per_player:
			continue
		_spawn_pack_near(p)


## Crea un bicho ya (para pruebas y tests). Devuelve su nombre.
func spawn_now(type_index: int, position: Vector3, level: int = 1) -> String:
	_counter += 1
	var mob_name := "Mob%d" % _counter
	position.y = land.height_at(position.x, position.z) + 0.3 if land and land.map else position.y
	spawner.spawn({"name": mob_name, "type": type_index, "pos": position, "level": level})
	return mob_name


func _spawn_pack_near(center: Vector3) -> void:
	var spot := _find_spot(center)
	if spot == Vector3.INF:
		return
	var type_index := _pick_type()
	var level := 1 + int(land.map.tier[land.map.index(land.map.cell_at(spot.x, spot.z))])
	for i in randi_range(pack_min, pack_max):
		var offset := Vector3(randf_range(-2.0, 2.0), 0, randf_range(-2.0, 2.0))
		var where := spot + offset
		if land.sample(where.x, where.z).y > 0.05:
			where = spot
		spawn_now(type_index, where, level)


## Un sitio llano (sin montaña), fuera de la base y a la distancia buscada del jugador.
func _find_spot(center: Vector3) -> Vector3:
	for attempt in 12:
		var angle := randf() * TAU
		var dist := randf_range(spawn_distance_min, spawn_distance_max)
		var spot := center + Vector3(cos(angle) * dist, 0, sin(angle) * dist)
		if Vector2(spot.x, spot.z).length() < safe_radius + 3.0:
			continue
		if land.sample(spot.x, spot.z).y > 0.05:
			continue
		var too_close := false
		for node in get_tree().get_nodes_in_group(&"players"):
			if (node as Node3D).global_position.distance_to(spot) < spawn_distance_min * 0.8:
				too_close = true
		if not too_close:
			return spot
	return Vector3.INF


func _pick_type() -> int:
	var total := 0.0
	for i in types.size():
		total += weights[i] if i < weights.size() else 1.0
	var roll := randf() * total
	for i in types.size():
		roll -= weights[i] if i < weights.size() else 1.0
		if roll <= 0.0:
			return i
	return types.size() - 1


func _despawn_far() -> void:
	var players := get_tree().get_nodes_in_group(&"players")
	for node in get_tree().get_nodes_in_group(&"mobs"):
		var mob := node as Node3D
		var keep := false
		for player in players:
			if (player as Node3D).global_position.distance_to(mob.global_position) < despawn_distance:
				keep = true
				break
		if not keep:
			mob.queue_free()


## Corre en todos los peers (MultiplayerSpawner): mismo nombre, tipo y sitio en todos.
func _spawn_mob(info: Dictionary) -> Node:
	var mob := mob_scene.instantiate() as Mob3D
	mob.name = info.name
	mob.data = types[info.type]
	mob.level = info.level
	mob.position = info.pos
	return mob
