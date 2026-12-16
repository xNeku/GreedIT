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
## Se ha encendido, apagado o alargado el bufo (Q) o el arma imbuida (E).
signal effects_changed
## Experiencia o nivel cambiados (solo en el ordenador de este jugador).
signal xp_changed(level: int, xp: int, needed: int)
## Ha recogido un objeto del suelo (solo en el ordenador de este jugador).
signal item_received(item: ItemData, rarity: RarityData)
## Cambió la bolsa o lo equipado (solo en el ordenador de este jugador).
signal inventory_changed
## Se ha intentado recoger algo sin sitio en la bolsa.
signal bag_full
signal kills_changed(kills: int)
## Baja contada por el host (`mob_id` = el MobData del bicho, por su ruta o nombre).
signal kill_credited(mob_id: StringName)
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
## Lo que llevas en la bolsa al empezar.
@export var starting_bag: Array[ItemData] = []
## Armas de prueba: la tecla F7 (`debug_test_bag`) las mete en la bolsa.
@export var test_bag: Array[ItemData] = []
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
## Bufo (tecla Q) e imbuir el arma (tecla E): hechizos con `duration` (Lord y Queen of Thunder).
@export var buff_spell: Spell3DData
@export var imbue_spell: Spell3DData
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
			for node in charge_glow.get_children():
				(node as CPUParticles3D).emitting = value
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
## Postura del arma (teclas 1, 2, 3).
var stance_index := 0:
	set(value):
		stance_index = value
		if is_node_ready() and not is_local():
			combat.apply_remote_stance(value)
## "clave#contador#velocidad" del ataque en curso: las copias remotas reproducen sus giros y volteretas.
var net_move := "":
	set(value):
		if value == net_move:
			return
		net_move = value
		if is_node_ready() and not is_local():
			combat.on_net_move(value)
var health := 100.0
## Bufos encendidos ("buff", "imbue", separados por comas): sus auras se ven en todos los peers.
var auras := "":
	set(value):
		if value == auras:
			return
		auras = value
		if is_node_ready():
			_update_auras()
## Nivel del personaje (sincronizado para que los demás lo vean).
var level := 1

# --- Estado local (solo en el ordenador de este jugador) ---
var xp := 0
## Puntos para el árbol de Legado (1 por nivel).
var legacy_points := 0
## Bolsa: {"item": ItemData, "rarity": RarityData} en orden (el panel del personaje la enseña).
var inventory: Array[Dictionary] = []
## Bichos matados (el último golpe fue nuestro). Lo usan el taller (100) y el altar (166).
var kills := 0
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
## Animación de recuperación en curso (Attack3D.recovery_clip): no se corta por el reposo, solo al moverse.
var _recovering_clip := ""
var _spell_cooldown := 0.0
## Segundos que le quedan al bufo y al imbuido ("buff", "imbue") y a su enfriamiento. Solo en el dueño.
var _effects: Dictionary[StringName, float] = {}
var _effect_cooldowns: Dictionary[StringName, float] = {}
## Auras puestas (en todos los peers).
var _aura_nodes: Dictionary[StringName, MagicAura3D] = {}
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
## Maestría por familia de armas y casillas de combo (solo cuenta en el dueño).
@onready var mastery: WeaponMastery = $Mastery
@onready var charge_glow: Node3D = $AvatarHolder/ChargeGlow
@onready var trail_main: WeaponTrail3D = $TrailMain
@onready var trail_off: WeaponTrail3D = $TrailOff
@onready var ghosts: GhostTrail3D = $Ghosts
@onready var dust: CPUParticles3D = $Dust
@onready var combat: PlayerCombat3D = $Combat


func is_local() -> bool:
	return is_multiplayer_authority()


func is_attacking() -> bool:
	return combat.is_attacking()


func is_charging() -> bool:
	return combat.is_charging()


