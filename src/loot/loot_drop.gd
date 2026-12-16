class_name LootDrop
extends Node3D
## Objeto tirado en el suelo, estilo Diablo: sale del bicho en un arco, rebota y se queda brillando según su rareza
## (haz de luz, anillo, chispas, luz...). Se recoge pasando por encima. El nombre lo pinta el HUD (`LootLabels`).
##
## RED: lo crea el host con el MultiplayerSpawner de LootDirector (nombre, objeto, rareza, origen y destino iguales en
## todos), así la caída se ve igual en todos sin mandar nada más. Para recogerlo, el jugador local se lo pide al host
## (`_request_pickup`), que comprueba la distancia, se lo da (`Player3D.receive_item`) y lo borra.

## Haz de luz y anillo en el suelo (rarezas altas).
@export var beam_scene: PackedScene
## Chispas que suben alrededor (rarezas altas).
@export var sparkles_scene: PackedScene
## Chispas y destello al tocar el suelo.
@export var burst_scene: PackedScene
## Distancia para recogerlo (m).
@export var pickup_radius := 1.1
## Segundos que dura en el suelo antes de desaparecer.
@export var lifetime := 300.0

var item: ItemData
var rarity: RarityData
## Desde dónde sale (encima del bicho) y dónde cae.
var from := Vector3.ZERO
var to := Vector3.ZERO
## Ya está en el suelo (el HUD enseña su nombre).
var landed := false
## Alguien lo ha cogido.
var taken := false

var _time := 0.0
var _segments: Array[Vector3] = [] # (altura, duración, inicio) de cada tramo: el arco y los botes
var _flight_time := 0.0
var _rest_yaw := 0.0
var _ground_time := 0.0
var _request_cooldown := 0.0
var _base_light := 0.0

@onready var pivot: Node3D = $Pivot
@onready var model_holder: Node3D = $Pivot/Model
@onready var glow: OmniLight3D = $Glow
@onready var trail: CPUParticles3D = $Trail
@onready var sound: AudioStreamPlayer3D = $Sound


func _ready() -> void:
	add_to_group(&"loot_drops")
	var rng := RandomNumberGenerator.new()
	rng.seed = hash(String(name))
	_rest_yaw = rng.randf() * TAU
	_add_model()
	# arco + botes, cada uno más bajo y corto
	var height := rarity.pop_height
	var duration := rarity.pop_time
	_segments.append(Vector3(height, duration, 0.0))
	_flight_time = duration
	for i in rarity.bounces:
		height *= 0.22
		duration *= 0.45
		_segments.append(Vector3(height, duration, _flight_time))
		_flight_time += duration
	trail.color = rarity.color
	trail.emitting = rarity.trail
	glow.light_color = rarity.color
	glow.visible = false
	position = from
	pivot.rotation.y = _rest_yaw


func label_point() -> Vector3:
	return global_position + Vector3(0, 0.45 + pivot.position.y, 0)


func _physics_process(delta: float) -> void:
	_time += delta
	if not landed:
		_fly()
		return
	_ground_time += delta
	# flotar y girar (rarezas altas)
	if rarity.hover > 0.0:
		var rise := clampf(_ground_time / 0.5, 0.0, 1.0)
		pivot.position.y = rarity.hover * rise + sin(_ground_time * 2.2) * 0.06 * rise
		model_holder.rotation.x = lerpf(-PI * 0.5, 0.0, rise)
		pivot.rotation.y += rarity.idle_spin * TAU * delta
	if glow.visible and rarity.label_pulse:
		glow.light_energy = _base_light * (0.8 + 0.25 * sin(_ground_time * 4.0))
	if multiplayer.is_server() and _ground_time > lifetime and not taken:
		queue_free()
	if not taken:
		_check_pickup(delta)


func _fly() -> void:
	var t := _time
	var segment := _segments[0]
	for s in _segments:
		if t >= s.z:
			segment = s
	var k := clampf((t - segment.z) / segment.y, 0.0, 1.0)
	var start := from if segment == _segments[0] else to
	var flat := start.lerp(to, k)
	position = flat + Vector3.UP * 4.0 * segment.x * k * (1.0 - k)
	if segment == _segments[0]:
		# da vueltas en el aire y llega tumbado
		pivot.rotation = Vector3(TAU * rarity.spin_turns * k, _rest_yaw, 0.0)
	else:
		pivot.rotation = Vector3(0.0, _rest_yaw, 0.0)
	if t >= _flight_time:
		position = to
		_land()


