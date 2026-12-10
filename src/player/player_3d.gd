class_name Player3D
extends CharacterBody3D
## Jugador del juego 3D (ARPG con cámara en diagonal o isométrica).
##
## RED (mismas reglas que el 2D, ver AGENTS.md): el dueño simula todo; las copias remotas reciben por el nodo
## Sync la posición, el giro (`yaw`), la animación (`net_anim`), la carga y el equipo, y por RPC los disparos
## (`_fire`) y los efectos (`_spawn_fx`).
##
## Combate (los números en el Weapon3DData de cada arma):
##   clic izq.: combo · mantener: ataque cargado o ráfaga · clic der.: especial · mantener: especial cargado
##   atacar en el aire: ataque aéreo (caída en picado) · clic rueda: bola de fuego (gasta maná)
## Movimiento: WASD (relativo a la cámara) · Espacio: salto hacia donde corres · Shift: esquiva.
## Equipo: solo se usa lo que llevas puesto (`main_hand`/`off_hand`); sin arma = puños (`unarmed`). Lo recogido va a
## la bolsa (`inventory`) y se equipa desde el panel del personaje (C). Talentos (T): `talent_ranks` y `stat()`.

signal weapon_changed(weapon: Weapon3DData)
signal health_changed(health: float, max_health: float)
signal mana_changed(mana: float, max_mana: float)
signal spell_changed(spell: Spell3DData)
## Experiencia o nivel cambiados (solo en el ordenador de este jugador).
signal xp_changed(level: int, xp: int, needed: int)
## Ha recogido un objeto del suelo (solo en el ordenador de este jugador).
signal item_received(item: ItemData, rarity: RarityData)
## Cambió la bolsa o lo equipado (solo en el ordenador de este jugador).
signal inventory_changed
signal stamina_changed(stamina: float, max_stamina: float)
## Intentó algo sin estamina suficiente (el HUD hace parpadear la barra).
signal stamina_denied
## Racha de golpes (barra de combo): golpes seguidos y tiempo que queda (0..1) antes de perderla.
signal streak_changed(hits: int, time_left: float)
## Cambiaron los talentos o las estadísticas que dependen de ellos.
signal stats_changed

## Ranuras de equipo (el panel del personaje tiene un hueco para cada una).
const EQUIP_SLOTS: Array[StringName] = [&"head", &"neck", &"shoulders", &"chest", &"back", &"wrists", &"hands",
	&"waist", &"legs", &"feet", &"ring_1", &"ring_2", &"talisman_1", &"talisman_2", &"potion_1", &"potion_2",
	&"main_hand", &"spell", &"off_hand"]

@export_group("Movimiento")
@export var move_speed := 7.5
## Aceleración y frenada (más = más directo).
@export var acceleration := 95.0
@export var friction := 120.0
## Velocidad de giro del cuerpo hacia donde corre.
@export var turn_speed := 24.0

@export_group("Salto")
@export var gravity := 36.0
## Gravedad extra al caer (salto menos flotante).
@export var fall_gravity_multiplier := 1.45
@export var jump_velocity := 12.0
## Impulso horizontal del salto hacia donde corres (estilo Conquer).
@export var jump_forward_speed := 10.0
## Control en el aire (0 = ninguno, 1 = como en el suelo).
@export_range(0.0, 1.0) var air_control := 0.25
## Altura a partir de la cual los golpes te pasan por debajo (esquivar saltando).
@export var dodge_height := 0.9
## Segundos de aterrizaje en los que vas más lento.
@export var land_recovery := 0.1
## Velocidad de caída del ataque en picado.
@export var plunge_speed := 30.0

@export_group("Esquiva")
@export var dodge_speed := 16.0
@export var dodge_time := 0.3
## Segundos tras la esquiva en los que la voltereta termina (te levantas): vas más lento y no se corta la animación.
@export var dodge_recovery := 0.15
@export var dodge_cooldown := 0.4

@export_group("Equipo")
## El personaje (escena con Avatar3D).
@export var avatar_scene: PackedScene
## Arma con la que empiezas.
@export var starting_main_hand: Weapon3DData
## Mano izquierda con la que empiezas (escudo; solo se ve con armas que lo admiten, `allows_shield`).
@export var starting_off_hand: EquipmentData
## Lo que llevas en la bolsa al empezar (para probar armas desde el panel del personaje).
@export var starting_bag: Array[ItemData] = []
## Huecos de la bolsa.
@export var bag_size := 40
## Arma cuando no llevas ninguna (los puños).
@export var unarmed: Weapon3DData

@export_group("Vida y magia")
@export var max_health := 100.0
## Segundos invulnerable tras recibir un golpe.
@export var hurt_invulnerability := 0.5
## Segundos tumbado antes de reaparecer al morir.
@export var respawn_time := 2.5
## Hechizos que lleva (la rueda del ratón cambia entre ellos; el clic de la rueda lanza el elegido).
@export var spells: Array[Spell3DData] = []
## Efecto que sale encima del personaje al esquivar (un AuraFX).
@export var dash_fx: PackedScene
@export var max_mana := 100.0
@export var mana_regen := 12.0
@export var health_regen := 0.0

@export_group("Estamina")
@export var max_stamina := 100.0
## Estamina por segundo que se recupera...
@export var stamina_regen := 35.0
## ...pasado este rato sin gastarla.
@export var stamina_regen_delay := 0.6
@export var dodge_stamina_cost := 25.0
@export var jump_stamina_cost := 0.0

@export_group("Racha de golpes (barra de combo)")
## Segundos sin golpear hasta perder la racha.
@export var streak_timeout := 3.0

@export_group("Legado (talentos)")
## Las 4 ramas del árbol de Legado (el panel de la T las enseña).
@export var legacy_trees: Array[TalentTree] = []

@export_group("Experiencia")
## Experiencia que pide pasar del nivel 1 al 2.
@export var xp_base := 100
## Cuánto más pide cada nivel que el anterior (1.15 = un 15 % más).
@export var xp_growth := 1.15
@export var max_level := 100
## Efecto que sale al subir de nivel (en todos los peers).
@export var level_up_fx: PackedScene