## En el aire por encima de `dodge_height` o esquivando: los golpes no te tocan.
func is_invulnerable() -> bool:
	return is_dead() or _hurt_timer > 0.0 or _dodge_timer > 0.0 or position.y > dodge_height \
		or combat.is_invulnerable()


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
	ghosts.source = avatar
	trail_main.anchor = self
	trail_off.anchor = self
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
	elif event.is_action_pressed("buff"):
		cast_effect(&"buff")
	elif event.is_action_pressed("imbue"):
		cast_effect(&"imbue")
	elif event.is_action_pressed("debug_test_bag"):
		give_test_bag()
	elif event.is_action_pressed("spell_next"):
		next_spell(1)
	elif event.is_action_pressed("spell_prev"):
		next_spell(-1)
	else:
		for i in 3:
			if event.is_action_pressed("stance_%d" % (i + 1)):
				combat.set_stance(i)


## Clic izquierdo y derecho: los lleva el nodo Combat (según el arma).
func primary_down() -> void:
	combat.primary_down()


func primary_up() -> void:
	combat.primary_up()


func secondary_down() -> void:
	combat.secondary_down()


func secondary_up() -> void:
	combat.secondary_up()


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
	combat.start(spell.cast, "spell%d" % spell_index)


# --- Bufo (Q) e imbuir (E) -------------------------------------------------

func effect_spell(slot: StringName) -> Spell3DData:
	match slot:
		&"buff":
			return buff_spell
		&"imbue":
			return imbue_spell
	return null


func effect_active(slot: StringName) -> bool:
	return _effects.get(slot, 0.0) > 0.0


## Segundos que le quedan (0 = apagado).
func effect_time(slot: StringName) -> float:
	return _effects.get(slot, 0.0)


func effect_cooldown(slot: StringName) -> float:
	return _effect_cooldowns.get(slot, 0.0)


## Q / E: enciende el bufo o imbuye el arma (gasta maná; si ya estaba, lo renueva).
func cast_effect(slot: StringName) -> bool:
	var s := effect_spell(slot)
	if s == null or s.duration <= 0.0 or effect_cooldown(slot) > 0.0 or is_dead() or _dodge_timer > 0.0:
		return false
	var cost := spell_cost(s)
	if mana < cost:
		return false
	mana -= cost
	mana_changed.emit(mana, max_mana)
	_effect_cooldowns[slot] = s.cooldown
	_effects[slot] = s.duration
	if s.cast and not is_attacking():
		_cancel_charge()
		combat.start(s.cast, String(slot))
	_effects_updated()
	return true


func _tick_effects(delta: float) -> void:
	for slot in _effect_cooldowns.keys():
		_effect_cooldowns[slot] = maxf(0.0, _effect_cooldowns[slot] - delta)
	if _effects.is_empty():
		return
	var ended := false
	for slot in _effects.keys():
		_effects[slot] -= delta
		if _effects[slot] <= 0.0:
			_effects.erase(slot)
			ended = true
	if ended:
		_effects_updated()


func _effects_updated() -> void:
	var names := PackedStringArray()
	for slot in _effects:
		names.append(String(slot))
	auras = ",".join(names)
	_recalc_stats()
	effects_changed.emit()


## Un golpe nuestro ha sido crítico: Lord of Thunder se alarga (`crit_extends`).
func _on_crit() -> void:
	var s := buff_spell
	if s and effect_active(&"buff") and s.crit_extends > 0.0:
		_effects[&"buff"] = minf(_effects[&"buff"] + s.crit_extends, s.max_duration)
		effects_changed.emit()


## Lo que suman los bufos encendidos a una estadística (`stat()`).
func _effect_stat(key: StringName) -> float:
	var total := 0.0
	for slot in _effects:
		var s := effect_spell(slot)
		if s == null:
			continue
		match key:
			&"move_speed_pct":
				total += s.buff_move_speed_pct
			&"attack_speed_pct":
				total += s.buff_attack_speed_pct
			&"crit_chance":
				total += s.buff_crit_chance
	return total


## Color de la estela del arma con lo encendido (transparente = la del arma). Vale en todos los peers.
func trail_override() -> Color:
	for slot in auras.split(",", false):
		var s := effect_spell(StringName(slot))
		if s and s.trail_color.a > 0.0:
			return s.trail_color
	return Color(0, 0, 0, 0)


## Material de estela del bufo o imbuir activo (null = el del arma).
func trail_material_override() -> Material:
	for slot in auras.split(",", false):
		var s := effect_spell(StringName(slot))
		if s and s.trail_material:
			return s.trail_material
	return null