func _land() -> void:
	landed = true
	trail.emitting = false
	var color := rarity.color
	if burst_scene and rarity.burst_amount > 0:
		var burst := burst_scene.instantiate() as Node3D
		for node in burst.find_children("*", "CPUParticles3D", true, false):
			var particles := node as CPUParticles3D
			particles.color = color
			particles.amount = rarity.burst_amount
		for node in burst.find_children("*", "OmniLight3D", true, false):
			(node as OmniLight3D).light_color = color
		get_parent().add_child(burst)
		burst.global_position = global_position + Vector3(0, 0.15, 0)
	if beam_scene and (rarity.beam_height > 0.0 or rarity.ring_size > 0.0):
		var beam := beam_scene.instantiate() as LootBeam
		add_child(beam)
		beam.setup(color, rarity.beam_height, rarity.ring_size)
	if sparkles_scene and rarity.sparkles:
		var sparkles := sparkles_scene.instantiate() as Node3D
		for node in sparkles.find_children("*", "CPUParticles3D", true, false):
			(node as CPUParticles3D).color = color
		add_child(sparkles)
	if rarity.light_energy > 0.0:
		_base_light = rarity.light_energy
		glow.light_energy = _base_light
		glow.visible = true
	if rarity.land_sound:
		sound.stream = rarity.land_sound
		sound.play()
	var me := _local_player()
	if rarity.shake > 0.0 and me and me.global_position.distance_to(global_position) < 16.0:
		Events.camera_shake_requested.emit(rarity.shake, 0.3)


## El modelo del objeto, tumbado y centrado (se coge de su escena de equipo).
func _add_model() -> void:
	var equipment := item as EquipmentData
	if equipment == null or equipment.scene == null:
		return
	var model := equipment.scene.instantiate() as Node3D
	model_holder.add_child(model)
	var box := AABB()
	var first := true
	for node in model.find_children("*", "MeshInstance3D", true, false):
		var mesh := node as MeshInstance3D
		var local := model_holder.global_transform.affine_inverse() * mesh.global_transform * mesh.get_aabb()
		box = local if first else box.merge(local)
		first = false
	model.position = -box.get_center()
	model_holder.rotation.x = -PI * 0.5


func _local_player() -> Player3D:
	for node in get_tree().get_nodes_in_group(&"players"):
		var player := node as Player3D
		if player and player.is_local():
			return player
	return null


func _check_pickup(delta: float) -> void:
	_request_cooldown -= delta
	if _request_cooldown > 0.0 or _ground_time < 0.25:
		return
	var me := _local_player()
	if me == null or me.is_dead():
		return
	var d := me.global_position - global_position
	if Vector2(d.x, d.z).length() < pickup_radius and absf(d.y) < 2.0:
		_request_cooldown = 0.5
		# la bolsa la conoce su dueño: si no cabe, ni se pide (se queda en el suelo hasta que caduca, `lifetime`)
		if not me.has_room_for(item):
			me.bag_full.emit()
			_request_cooldown = 2.0
			return
		_request_pickup.rpc_id(1)


## Un jugador lo pide; el host decide.
@rpc("any_peer", "call_local", "reliable")
func _request_pickup() -> void:
	if not multiplayer.is_server() or taken:
		return
	var sender := multiplayer.get_remote_sender_id()
	var player: Player3D = null
	for node in get_tree().get_nodes_in_group(&"players"):
		if (node as Player3D).get_multiplayer_authority() == sender:
			player = node as Player3D
	if player == null or player.is_dead():
		return
	var d := player.global_position - global_position
	if Vector2(d.x, d.z).length() > pickup_radius + 1.5:
		return
	taken = true
	player.receive_item.rpc_id(sender, item.resource_path, rarity.resource_path)
	_picked.rpc(sender)
	get_tree().create_timer(0.3).timeout.connect(queue_free)


## En todos: el objeto vuela hacia quien lo coge y desaparece.
@rpc("authority", "call_local", "reliable")
func _picked(peer_id: int) -> void:
	taken = true
	glow.visible = false
	var target := global_position + Vector3.UP
	for node in get_tree().get_nodes_in_group(&"players"):
		if (node as Player3D).get_multiplayer_authority() == peer_id:
			target = (node as Node3D).global_position + Vector3(0, 1.0, 0)
	set_physics_process(false)
	var tween := create_tween().set_parallel()
	tween.tween_property(self, "global_position", target, 0.25).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_BACK)
	tween.tween_property(pivot, "scale", Vector3.ONE * 0.1, 0.25).set_ease(Tween.EASE_IN)