# --- Estado sincronizado (nodo Sync) ---
var yaw := 0.0:
	set(value):
		yaw = value
		if is_node_ready() and not is_local():
			avatar_holder.rotation.y = value
## "clip#contador#velocidad": al cambiar, se reproduce en las copias remotas.
## Mismo clip y contador con otra velocidad = sigue la animación sin reiniciarla (cargas, carrera).
var net_anim := "":
	set(value):
		if value == net_anim:
			return
		var old := net_anim
		net_anim = value
		if is_node_ready() and not is_local() and avatar:
			_apply_net_anim(old, value)
var charging := false:
	set(value):
		charging = value
		if is_node_ready():
			charge_particles.emitting = value
## Arma y mano izquierda puestas (ruta del recurso; viajan por Sync para que los demás las vean).
var main_hand_path := "":
	set(value):
		main_hand_path = value
		if is_node_ready():
			_equip_weapon()
var off_hand_path := "":
	set(value):
		off_hand_path = value
		if is_node_ready():
			_equip_weapon()
var health := 100.0
## Nivel del personaje (sincronizado para que los demás lo vean).
var level := 1

# --- Estado local (solo en el ordenador de este jugador) ---
var xp := 0
## Puntos para el árbol de Legado (1 por nivel).
var legacy_points := 0
## Bolsa: {"item": ItemData, "rarity": RarityData} en orden (el panel del personaje la enseña).
var inventory: Array[Dictionary] = []
## Lo equipado por ranura (`EQUIP_SLOTS`): {"item": ItemData, "rarity": RarityData}.
var equipment: Dictionary[StringName, Dictionary] = {}
## Puntos puestos en cada talento.
var talent_ranks: Dictionary[TalentData, int] = {}
var stamina := 100.0
var streak_hits := 0
var _streak_timer := 0.0
var _stamina_delay := 0.0
## Valores base (los de las @export) antes de sumar talentos.
var _base := {}

var mana := 100.0
var _hurt_timer := 0.0
var _dead_timer := 0.0
var _respawn_point := Vector3.ZERO
var avatar: Avatar3D
var current_weapon: Weapon3DData
## Si no es null, se apunta aquí en vez de al ratón (tests, mando).
var aim_target_override: Variant = null
## Si no es null, se usa como dirección de movimiento (tests): Vector2 como el de WASD.
var move_input_override: Variant = null

var _anim_counter := 0
# ataque en curso
var _attack: Attack3D
var _attack_key := ""
var _attack_time := 0.0
var _attack_length := 0.0
var _attack_fired := false
var _attack_bonus := 1.0
var _attack_speed := 1.0
## Animación de recuperación en curso (Attack3D.recovery_clip): no se corta por el reposo, solo al moverse.
var _recovering_clip := ""
var _leaping := false
var _plunging := false
var _queued := false
var _combo_step := 0
var _combo_timer := 0.0
var _lunge := Vector3.ZERO
# botones mantenidos
var _primary_down := false
var _primary_time := 0.0
var _primary_pending := false
var _secondary_down := false
var _secondary_time := 0.0
var _secondary_pending := false
var _charge_key := ""
var _charge_time := 0.0
var _charge_full := false
# otros
var _alt_cooldown := 0.0
var _spell_cooldown := 0.0
## Hechizo elegido (índice en `spells`). Solo lo usa el dueño: en red el hechizo viaja en la clave ("spell2").
var spell_index := 0:
	set(value):
		spell_index = value
		spell_changed.emit(spell)
## El hechizo elegido.
var spell: Spell3DData:
	get:
		return spells[spell_index] if spell_index < spells.size() else null
var _dodge_timer := 0.0
var _dodge_cooldown_timer := 0.0
var _dodge_recovery_timer := 0.0
var _dodge_direction := Vector3.ZERO
var _air_time := 0.0
var _land_timer := 0.0
var _jump_windup := 0.0
var _jump_direction := Vector3.ZERO

@onready var avatar_holder: Node3D = $AvatarHolder
@onready var hitbox: Hitbox3D = $AvatarHolder/Hitbox
@onready var hitbox_shape: CollisionShape3D = $AvatarHolder/Hitbox/Shape
@onready var muzzle: Marker3D = $AvatarHolder/Muzzle
@onready var area_hitbox: Hitbox3D = $AreaHitbox
@onready var area_shape: CollisionShape3D = $AreaHitbox/Shape
@onready var hurtbox: Hurtbox3D = $Hurtbox
@onready var charge_particles: CPUParticles3D = $AvatarHolder/ChargeParticles
@onready var dust: CPUParticles3D = $Dust


func is_local() -> bool:
	return is_multiplayer_authority()


func is_attacking() -> bool:
	return _attack != null


func is_charging() -> bool:
	return _charge_key != ""


## En el aire por encima de `dodge_height` o esquivando: los golpes no te tocan.
func is_invulnerable() -> bool:
	return is_dead() or _hurt_timer > 0.0 or _dodge_timer > 0.0 or position.y > dodge_height


func is_dead() -> bool:
	return health <= 0.0


func _ready() -> void:
	for key in [&"max_health", &"max_mana", &"mana_regen", &"health_regen", &"move_speed", &"max_stamina",
			&"stamina_regen"]:
		_base[key] = get(key)
	health = max_health
	mana = max_mana
	stamina = max_stamina
	if is_local():
		_setup_starting_gear()
	_respawn_point = position
	add_to_group(&"players")
	avatar = avatar_scene.instantiate() as Avatar3D
	avatar_holder.add_child(avatar)
	_equip_weapon()
	hitbox.hurtbox_entered.connect(_on_hitbox_hit)
	area_hitbox.hurtbox_entered.connect(_on_hitbox_hit)
	hurtbox.hit_received.connect(_on_hit_received)
	avatar_holder.rotation.y = yaw
	if is_local():
		Events.local_player_ready.emit(self)
	else:
		collision_layer = 0
		collision_mask = 0


# --- Input ----------------------------------------------------------------