## Pone y quita las auras según `auras` (en todos los peers).
func _update_auras() -> void:
	var want := auras.split(",", false)
	for slot in _aura_nodes.keys():
		if not want.has(String(slot)):
			if is_instance_valid(_aura_nodes[slot]):
				_aura_nodes[slot].stop()
			_aura_nodes.erase(slot)
	for part in want:
		var slot := StringName(part)
		var s := effect_spell(slot)
		if _aura_nodes.has(slot) or s == null or s.aura_scene == null:
			continue
		var aura := s.aura_scene.instantiate() as MagicAura3D
		avatar_holder.add_child(aura)
		if aura.follow_hand and avatar:
			aura.hand = avatar.hand(false)
		_aura_nodes[slot] = aura


# --- Simulación (solo el dueño) -------------------------------------------

func _physics_process(delta: float) -> void:
	if not is_local():
		combat.update(delta) # giros y volteretas de los ataques de los demás
		return
	if is_dead():
		_tick_death(delta)
		return
	_tick_timers(delta)
	combat.tick(delta)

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
	elif combat.forced_velocity(flat) != null:
		flat = combat.forced_velocity(flat) # carrerillas y saltos de ataque: trayectoria propia
	elif not on_floor:
		flat = flat.move_toward(wish * move_speed, acceleration * air_control * delta)
	else:
		var speed := move_speed * combat.move_factor()
		if _land_timer > 0.0 or _dodge_recovery_timer > 0.0:
			speed *= 0.4
		var rate := acceleration if wish != Vector3.ZERO else friction
		flat = flat.move_toward(wish * speed, rate * delta)
	var vertical := velocity.y
	if combat.is_hovering():
		vertical = move_toward(vertical, 0.0, gravity * 2.0 * delta) # girando en el aire se queda arriba
	elif not on_floor:
		vertical -= gravity * (fall_gravity_multiplier if vertical < 0.0 and not combat.is_leaping() else 1.0) * delta
	else:
		vertical = maxf(vertical, -1.0)
	var lunge := combat.lunge
	velocity = Vector3(flat.x + lunge.x, vertical, flat.z + lunge.z)
	move_and_slide()
	_check_landing(on_floor, delta)

	# Giro: hacia donde corre (atacando o cargando, hacia el ratón).
	if combat.faces_aim():
		face(get_aim_target(), delta)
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
		_effects.clear()
		_effects_updated()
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
	_spell_cooldown = maxf(0.0, _spell_cooldown - delta)
	_tick_effects(delta)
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
	if _dodge_cooldown_timer > 0.0 or not is_on_floor() or combat.is_leaping():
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
	if combat.on_landed():
		return
	if is_attacking():
		return
	_land_timer = land_recovery if heavy_landing else 0.0
	_play("Jump_Land", 2.0 if heavy_landing else 2.8, true)
	if heavy_landing:
		Events.camera_shake_requested.emit(0.08, 0.08)


# --- Ataques (los lleva el nodo Combat) -----------------------------------------

func _cancel_attack() -> void:
	combat.cancel()


func _cancel_charge() -> void:
	combat.cancel_charge()


func attack_by_key(key: String) -> Attack3D:
	return combat.attack_by_key(key)


func spell_by_key(key: String) -> Spell3DData:
	var i := key.trim_prefix("spell").to_int()
	return spells[i] if i >= 0 and i < spells.size() else null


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


func _on_hitbox_hit(target: Hurtbox3D, _source: Hitbox3D) -> void:
	if is_local():
		combat.hit_target(target)


## Hacia dónde mira (plano).
func forward() -> Vector3:
	return Vector3(sin(yaw), 0, cos(yaw))


## Dirección de movimiento que pide el jugador (WASD relativo a la cámara).
func move_direction() -> Vector3:
	return _move_input()


func is_dodging() -> bool:
	return _dodge_timer > 0.0


## Mueve al jugador de golpe (teletransportes de los ataques).
func teleport_to(point: Vector3) -> void:
	global_position = point
	velocity = Vector3.ZERO
	reset_physics_interpolation()


## Número nuevo para las claves que viajan por red (para repetir la misma animación o ataque).
func next_counter() -> int:
	_anim_counter += 1
	return _anim_counter


