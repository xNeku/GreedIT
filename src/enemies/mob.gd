class_name Mob3D
extends CharacterBody3D
## Bicho: persigue al jugador vivo más cercano y le pega (cuerpo a cuerpo) o le dispara desde lejos manteniendo la
## distancia. Cómo es (vida, daño, velocidad, animaciones, tamaño) lo dice su MobData; esta escena vale para todos.
##
## RED: el host simula (IA, física, vida) y el nodo Sync reparte posición, giro, animación y vida. Los golpes que
## recibe llegan por su Hurtbox al host (Hurtbox3D reenvía); los números de daño y el destello salen en todos por RPC.
## Lo crea el host con el MultiplayerSpawner de MobDirector (nombre igual en todos).

signal died(mob: Mob3D)

@export var data: MobData
@export var damage_label_scene: PackedScene
## Segundos que se queda el cuerpo antes de desaparecer.
@export var corpse_time := 3.0
## Distancia a la que se aparta de otros bichos para no amontonarse (m).
@export var personal_space := 1.2
@export var gravity := 30.0

## Nivel (zona de dificultad): multiplica vida y daño.
var level := 1
var health := 1.0
var yaw := 0.0:
	set(value):
		yaw = value
		if is_node_ready():
			body_holder.rotation.y = value
## "clip#contador#velocidad" (como el jugador): al cambiar se reproduce en las copias.
var net_anim := "":
	set(value):
		if value == net_anim:
			return
		var old := net_anim
		net_anim = value
		if is_node_ready() and not is_multiplayer_authority():
			_apply_anim(value, old)

var body: Avatar3D
var _squash: Tween
var _anim_counter := 0
var _cooldown := 0.5
var _attack_t := -1.0
var _attack_length := 1.0
var _hit_done := false
var _stagger := 0.0
var _knock := Vector3.ZERO
var _dead := false
## Peer del último jugador que le pegó (las quemaduras no traen golpe).
var killer_peer := 0
## Jugadores que le han hecho daño (peer -> true): la baja cuenta para todos ellos.
var damagers := {}
var _dead_time := 0.0
## En el aire por un golpe (lanzado): sin IA hasta que cae.
var _airborne := false
## Segundos que le quedan flotando arriba.
var _hang := 0.0
## Cayendo estampado: al tocar el suelo se queda aturdido.
var _slamming := false
## Atraído hacia un punto (agrupar): velocidad y segundos.
var _pull := Vector3.ZERO
var _pull_time := 0.0

static var _tinted := {} # [tinte, material] -> material tintado (compartido entre bichos del mismo tipo)

@onready var body_holder: Node3D = $BodyHolder
@onready var hurtbox: Hurtbox3D = $Hurtbox
@onready var label_spawn: Marker3D = $LabelSpawn
@onready var status: CombatStatus3D = $Status


func _ready() -> void:
	add_to_group(&"mobs")
	body = data.body_scene.instantiate() as Avatar3D
	body_holder.add_child(body)
	body_holder.scale = data.body_scale
	body_holder.rotation.y = yaw
	label_spawn.position.y *= data.body_scale.y
	_apply_tint()
	if is_multiplayer_authority():
		health = maxf(1.0, data.max_health * _level_factor(0.5))
		hurtbox.hit_received.connect(_on_hit)
		status.dot_damage.connect(func(amount: int) -> void: _take_damage(amount, false, null))
		_play(data.idle_clip)
	elif net_anim != "":
		_apply_anim(net_anim, "")


func _level_factor(per_level: float) -> float:
	return 1.0 + per_level * (level - 1)


func is_dead() -> bool:
	return _dead


# --- IA (solo el host) ------------------------------------------------------

func _physics_process(delta: float) -> void:
	if not is_multiplayer_authority():
		return
	if _dead:
		_dead_time += delta
		if _dead_time >= corpse_time:
			queue_free()
		velocity = Vector3(0, velocity.y - gravity * delta if not is_on_floor() else -1.0, 0)
		move_and_slide()
		return
	_cooldown -= delta
	_stagger -= delta
	var target := _nearest_player()
	var wish := Vector3.ZERO
	var helpless := _airborne or status.is_stunned()
	if helpless:
		_attack_t = -1.0
	elif _attack_t >= 0.0:
		_attack_t += delta
		if not _hit_done and _attack_t >= data.attack_hit_time * _attack_length:
			_hit_done = true
			_strike(target)
		if _attack_t >= _attack_length:
			_attack_t = -1.0
			_cooldown = data.attack_cooldown
	elif _stagger <= 0.0 and target:
		var to := target.global_position - global_position
		to.y = 0.0
		var dist := to.length()
		var facing := _face(to, delta)
		if dist <= data.attack_range and _cooldown <= 0.0 and facing > 0.85 and (data.keep_distance <= 0.0 or dist >= data.keep_distance * 0.6):
			_start_attack()
		elif data.keep_distance > 0.0 and dist < data.keep_distance:
			wish = -to.normalized()
		elif dist > data.attack_range * 0.85:
			wish = to.normalized()
	if not _airborne:
		wish += _separation()
	var flat := wish.limit_length(1.0) * data.move_speed * status.speed_factor()
	_knock = _knock.move_toward(Vector3.ZERO, 30.0 * delta)
	if _pull_time > 0.0:
		_pull_time -= delta
		flat = _pull
	# en el aire: cae despacio mientras flota (golpes que lo dejan colgado)
	var g := gravity
	if _airborne and _hang > 0.0 and velocity.y < 1.5:
		_hang -= delta
		g *= 0.06
		velocity.y = maxf(velocity.y, -0.8)
	var on_floor := is_on_floor() and not (_airborne and velocity.y > 0.0)
	velocity = Vector3(flat.x + _knock.x, velocity.y - g * delta if not on_floor else -1.0, flat.z + _knock.z)
	move_and_slide()
	if _airborne and is_on_floor() and velocity.y <= 0.0:
		_airborne = false
		_hang = 0.0
		if _slamming:
			_slamming = false
			status.stun = maxf(status.stun, 0.8)
	if helpless:
		return
	if _attack_t < 0.0 and _stagger <= 0.0:
		if flat.length() > 0.5:
			_play(data.walk_clip, data.walk_anim_speed)
		else:
			_play(data.idle_clip)