func _unhandled_input(event: InputEvent) -> void:
	if not is_local() or is_dead():
		return
	if event.is_action_pressed("attack_primary"):
		primary_down()
	elif event.is_action_released("attack_primary"):
		primary_up()
	elif event.is_action_pressed("attack_secondary"):
		secondary_down()
	elif event.is_action_released("attack_secondary"):
		secondary_up()
	elif event.is_action_pressed("cast_spell"):
		cast_spell()
	elif event.is_action_pressed("jump"):
		jump()
	elif event.is_action_pressed("dash"):
		dodge()
	elif event.is_action_pressed("spell_next"):
		next_spell(1)
	elif event.is_action_pressed("spell_prev"):
		next_spell(-1)


## Clic izquierdo pulsado. Según el arma: combo al momento (o al soltar si se puede cargar).
func primary_down() -> void:
	_primary_down = true
	_primary_time = 0.0
	if current_weapon == null or _dodge_timer > 0.0:
		return
	if not is_on_floor() and current_weapon.air and not is_attacking():
		_start_attack(current_weapon.air, "air")
		return
	if current_weapon.hold_mode == Weapon3DData.HoldMode.CHARGE and current_weapon.heavy:
		_primary_pending = true # decidimos al soltar o al pasar el umbral
	else:
		_light_attack()


func primary_up() -> void:
	_primary_down = false
	if _charge_key == "heavy":
		_release_charge()
	elif _primary_pending:
		_primary_pending = false
		_light_attack()


func secondary_down() -> void:
	_secondary_down = true
	_secondary_time = 0.0
	if current_weapon == null or current_weapon.alt == null or _dodge_timer > 0.0:
		return
	if current_weapon.alt_hold:
		_secondary_pending = true
	else:
		_alt_attack()


func secondary_up() -> void:
	_secondary_down = false
	if _charge_key == "alt_hold":
		_release_charge()
	elif _secondary_pending:
		_secondary_pending = false
		_alt_attack()


## Rueda del ratón: cambia de hechizo.
func next_spell(step: int) -> void:
	if not spells.is_empty():
		spell_index = wrapi(spell_index + step, 0, spells.size())


## Clic de la rueda: lanza el hechizo si hay maná.
func cast_spell() -> void:
	if spell == null or spell.cast == null or _spell_cooldown > 0.0 or _dodge_timer > 0.0:
		return
	var cost := spell_cost(spell)
	if mana < cost:
		return
	_cancel_charge()
	_cancel_attack()
	mana -= cost
	mana_changed.emit(mana, max_mana)
	_spell_cooldown = spell.cooldown
	_start_attack(spell.cast, "spell%d" % spell_index)


# --- Simulación (solo el dueño) -------------------------------------------

func _physics_process(delta: float) -> void:
	if not is_local():
		return
	if is_dead():
		_tick_death(delta)
		return
	_tick_timers(delta)
	_tick_holds(delta)

	var wish := _move_input()
	var flat := Vector3(velocity.x, 0.0, velocity.z)
	var on_floor := is_on_floor()
	if _jump_windup > 0.0:
		_jump_windup -= delta
		flat = flat.move_toward(Vector3.ZERO, friction * delta)
		if _jump_windup <= 0.0:
			_launch_jump()
			flat = Vector3(velocity.x, 0.0, velocity.z)
	elif _dodge_timer > 0.0:
		_dodge_timer -= delta
		flat = _dodge_direction * dodge_speed
		if _dodge_timer <= 0.0:
			_dodge_recovery_timer = dodge_recovery
	elif _leaping:
		pass # el salto de ataque lleva su propia trayectoria
	elif not on_floor:
		flat = flat.move_toward(wish * move_speed, acceleration * air_control * delta)
	else:
		var speed := move_speed
		if is_attacking():
			speed *= _attack.move_multiplier
		elif is_charging():
			speed *= 0.35
		if _land_timer > 0.0 or _dodge_recovery_timer > 0.0:
			speed *= 0.4
		var rate := acceleration if wish != Vector3.ZERO else friction
		flat = flat.move_toward(wish * speed, rate * delta)
	_lunge = _lunge.move_toward(Vector3.ZERO, 60.0 * delta)
	var vertical := velocity.y
	if not on_floor:
		vertical -= gravity * (fall_gravity_multiplier if vertical < 0.0 and not _leaping else 1.0) * delta
	else:
		vertical = maxf(vertical, -1.0)
	velocity = Vector3(flat.x + _lunge.x, vertical, flat.z + _lunge.z)
	move_and_slide()
	_check_landing(on_floor, delta)

	# Giro: hacia donde corre (atacando o cargando, hacia el ratón).
	if is_charging():
		_face(get_aim_target(), delta)
	elif not is_attacking() and _dodge_timer <= 0.0 and flat.length() > 0.5:
		yaw = lerp_angle(yaw, atan2(flat.x, flat.z), minf(1.0, turn_speed * delta))
	avatar_holder.rotation.y = yaw
	_update_animation(flat, delta)


## Tumbado: cae al suelo y reaparece en su punto de salida con la vida llena.
func _tick_death(delta: float) -> void:
	_dead_timer += delta
	velocity = Vector3(0, velocity.y - gravity * delta if not is_on_floor() else 0.0, 0)
	move_and_slide()
	if _dead_timer >= respawn_time:
		_dead_timer = 0.0
		health = max_health
		mana = max_mana
		stamina = max_stamina
		streak_hits = 0
		health_changed.emit(health, max_health)
		mana_changed.emit(mana, max_mana)
		stamina_changed.emit(stamina, max_stamina)
		global_position = _respawn_point
		velocity = Vector3.ZERO
		reset_physics_interpolation()
		_hurt_timer = 1.0
		_play("Idle", 1.0, true)