## Pone una animación (y la manda a los demás). `from` = segundo del clip por el que empieza.
func play_clip(clip: String, speed: float = 1.0, restart: bool = false, from: float = 0.0) -> void:
	_play(clip, speed, restart, from)


## Animación de vuelta a la guardia: no se corta por el reposo, solo al moverse.
func play_recovery(clip: String, speed: float) -> void:
	_recovering_clip = clip
	_play(clip, speed, true)


func heal(amount: float) -> void:
	if amount <= 0.0 or is_dead():
		return
	health = minf(max_health, health + amount)
	health_changed.emit(health, max_health)


func spend_mana(amount: float) -> void:
	mana = maxf(0.0, mana - amount)
	mana_changed.emit(mana, max_mana)


## Gira hacia un punto (de golpe, o suave si se pasa `delta`).
func face(point: Vector3, delta: float = -1.0) -> void:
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
	var amount := combat.modify_incoming(hit)
	if amount <= 0:
		return
	health = maxf(0.0, health - amount)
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
	elif not is_attacking() and not combat.is_guarding():
		_play("Hit_A", 1.5, true)


# --- Animación ------------------------------------------------------------

func _update_animation(flat: Vector3, _delta: float) -> void:
	combat.update(get_physics_process_delta_time())
	if is_attacking() or combat.is_guarding():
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


func _play(clip: String, speed: float = 1.0, restart: bool = false, from: float = 0.0) -> void:
	var parts := net_anim.split("#")
	if parts[0] == clip and not restart and from <= 0.0:
		if parts.size() > 2 and is_equal_approx(float(parts[2]), speed):
			return
		net_anim = "%s#%s#%.2f" % [clip, parts[1], speed] # misma animación, otra velocidad
		avatar.set_speed(clip, speed)
		return
	_anim_counter += 1
	net_anim = "%s#%d#%.2f" % [clip, _anim_counter, speed] + ("#%.2f" % from if from > 0.0 else "")
	avatar.play(clip, speed, restart, from)
	_on_clip_started(clip)


func _apply_net_anim(old: String, value: String) -> void:
	var parts := value.split("#")
	var old_parts := old.split("#")
	var speed := float(parts[2]) if parts.size() > 2 else 1.0
	if old_parts.size() > 1 and parts.size() > 1 and old_parts[0] == parts[0] and old_parts[1] == parts[1]:
		avatar.set_speed(parts[0], speed)
	else:
		avatar.play(parts[0], speed, true, float(parts[3]) if parts.size() > 3 else 0.0)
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
	combat.has_shield = off_hand != null and current_weapon.allows_shield and current_weapon.offhand_scene == null
	_fit_trail(trail_main, avatar.slot_node(EquipmentData.Slot.MAIN_HAND))
	_fit_trail(trail_off, avatar.slot_node(EquipmentData.Slot.OFF_HAND) if current_weapon.offhand_scene else null)
	ghosts.set_color(current_weapon.trail_color)
	combat.set_weapon(current_weapon)
	weapon_changed.emit(current_weapon)


## Pone la estela entre la base y la punta del arma (lo más largo de su modelo, desde donde la agarra la mano).
func _fit_trail(trail: WeaponTrail3D, weapon_node: Node3D) -> void:
	trail.stop()
	if weapon_node == null:
		trail.set_points(null, null)
		return
	var box := AABB()
	var first := true
	var to_local := weapon_node.global_transform.affine_inverse()
	for node in weapon_node.find_children("*", "MeshInstance3D", true, false):
		var mesh_instance := node as MeshInstance3D
		var aabb := (to_local * mesh_instance.global_transform) * mesh_instance.get_aabb()
		box = aabb if first else box.merge(aabb)
		first = false
	if first or box.get_longest_axis_size() < 0.3:
		trail.set_points(null, null)
		return
	var axis := box.get_longest_axis_index()
	var center := box.get_center()
	var far_end := box.end[axis] if absf(box.end[axis]) > absf(box.position[axis]) else box.position[axis]
	var tip_point := center
	tip_point[axis] = far_end
	var grip := center
	grip[axis] = clampf(0.0, box.position[axis], box.end[axis])
	var base := Marker3D.new()
	base.name = &"TrailBase"
	base.position = grip.lerp(tip_point, 0.5)
	var tip := Marker3D.new()
	tip.name = &"TrailTip"
	tip.position = tip_point
	weapon_node.add_child(base)
	weapon_node.add_child(tip)
	trail.set_points(base, tip)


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