func _nearest_player() -> Node3D:
	var best: Node3D = null
	var best_d := data.aggro_range
	for node in get_tree().get_nodes_in_group(&"players"):
		var player := node as Player3D
		if player == null or player.is_dead():
			continue
		var d := player.global_position.distance_to(global_position)
		if d < best_d:
			best_d = d
			best = player
	return best


## Gira hacia una dirección; devuelve lo bien que la mira (1 = de frente).
func _face(direction: Vector3, delta: float) -> float:
	if direction.length() < 0.01:
		return 0.0
	var target_yaw := atan2(direction.x, direction.z)
	var step := deg_to_rad(data.turn_speed) * delta
	var diff := wrapf(target_yaw - yaw, -PI, PI)
	yaw = wrapf(yaw + clampf(diff, -step, step), -PI, PI)
	return cos(diff)


## Empujón suave para separarse de los bichos de alrededor.
func _separation() -> Vector3:
	var push := Vector3.ZERO
	for node in get_tree().get_nodes_in_group(&"mobs"):
		if node == self:
			continue
		var other := node as Mob3D
		var away := global_position - other.global_position
		away.y = 0.0
		var d := away.length()
		if d < personal_space and d > 0.001:
			push += away / d * (1.0 - d / personal_space)
	return push


func _start_attack() -> void:
	_attack_t = 0.0
	_hit_done = false
	_attack_length = body.clip_length(data.attack_clip) / maxf(data.attack_anim_speed, 0.01)
	_play(data.attack_clip, data.attack_anim_speed, true)


func _strike(target: Node3D) -> void:
	var forward := Vector3(sin(yaw), 0, cos(yaw))
	var damage := data.damage * _level_factor(0.35)
	if data.projectile_scene:
		if target == null:
			return
		var origin := global_position + Vector3(0, 1.5 * data.body_scale.y, 0) + forward * 0.5
		var aim := (target.global_position + Vector3(0, 1.0, 0) - origin).normalized()
		_throw.rpc(origin, aim, damage)
		return
	for node in get_tree().get_nodes_in_group(&"players"):
		var player := node as Player3D
		if player == null or player.is_dead():
			continue
		var to := player.global_position - global_position
		to.y = 0.0
		if to.length() > data.attack_range + 0.6 or (to.length() > 0.3 and forward.dot(to.normalized()) < 0.3):
			continue
		var hit := HitData.roll(damage, 1.0, 0.05, 1.5)
		hit.knockback = Vector2(to.x, to.z).normalized() * data.knockback
		hit.source = self
		hit.attack_name = &"mob"
		player.hurtbox.receive_hit(hit)


## El proyectil sale en todos; solo la copia del host hace daño.
@rpc("authority", "call_local", "reliable")
func _throw(origin: Vector3, direction: Vector3, damage: float) -> void:
	var projectile := data.projectile_scene.instantiate() as Projectile3D
	projectile.direction = direction
	projectile.speed = data.projectile_speed
	projectile.damage = damage
	projectile.crit_chance = 0.0
	projectile.shooter = self
	projectile.visual_only = not is_multiplayer_authority()
	get_parent().add_child(projectile)
	projectile.global_position = origin


# --- Daño recibido (host) ---------------------------------------------------

func _on_hit(hit: HitData) -> void:
	if _dead:
		return
	var factor := status.apply(hit)
	_knock = Vector3(hit.knockback.x, 0, hit.knockback.y) * data.knockback_taken
	if hit.pull_to != Vector3.INF:
		var to := hit.pull_to - global_position
		to.y = 0.0
		_pull_time = 0.2
		_pull = to / _pull_time
		_knock = Vector3.ZERO
	if hit.launch > 0.0:
		velocity.y = maxf(velocity.y, hit.launch * data.knockback_taken)
		_airborne = true
		_hang = maxf(_hang, hit.hang)
	if hit.slam and (_airborne or not is_on_floor()):
		velocity.y = -26.0
		_slamming = true
		_hang = 0.0
	if hit.amount <= 0:
		return # golpes sin daño (atraer a los enemigos)
	var amount := maxi(1, roundi(hit.amount * factor))
	if not _take_damage(amount, hit.is_crit, hit):
		return
	if hit.amount >= data.stagger_damage or hit.launch > 0.0 or hit.stun > 0.0:
		_stagger = 0.35
		_attack_t = -1.0
		_cooldown = maxf(_cooldown, 0.3)
		_play(data.hit_clip, 1.4, true)