func _tick_timers(delta: float) -> void:
	_hurt_timer = maxf(0.0, _hurt_timer - delta)
	_dodge_cooldown_timer = maxf(0.0, _dodge_cooldown_timer - delta)
	_alt_cooldown = maxf(0.0, _alt_cooldown - delta)
	_spell_cooldown = maxf(0.0, _spell_cooldown - delta)
	_land_timer = maxf(0.0, _land_timer - delta)
	_dodge_recovery_timer = maxf(0.0, _dodge_recovery_timer - delta)
	if mana < max_mana:
		mana = minf(max_mana, mana + mana_regen * delta)
		mana_changed.emit(mana, max_mana)
	if health_regen > 0.0 and health < max_health:
		health = minf(max_health, health + health_regen * delta)
		health_changed.emit(health, max_health)
	_stamina_delay = maxf(0.0, _stamina_delay - delta)
	if _stamina_delay <= 0.0 and stamina < max_stamina:
		stamina = minf(max_stamina, stamina + stamina_regen * delta)
		stamina_changed.emit(stamina, max_stamina)
	if streak_hits > 0:
		_streak_timer -= delta
		if _streak_timer <= 0.0:
			streak_hits = 0
		streak_changed.emit(streak_hits, clampf(_streak_timer / streak_timeout, 0.0, 1.0))
	if not is_attacking() and _combo_timer > 0.0:
		_combo_timer -= delta
		if _combo_timer <= 0.0:
			_combo_step = 0


## Mantener clic: pasado el umbral empieza la carga (o la ráfaga).
func _tick_holds(delta: float) -> void:
	if current_weapon == null:
		return
	if _primary_down:
		_primary_time += delta
		if _primary_pending and _primary_time >= current_weapon.hold_threshold and not is_attacking():
			_primary_pending = false
			_start_charge("heavy", current_weapon.heavy)
		elif current_weapon.hold_mode == Weapon3DData.HoldMode.REPEAT and not is_attacking() \
				and _primary_time >= current_weapon.hold_threshold and _dodge_timer <= 0.0:
			_light_attack(current_weapon.repeat_speed_scale)
	if _secondary_down:
		_secondary_time += delta
		if _secondary_pending and _secondary_time >= current_weapon.hold_threshold and not is_attacking() \
				and _alt_cooldown <= 0.0:
			_secondary_pending = false
			_start_charge("alt_hold", current_weapon.alt_hold)
	if is_charging():
		_charge_time += delta
		if not _charge_full and _charge_time >= current_weapon.max_charge_time:
			_charge_full = true
			Events.camera_shake_requested.emit(0.12, 0.1)


func _move_input() -> Vector3:
	var input: Vector2 = move_input_override if move_input_override != null \
			else Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var dir := Vector3(input.x, 0.0, input.y)
	var cam := get_viewport().get_camera_3d()
	if cam:
		dir = dir.rotated(Vector3.UP, cam.global_rotation.y) # arriba en pantalla = arriba
	return dir.limit_length(1.0)


# --- Salto, esquiva y aterrizaje ------------------------------------------

## Salto estilo Conquer: se agacha un instante y sale disparado hacia donde corres.
func jump() -> void:
	if not is_on_floor() or is_attacking() or _jump_windup > 0.0 or _dodge_timer > 0.0:
		return
	if not spend_stamina(jump_stamina_cost):
		return
	_cancel_charge()
	_jump_direction = _move_input().normalized()
	_jump_windup = 0.06
	_play("Jump_Start", 2.2, true)


func _launch_jump() -> void:
	velocity.y = jump_velocity
	var forward := _jump_direction * jump_forward_speed
	velocity.x = forward.x if _jump_direction != Vector3.ZERO else velocity.x
	velocity.z = forward.z if _jump_direction != Vector3.ZERO else velocity.z
	if _jump_direction != Vector3.ZERO:
		yaw = atan2(_jump_direction.x, _jump_direction.z)


func dodge() -> void:
	if _dodge_cooldown_timer > 0.0 or not is_on_floor() or _leaping:
		return
	if not spend_stamina(dodge_stamina_cost * maxf(0.0, 1.0 + stat(&"dodge_cost_pct"))):
		return
	var dir := _move_input().normalized()
	if dir == Vector3.ZERO:
		dir = Vector3(sin(yaw), 0, cos(yaw))
	_cancel_charge()
	_cancel_attack()
	yaw = atan2(dir.x, dir.z)
	_dodge_direction = dir
	_dodge_timer = dodge_time
	_dodge_cooldown_timer = dodge_cooldown
	# la voltereta entera cabe en la esquiva + lo que tarda en levantarse (si no, se corta a medias)
	if dash_fx:
		_spawn_dash_fx.rpc()
	_play("Dodge_Forward", snappedf(avatar.clip_length("Dodge_Forward") / (dodge_time + dodge_recovery), 0.1), true)


func _check_landing(was_on_floor: bool, delta: float) -> void:
	if not is_on_floor():
		_air_time += delta
		return
	if was_on_floor:
		_air_time = 0.0
		return
	# Acaba de aterrizar.
	var heavy_landing := _air_time > 0.35
	_air_time = 0.0
	if _leaping or _plunging:
		_leaping = false
		_plunging = false
		velocity.x = 0.0
		velocity.z = 0.0
		var land := _attack.land_attack if _attack else null
		if land:
			_start_attack(land, _attack_key + "/land")
		return
	if is_attacking():
		return
	_land_timer = land_recovery if heavy_landing else 0.0
	_play("Jump_Land", 2.0 if heavy_landing else 2.8, true)
	if heavy_landing:
		Events.camera_shake_requested.emit(0.08, 0.08)


# --- Ataques --------------------------------------------------------------

func _light_attack(speed_scale: float = 1.0) -> void:
	if current_weapon == null or current_weapon.combo.is_empty():
		return
	if is_attacking():
		_queued = true
		return
	var step := _combo_step % current_weapon.combo.size()
	_combo_step = (_combo_step + 1) % current_weapon.combo.size()
	_combo_timer = current_weapon.combo_window
	_start_attack(current_weapon.combo[step], "combo%d" % step, 1.0, speed_scale)


func _alt_attack() -> void:
	if is_attacking() or _alt_cooldown > 0.0 or current_weapon.alt == null:
		return
	_alt_cooldown = current_weapon.alt_cooldown
	_start_attack(current_weapon.alt, "alt")


## Empieza a cargar: la animación del ataque va a cámara muy lenta (preparando el golpe).
func _start_charge(key: String, attack: Attack3D) -> void:
	if attack == null:
		return
	_charge_key = key
	_charge_time = 0.0
	_charge_full = false
	charging = true
	_play(attack.clip, 0.12, true)