## Prueba (F7): mete en la bolsa las armas de `test_bag` que aún no tengas.
func give_test_bag() -> void:
	for item in test_bag:
		if item and count_of(item) == 0 and not _is_equipped(item):
			add_item(item)


func _is_equipped(item: ItemData) -> bool:
	for slot: StringName in equipment:
		if equipment[slot].get("item") == item:
			return true
	return false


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


## Mete un objeto en la bolsa. Los que se apilan (`max_stack` > 1: materiales) se suman al montón que haya del
## mismo objeto; cada entrada lleva su cantidad en "count".
func add_item(item: ItemData, rarity: RarityData = null, count: int = 1) -> void:
	var left := count
	if item.max_stack > 1:
		for entry in inventory:
			if left <= 0:
				break
			if entry.item == item and int(entry.get("count", 1)) < item.max_stack:
				var room := item.max_stack - int(entry.get("count", 1))
				var put := mini(room, left)
				entry["count"] = int(entry.get("count", 1)) + put
				left -= put
	while left > 0:
		var put := mini(left, maxi(item.max_stack, 1))
		inventory.append({"item": item, "rarity": rarity, "count": put})
		left -= put
	inventory_changed.emit()


## true si cabe al menos uno más en la bolsa (en un montón con sitio o en un hueco libre).
func has_room_for(item: ItemData) -> bool:
	if inventory.size() < bag_size:
		return true
	if item.max_stack > 1:
		for entry in inventory:
			if entry.item == item and int(entry.get("count", 1)) < item.max_stack:
				return true
	return false


## Cuántos hay de un objeto en la bolsa (sumando montones).
func count_of(item: ItemData) -> int:
	var total := 0
	for entry in inventory:
		if entry.item == item:
			total += int(entry.get("count", 1))
	return total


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
## `warn` = false no avisa (gasto continuo, como la guardia).
func spend_stamina(amount: float, warn: bool = true) -> bool:
	if amount <= 0.0:
		return true
	if stamina < amount:
		if warn:
			stamina_denied.emit()
		return false
	stamina -= amount
	_stamina_delay = stamina_regen_delay
	stamina_changed.emit(stamina, max_stamina)
	return true


## Un golpe nuestro ha dado: suma a la racha (barra de combo).
func register_hit(crit: bool = false) -> void:
	if not is_local():
		return
	if crit:
		_on_crit()
	streak_hits += 1
	_streak_timer = streak_timeout
	streak_changed.emit(streak_hits, 1.0)
	if current_weapon and current_weapon.family:
		mastery.add_xp(current_weapon.family, current_weapon.family.xp_per_hit)


# --- Legado: talentos y estadísticas (solo el dueño) ----------------------------------------------------

## Suma de una estadística de todos los talentos (ver `TalentData.STATS`).
func stat(key: StringName) -> float:
	var total := 0.0
	for talent in talent_ranks:
		total += float(talent.get(key)) * talent_ranks[talent]
	return total + _effect_stat(key)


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


## El host nos cuenta una baja (el último golpe fue nuestro). Solo vale si la manda el host.
@rpc("any_peer", "call_local", "reliable")
func credit_kill(mob_id: StringName) -> void:
	if not is_local() or multiplayer.get_remote_sender_id() != 1:
		return
	kills += 1
	kills_changed.emit(kills)
	if current_weapon and current_weapon.family:
		mastery.add_xp(current_weapon.family, current_weapon.family.xp_per_kill)
	kill_credited.emit(mob_id)


## Golpe cuerpo a cuerpo: si hay un árbol talable en la zona, se le pide al host que lo cuente.
func try_chop(at: Vector3, radius: float) -> void:
	if not is_local():
		return
	var land := get_tree().get_first_node_in_group(&"land") as WorldStreamer
	if land == null:
		return
	var id := land.tree_near(at, radius)
	if id != "":
		land.request_chop.rpc_id(1, id)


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
	add_item(item, rarity)
	item_received.emit(item, rarity)


@rpc("authority", "call_local", "reliable")
func _level_up_fx() -> void:
	if level_up_fx:
		add_child(level_up_fx.instantiate())