## Resta vida y enseña el número (y el golpe, si `hit` no es null). Devuelve false si ha muerto.
func _take_damage(amount: int, is_crit: bool, hit: HitData) -> bool:
	if _dead:
		return false
	health -= amount
	var flags := 0
	var push := Vector2.ZERO
	var source_peer := 0
	if hit:
		push = hit.knockback
		flags |= HitFX.Flag.LAUNCH if hit.launch > 0.0 else 0
		flags |= HitFX.Flag.HEAVY if hit.slam else 0
		flags |= HitFX.Flag.PLAIN if hit.shock > 0.0 else 0 # el rayo trae su chispazo
		if hit.source and hit.source.is_inside_tree():
			source_peer = hit.source.get_multiplayer_authority()
			killer_peer = source_peer
			if source_peer > 0:
				damagers[source_peer] = true
	if health <= 0.0:
		flags |= HitFX.Flag.LETHAL
	_show_hit.rpc(amount, is_crit, push, flags, source_peer if hit else -1)
	if health <= 0.0:
		_die()
		return false
	return true


func _die() -> void:
	status.clear()
	_dead = true
	_attack_t = -1.0
	collision_layer = 0
	collision_mask = 1
	hurtbox.set_deferred(&"monitorable", false)
	_play(data.death_clip, 1.0, true)
	died.emit(self)
	Events.mob_died.emit(self)


## `source_peer` = quien dio el golpe (-1 = quemadura o sangrado: sin chispas).
@rpc("authority", "call_local", "reliable")
func _show_hit(amount: int, is_crit: bool, push: Vector2, flags: int, source_peer: int) -> void:
	if source_peer >= 0:
		var center := global_position + Vector3(0, 1.1 * data.body_scale.y, 0)
		HitFX.show(get_parent(), center, push, is_crit, flags, source_peer, global_position)
	# sin destello: solo se aplasta y estira un poco (muelle); en masa basta con eso y los estados
	if _squash:
		_squash.kill()
	var base := data.body_scale
	body_holder.scale = base * (Vector3(1.12, 0.88, 1.12) if is_crit else Vector3(1.06, 0.93, 1.06))
	_squash = create_tween()
	_squash.tween_property(body_holder, ^"scale", base, 0.28).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
	if damage_label_scene:
		var label := damage_label_scene.instantiate() as DamageLabel3D
		label.amount = amount
		label.is_crit = is_crit
		get_parent().add_child(label)
		label.global_position = label_spawn.global_position + Vector3(randf_range(-0.4, 0.4), 0, 0)


# --- Animación y aspecto ---------------------------------------------------

func _play(clip: String, speed: float = 1.0, restart: bool = false) -> void:
	var parts := net_anim.split("#")
	if parts[0] == clip and not restart:
		if parts.size() > 2 and is_equal_approx(float(parts[2]), speed):
			return
		net_anim = "%s#%s#%.2f" % [clip, parts[1], speed]
		body.set_speed(clip, speed)
		return
	_anim_counter += 1
	net_anim = "%s#%d#%.2f" % [clip, _anim_counter, speed]
	body.play(clip, speed, restart)


## En las copias: mismo clip y contador = solo cambia la velocidad; si no, empieza el clip.
func _apply_anim(value: String, old: String) -> void:
	if body == null:
		return
	var parts := value.split("#")
	var old_parts := old.split("#")
	var speed := float(parts[2]) if parts.size() > 2 else 1.0
	if old_parts.size() > 1 and parts.size() > 1 and old_parts[0] == parts[0] and old_parts[1] == parts[1]:
		body.set_speed(parts[0], speed)
	else:
		body.play(parts[0], speed, true)


## Tiñe el cuerpo (los colores de sus materiales por `data.tint`).
func _apply_tint() -> void:
	if data.tint == Color.WHITE:
		return
	for node in body.find_children("*", "MeshInstance3D", true, false):
		var mesh := node as MeshInstance3D
		if not mesh.visible or mesh.mesh == null:
			continue
		for i in mesh.mesh.get_surface_count():
			var source := mesh.get_active_material(i) as ShaderMaterial
			if source == null:
				continue
			var key := [data.tint, source]
			if not _tinted.has(key):
				var copy := source.duplicate() as ShaderMaterial
				var base: Variant = source.get_shader_parameter(&"albedo_color")
				copy.set_shader_parameter(&"albedo_color", (base if base is Color else Color.WHITE) * data.tint)
				_tinted[key] = copy
			mesh.set_surface_override_material(i, _tinted[key])