func _release_charge() -> void:
	var key := _charge_key
	var ratio := clampf(_charge_time / maxf(current_weapon.max_charge_time, 0.01), 0.0, 1.0)
	_cancel_charge()
	var attack := current_weapon.heavy if key == "heavy" else current_weapon.alt_hold
	if key == "alt_hold":
		_alt_cooldown = current_weapon.alt_cooldown
	_start_attack(attack, key, lerpf(1.0, current_weapon.max_charge_multiplier, ratio), 1.0, false)


func _cancel_charge() -> void:
	_charge_key = ""
	_primary_pending = false
	_secondary_pending = false
	charging = false


## Lanza un ataque: gira al ratón, pone la animación, empuja hacia delante o salta.
func _start_attack(attack: Attack3D, key: String, bonus: float = 1.0, speed_scale: float = 1.0, restart: bool = true) -> void:
	if attack == null:
		return
	_attack = attack
	_attack_key = key
	_attack_bonus = bonus
	_attack_time = 0.0
	_attack_fired = false
	_queued = false
	hitbox.active = false
	area_hitbox.active = false
	if not key.ends_with("/land"):
		_face(get_aim_target())
	var forward := Vector3(sin(yaw), 0, cos(yaw))
	var speed := attack.speed * speed_scale
	if not key.begins_with("spell"):
		speed *= 1.0 + stat(&"attack_speed_pct")
	if attack.leap != Attack3D.Leap.NONE:
		_start_leap(attack)
		if attack.clip != "" and attack.land_attack:
			# que el golpe de la animación coincida con el aterrizaje
			speed = avatar.clip_length(attack.clip) * maxf(attack.hit_time, 0.1) / attack.leap_time
	if attack.plunge and not is_on_floor():
		_plunging = true
		velocity.y = -plunge_speed
	_attack_speed = speed
	if attack.clip != "":
		_attack_length = avatar.clip_length(attack.clip) / maxf(speed, 0.01)
		_play(attack.clip, speed, restart)
	else:
		_attack_length = 0.3
	if attack.lunge > 0.0 and is_on_floor():
		_lunge = forward * attack.lunge
	if attack.area:
		(area_shape.shape as SphereShape3D).radius = attack.area_radius
	if attack.fx_scene and not attack.fx_on_hit:
		_spawn_fx.rpc(key)


func _start_leap(attack: Attack3D) -> void:
	var aim := get_aim_target() - global_position
	aim.y = 0.0
	var offset: Vector3
	if attack.leap == Attack3D.Leap.TO_TARGET:
		offset = aim.limit_length(attack.leap_distance)
	else:
		offset = -aim.normalized() * attack.leap_distance
	var t := maxf(attack.leap_time, 0.1)
	velocity = Vector3(offset.x / t, 0.5 * gravity * t, offset.z / t)
	_leaping = true


func _update_attack(delta: float) -> void:
	_attack_time += delta
	var t := _attack_time / maxf(_attack_length, 0.01)
	var a := _attack
	var in_window := t >= a.hit_time and t <= a.hit_time + a.hit_window
	var airborne := _leaping or _plunging
	if a.projectiles > 0:
		if t >= a.hit_time and not _attack_fired:
			_attack_fired = true
			var target := get_aim_target()
			_fire.rpc(_attack_key, muzzle.global_position, yaw, _attack_bonus, target)
	elif not airborne:
		(area_hitbox if a.area else hitbox).active = in_window
	if t >= a.hit_time and not _attack_fired and a.projectiles == 0 and not airborne:
		_attack_fired = true
		if a.shake > 0.0:
			Events.camera_shake_requested.emit(a.shake, 0.15)
		if a.fx_scene and a.fx_on_hit:
			_spawn_fx.rpc(_attack_key)
	if airborne:
		return # el ataque sigue hasta aterrizar
	# Cancelar: pasado el golpe, moverse, encadenar o mantener corta la animación.
	var after_hit := t > a.hit_time + a.hit_window
	var moving := _move_input() != Vector3.ZERO
	if t >= 1.0 or (_queued and t >= 0.55) or (after_hit and moving and t >= 0.6):
		var queued := _queued
		var recovery := a.recovery_clip if not queued and not moving else ""
		_cancel_attack()
		if queued:
			_light_attack()
		elif recovery != "":
			_recovering_clip = recovery
			_play(recovery, _attack_speed, true)


func _cancel_attack() -> void:
	_attack = null
	_queued = false
	_leaping = false
	_plunging = false
	hitbox.active = false
	area_hitbox.active = false


## Busca el ataque por su clave ("combo0", "heavy", "alt", "alt_hold", "air", "spell0" (hechizo 0), ".../land").
func attack_by_key(key: String) -> Attack3D:
	var parts := key.split("/")
	var attack: Attack3D = null
	var w := current_weapon
	match parts[0]:
		"heavy": attack = w.heavy
		"alt": attack = w.alt
		"alt_hold": attack = w.alt_hold
		"air": attack = w.air
		_ when parts[0].begins_with("spell"):
			var s := _spell_by_key(parts[0])
			attack = s.cast if s else null
		_:
			if parts[0].begins_with("combo") and w:
				var i := parts[0].trim_prefix("combo").to_int()
				attack = w.combo[i] if i < w.combo.size() else null
	for i in range(1, parts.size()):
		attack = attack.land_attack if attack else null
	return attack


func _spell_by_key(key: String) -> Spell3DData:
	var i := key.trim_prefix("spell").to_int()
	return spells[i] if i >= 0 and i < spells.size() else null


## Crea los proyectiles en todos los peers; solo la copia del dueño hace daño.
@rpc("authority", "call_local", "reliable")
func _fire(key: String, origin: Vector3, fire_yaw: float, bonus: float, target: Vector3) -> void:
	var attack := attack_by_key(key)
	if attack == null:
		return
	var is_spell := key.begins_with("spell")
	var spell_data := _spell_by_key(key) if is_spell else null
	var scene := attack.projectile_scene if attack.projectile_scene else current_weapon.projectile_scene
	if scene == null:
		return
	var base := spell_data.base_damage if is_spell else current_weapon.base_damage
	base *= 1.0 + stat(&"spell_damage_pct" if is_spell else &"damage_pct")
	var count := attack.projectiles
	# Disparando desde el aire, los proyectiles bajan hacia el objetivo (a la altura del pecho).
	var flat_distance := Vector2(target.x - origin.x, target.z - origin.z).length()
	var drop := origin.y - (target.y + 1.0)
	var pitch := atan2(drop, maxf(flat_distance, 2.0)) if drop > 0.8 else 0.0
	for i in count:
		var spread := 0.0 if count == 1 else deg_to_rad(lerpf(-0.5, 0.5, float(i) / float(count - 1)) * attack.spread_degrees)
		var projectile := scene.instantiate() as Projectile3D
		var a := fire_yaw + spread
		projectile.direction = Vector3(sin(a) * cos(pitch), -sin(pitch), cos(a) * cos(pitch))
		projectile.speed = spell_data.projectile_speed if is_spell else current_weapon.projectile_speed
		projectile.damage = base * attack.damage_multiplier * bonus
		projectile.crit_chance = (spell_data.crit_chance if is_spell else current_weapon.crit_chance) + stat(&"crit_chance")
		projectile.crit_multiplier = spell_data.crit_multiplier if is_spell else current_weapon.crit_multiplier
		projectile.shooter = self
		projectile.visual_only = not is_local()
		if is_spell:
			var flat := Vector2(target.x - origin.x, target.z - origin.z).length()
			projectile.max_distance = clampf(flat, 1.5, spell_data.max_range)
		projectile.scale = Vector3.ONE * attack.projectile_scale
		get_parent().add_child(projectile)
		projectile.global_position = origin


## Aura de la esquiva en todos los peers (solo visual). Si ya había una, se cambia por la nueva.
@rpc("authority", "call_local", "reliable")
func _spawn_dash_fx() -> void:
	var old := get_node_or_null(^"DashFX")
	if old:
		old.name = &"DashFXOld"
		old.queue_free()
	var fx := dash_fx.instantiate()
	fx.name = &"DashFX"
	add_child(fx)


## Efecto del ataque en todos los peers (solo visual).
@rpc("authority", "call_local", "reliable")
func _spawn_fx(key: String) -> void:
	var attack := attack_by_key(key)
	if attack == null or attack.fx_scene == null:
		return
	var fx := attack.fx_scene.instantiate() as Node3D
	if attack.fx_attached:
		add_child(fx)
	else:
		get_parent().add_child(fx)
		fx.global_position = global_position


func _on_hitbox_hit(target: Hurtbox3D, source: Hitbox3D) -> void:
	if not is_local() or current_weapon == null or _attack == null:
		return
	var w := current_weapon
	var hit := HitData.roll(w.base_damage * (1.0 + stat(&"damage_pct")), _attack.damage_multiplier * _attack_bonus,
		w.crit_chance + stat(&"crit_chance"), w.crit_multiplier)
	var push := target.global_position - global_position
	hit.knockback = Vector2(push.x, push.z).normalized() * w.knockback * _attack.knockback_multiplier \
		* (1.0 + stat(&"knockback_pct"))
	hit.source = self
	hit.attack_name = StringName(_attack_key)
	target.receive_hit(hit)
	register_hit()
	var strong := hit.is_crit or _attack_bonus > 1.3 or _attack.area
	Events.hitstop_requested.emit(0.06 if strong else 0.035)
	Events.camera_shake_requested.emit(0.25 if strong else 0.12, 0.12)


## Gira hacia un punto (de golpe, o suave si se pasa `delta`).
func _face(point: Vector3, delta: float = -1.0) -> void:
	var to := point - global_position
	if Vector2(to.x, to.z).length() > 0.05:
		var target_yaw := atan2(to.x, to.z)
		yaw = target_yaw if delta < 0.0 else lerp_angle(yaw, target_yaw, minf(1.0, 20.0 * delta))
		avatar_holder.rotation.y = yaw


## Punto del suelo bajo el ratón (o `aim_target_override`).
func get_aim_target() -> Vector3:
	if aim_target_override != null:
		return aim_target_override
	var cam := get_viewport().get_camera_3d()
	if cam == null:
		return global_position + Vector3(sin(yaw), 0, cos(yaw))
	var mouse := get_viewport().get_mouse_position()
	var origin := cam.project_ray_origin(mouse)
	var normal := cam.project_ray_normal(mouse)
	if absf(normal.y) < 0.0001:
		return global_position
	return origin + normal * ((0.0 - origin.y) / normal.y)


# --- Daño recibido --------------------------------------------------------

func _on_hit_received(hit: HitData) -> void:
	if is_invulnerable():
		return
	health = maxf(0.0, health - hit.amount)
	velocity += Vector3(hit.knockback.x, 0, hit.knockback.y)
	health_changed.emit(health, max_health)
	_hurt_timer = hurt_invulnerability
	Events.camera_shake_requested.emit(0.3, 0.15)
	if is_dead():
		_cancel_charge()
		_cancel_attack()
		_dodge_timer = 0.0
		_dead_timer = 0.0
		_play("Death01", 1.0, true)
	elif not is_attacking():
		_play("Hit_A", 1.5, true)


# --- Animación ------------------------------------------------------------

func _update_animation(flat: Vector3, _delta: float) -> void:
	if is_attacking():
		_update_attack(get_physics_process_delta_time())
		return
	if is_charging() or _dodge_timer > 0.0 or _dodge_recovery_timer > 0.0 or _jump_windup > 0.0:
		return
	var current := net_anim.get_slice("#", 0)
	if not is_on_floor():
		if current != "Jump_Start" or velocity.y < 2.0:
			_play("Jump_Idle")
		return
	if current == "Jump_Land" and avatar.is_playing("Jump_Land") and flat.length() < 1.0:
		return
	if current == "Hit_A" and avatar.is_playing("Hit_A"):
		return
	if current == _recovering_clip and avatar.is_playing(current) and flat.length() < 0.6:
		return
	if flat.length() > 0.6:
		# la zancada va a la velocidad real (en pasos de 0.1 para no saturar la red)
		_play("Running_A", snappedf(clampf(flat.length() / move_speed, 0.5, 1.3) * 1.2, 0.1))
	else:
		_play(current_weapon.idle_clip if current_weapon else "Idle")


func _play(clip: String, speed: float = 1.0, restart: bool = false) -> void:
	var parts := net_anim.split("#")
	if parts[0] == clip and not restart:
		if parts.size() > 2 and is_equal_approx(float(parts[2]), speed):
			return
		net_anim = "%s#%s#%.2f" % [clip, parts[1], speed] # misma animación, otra velocidad
		avatar.set_speed(clip, speed)
		return
	_anim_counter += 1
	net_anim = "%s#%d#%.2f" % [clip, _anim_counter, speed]
	avatar.play(clip, speed, restart)
	_on_clip_started(clip)


func _apply_net_anim(old: String, value: String) -> void:
	var parts := value.split("#")
	var old_parts := old.split("#")
	var speed := float(parts[2]) if parts.size() > 2 else 1.0
	if old_parts.size() > 1 and parts.size() > 1 and old_parts[0] == parts[0] and old_parts[1] == parts[1]:
		avatar.set_speed(parts[0], speed)
	else:
		avatar.play(parts[0], speed, true)
		_on_clip_started(parts[0])


## Efectos ligados a una animación (en todos los peers).
func _on_clip_started(clip: String) -> void:
	if clip in ["Jump_Land", "Dodge_Forward", "Jump_Start"]:
		dust.restart()


# --- Equipo ---------------------------------------------------------------

func _equip_weapon() -> void:
	if avatar == null:
		return
	_cancel_charge()
	_cancel_attack()
	var item := _load_item(main_hand_path) as Weapon3DData
	current_weapon = item if item else unarmed
	avatar.equip(current_weapon)
	avatar.unequip(EquipmentData.Slot.OFF_HAND)
	var off_hand := _load_item(off_hand_path) as EquipmentData
	if current_weapon.offhand_scene:
		var offhand := EquipmentData.new()
		offhand.slot = EquipmentData.Slot.OFF_HAND
		offhand.scene = current_weapon.offhand_scene
		avatar.equip(offhand)
	elif off_hand and current_weapon.allows_shield:
		avatar.equip(off_hand)
	var box := hitbox_shape.shape as BoxShape3D
	box.size = Vector3(current_weapon.width, 2.0, current_weapon.reach)
	hitbox_shape.position = Vector3(0, 1.0, current_weapon.reach * 0.5 + 0.3)
	_combo_step = 0
	weapon_changed.emit(current_weapon)


# --- Bolsa y equipo (solo en el ordenador del dueño; lo que se ve viaja por Sync) -----------------------

func _setup_starting_gear() -> void:
	if starting_main_hand:
		equipment[&"main_hand"] = {"item": starting_main_hand, "rarity": null}
	if starting_off_hand:
		equipment[&"off_hand"] = {"item": starting_off_hand, "rarity": null}
	for item in starting_bag:
		if item:
			inventory.append({"item": item, "rarity": null})
	_sync_hands()


func _load_item(path: String) -> Resource:
	if path.begins_with("res://") and ResourceLoader.exists(path):
		return load(path)
	return null


## Pasa lo equipado en las manos a las variables que viajan por red (y cambia el arma).
func _sync_hands() -> void:
	var main: Dictionary = equipment.get(&"main_hand", {})
	var off: Dictionary = equipment.get(&"off_hand", {})
	main_hand_path = main.item.resource_path if main else ""
	off_hand_path = off.item.resource_path if off else ""
	inventory_changed.emit()


## Ranura donde va un objeto (o &"" si no se puede equipar).
static func slot_for(item: ItemData) -> StringName:
	if item is Weapon3DData:
		return &"main_hand"
	if item is EquipmentData:
		match (item as EquipmentData).slot:
			EquipmentData.Slot.MAIN_HAND:
				return &"main_hand"
			EquipmentData.Slot.OFF_HAND:
				return &"off_hand"
			EquipmentData.Slot.HEAD:
				return &"head"
			EquipmentData.Slot.BACK:
				return &"back"
			EquipmentData.Slot.CHEST:
				return &"chest"
	return &""


func can_equip(item: ItemData, slot: StringName) -> bool:
	return item != null and slot != &"" and slot_for(item) == slot


## Equipa el objeto `index` de la bolsa; lo que hubiera puesto vuelve a la bolsa en su sitio.
func equip_from_bag(index: int) -> bool:
	if index < 0 or index >= inventory.size():
		return false
	var entry: Dictionary = inventory[index]
	var slot := slot_for(entry.item)
	if slot == &"":
		return false
	var old: Dictionary = equipment.get(slot, {})
	equipment[slot] = entry
	if old:
		inventory[index] = old
	else:
		inventory.remove_at(index)
	_sync_hands()
	return true


## Quita lo de una ranura y lo mete en la bolsa (en `to_index` si se da).
func unequip(slot: StringName, to_index: int = -1) -> bool:
	if not equipment.has(slot) or inventory.size() >= bag_size:
		return false
	var entry: Dictionary = equipment[slot]
	equipment.erase(slot)
	if to_index >= 0 and to_index <= inventory.size():
		inventory.insert(to_index, entry)
	else:
		inventory.append(entry)
	_sync_hands()
	return true


## Mueve un objeto dentro de la bolsa (para ordenarla arrastrando).
func move_in_bag(from: int, to: int) -> void:
	if from < 0 or from >= inventory.size() or from == to:
		return
	var entry: Dictionary = inventory[from]
	inventory.remove_at(from)
	inventory.insert(clampi(to, 0, inventory.size()), entry)
	inventory_changed.emit()


## Equipa un arma directamente (pruebas y atajos). Si estaba en la bolsa la saca de ahí.
func equip_weapon_item(item: Weapon3DData) -> void:
	for i in inventory.size():
		if inventory[i].item == item:
			equip_from_bag(i)
			return
	if item == null:
		unequip(&"main_hand")
		return
	var old: Dictionary = equipment.get(&"main_hand", {})
	if old:
		inventory.append(old)
	equipment[&"main_hand"] = {"item": item, "rarity": null}
	_sync_hands()


# --- Estamina y racha de golpes (solo el dueño) ---------------------------------------------------------

## Gasta estamina; si no hay bastante avisa al HUD y devuelve false.
func spend_stamina(amount: float) -> bool:
	if amount <= 0.0:
		return true
	if stamina < amount:
		stamina_denied.emit()
		return false
	stamina -= amount
	_stamina_delay = stamina_regen_delay
	stamina_changed.emit(stamina, max_stamina)
	return true


## Un golpe nuestro ha dado: suma a la racha (barra de combo).
func register_hit() -> void:
	if not is_local():
		return
	streak_hits += 1
	_streak_timer = streak_timeout
	streak_changed.emit(streak_hits, 1.0)


# --- Legado: talentos y estadísticas (solo el dueño) ----------------------------------------------------

## Suma de una estadística de todos los talentos (ver `TalentData.STATS`).
func stat(key: StringName) -> float:
	var total := 0.0
	for talent in talent_ranks:
		total += float(talent.get(key)) * talent_ranks[talent]
	return total


func spell_cost(s: Spell3DData) -> float:
	return s.mana_cost * maxf(0.0, 1.0 + stat(&"spell_cost_pct"))


func talent_rank(talent: TalentData) -> int:
	return talent_ranks.get(talent, 0)


func tree_of(talent: TalentData) -> TalentTree:
	for tree in legacy_trees:
		if talent in tree.talents:
			return tree
	return null


func tree_points(tree: TalentTree) -> int:
	var total := 0
	for talent in tree.talents:
		total += talent_rank(talent)
	return total


func _tree_points_by_id(id: StringName) -> int:
	for tree in legacy_trees:
		if tree.id == id:
			return tree_points(tree)
	return 0


## ¿Se cumplen los requisitos del talento (sin mirar si te quedan puntos)?
func talent_unlocked(talent: TalentData) -> bool:
	var tree := tree_of(talent)
	if tree == null:
		return false
	# los puntos de esta rama que cuentan para abrir la fila no incluyen los del propio talento
	if tree_points(tree) - talent_rank(talent) < talent.row * tree.points_per_row:
		return false
	for parent in talent.requires:
		if talent_rank(parent) < parent.max_rank:
			return false
	for id in talent.other_tree_points:
		if _tree_points_by_id(id) < talent.other_tree_points[id]:
			return false
	return true


func can_learn(talent: TalentData) -> bool:
	return legacy_points > 0 and talent_rank(talent) < talent.max_rank and talent_unlocked(talent)


func learn_talent(talent: TalentData) -> bool:
	if not can_learn(talent):
		return false
	talent_ranks[talent] = talent_rank(talent) + 1
	legacy_points -= 1
	_recalc_stats()
	return true


## Quita un punto (de momento gratis, para probar) si ningún otro talento depende de él.
func unlearn_talent(talent: TalentData) -> bool:
	var rank := talent_rank(talent)
	if rank <= 0:
		return false
	talent_ranks[talent] = rank - 1
	for other in talent_ranks:
		if talent_ranks[other] > 0 and not talent_unlocked(other):
			talent_ranks[talent] = rank
			return false
	if talent_ranks[talent] == 0:
		talent_ranks.erase(talent)
	legacy_points += 1
	_recalc_stats()
	return true


## Vuelve a calcular vida, maná, estamina y velocidad con los talentos.
func _recalc_stats() -> void:
	var health_frac := health / maxf(max_health, 1.0)
	var mana_frac := mana / maxf(max_mana, 1.0)
	max_health = _base.max_health + stat(&"max_health")
	max_mana = _base.max_mana + stat(&"max_mana")
	mana_regen = _base.mana_regen + stat(&"mana_regen")
	health_regen = _base.health_regen + stat(&"health_regen")
	max_stamina = _base.max_stamina + stat(&"max_stamina")
	stamina_regen = _base.stamina_regen * (1.0 + stat(&"stamina_regen_pct"))
	move_speed = _base.move_speed * (1.0 + stat(&"move_speed_pct"))
	health = max_health * health_frac
	mana = max_mana * mana_frac
	stamina = minf(stamina, max_stamina)
	health_changed.emit(health, max_health)
	mana_changed.emit(mana, max_mana)
	stamina_changed.emit(stamina, max_stamina)
	stats_changed.emit()


# --- Experiencia y botín (los manda el host) ----------------------------------

## Experiencia que pide el nivel actual para subir.
func xp_to_next() -> int:
	return roundi(xp_base * pow(xp_growth, level - 1))


## El host reparte experiencia al morir un bicho; se suma en el ordenador del dueño.
@rpc("any_peer", "call_local", "reliable")
func gain_xp(amount: int) -> void:
	if not is_local() or multiplayer.get_remote_sender_id() != 1 or level >= max_level:
		return
	xp += amount
	var levels := 0
	while level < max_level and xp >= xp_to_next():
		xp -= xp_to_next()
		level += 1
		legacy_points += 1
		levels += 1
	if level >= max_level:
		xp = 0
	if levels > 0:
		_level_up_fx.rpc()
		stats_changed.emit()
	xp_changed.emit(level, xp, xp_to_next())


## El host nos da un objeto que hemos recogido del suelo.
@rpc("any_peer", "call_local", "reliable")
func receive_item(item_path: String, rarity_path: String) -> void:
	if not is_local() or multiplayer.get_remote_sender_id() != 1:
		return
	if not item_path.begins_with("res://") or not rarity_path.begins_with("res://"):
		return
	var item := load(item_path) as ItemData
	var rarity := load(rarity_path) as RarityData
	if item == null:
		return
	inventory.append({"item": item, "rarity": rarity})
	item_received.emit(item, rarity)
	inventory_changed.emit()


@rpc("authority", "call_local", "reliable")
func _level_up_fx() -> void:
	if level_up_fx:
		add_child(level_up_fx.instantiate())

