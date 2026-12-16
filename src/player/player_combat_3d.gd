class_name PlayerCombat3D
extends Node
## Combate del jugador (nodo `Combat` de player_3d.tscn): lee los clics, elige el ataque del arma (Weapon3DData) y
## lo ejecuta (Attack3D): animación, golpes, carrerillas, saltos, teletransportes, proyectiles, zonas, posturas,
## guardia, canalizar, marcas... Todo lo ajustable vive en los `.tres` de las armas.
##
## RED: solo simula el dueño del jugador. Los ataques viajan como clave ("0:combo2", "1:alt", ".../land"):
## `net_move` (sincronizado en Player3D) para los giros y volteretas de las copias, y las RPC `_fire` (proyectiles),
## `_spawn_fx` (efectos) y `_spawn_zone` (zonas) para lo puntual. El daño lo aplica quien manda sobre la víctima.

## Ha cambiado la postura (1, 2, 3...).
signal stance_changed(index: int, moves: Weapon3DData)
## Calor del arma (lanzallamas) de 0 a 1 y si está sobrecalentada.
signal heat_changed(heat: float, overheated: bool)
## Furia (guardia del espadón) de 0 a 1.
signal fury_changed(fury: float)

## Distancia (m) al ratón para elegir el enemigo marcado al que teletransportarse.
@export var mark_pick_radius := 4.0
## Segundos que dura la carrerilla después de soltar el botón.
@export var sprint_linger := 1.0
## Golpes sin daño de más al cambiar de postura en mitad de un combo (puntos de la barra de combo).
@export var stance_switch_streak := 2
## Curación por enemigo muerto cerca durante el grito (parte de la vida máxima).
@export var shout_heal := 0.06
## Clic derecho con escudo (armas con `allows_shield` y un escudo en la otra mano): guardia y golpe de escudo.
@export var shield_moves: Weapon3DData
@export_group("Efectos")
## Golpe al suelo (áreas, caídas, aterrizajes): onda, polvo, piedras y grieta.
@export var slam_fx: PackedScene
## Chispas al parar un golpe con la guardia.
@export var block_fx: PackedScene
## Destello al tener la carga completa.
@export var charge_full_fx: PackedScene
## Fogonazo al disparar (armas de proyectil, no hechizos).
@export var muzzle_fx: PackedScene
## Parte del ataque (0..1) antes del golpe en la que ya se ve la estela.
@export var trail_lead := 0.3

enum Juice { SLAM, BLOCK, CHARGE_FULL }

var player: Player3D
## El arma puesta y el conjunto de ataques que se usa ahora (el arma o su postura).
var weapon: Weapon3DData
var moves: Weapon3DData
## Postura actual (índice en weapon.stances; 0 si no tiene).
var stance := 0
## Empuje de los ataques (m/s, se frena solo); Player3D lo suma a su velocidad.
var lunge := Vector3.ZERO

# --- Ataque en curso ---
var attack: Attack3D
var key := ""
var _time := 0.0
var _length := 0.0
var _windup := 0.0
var _bonus := 1.0
var _speed := 1.0
var _hit_index := 0
var _fired := false
var _queued := false
var _queued_alt := false
var _leaping := false
var _plunging := false
var _waiting_projectile := false
var _dash_dir := Vector3.ZERO
var _dash_left := 0.0
var _dash_done := false
var _trail_from := Vector3.INF
var _channel_button := 0 # 1 = izquierdo, 2 = derecho
var _channel_time := 0.0
var _channel_tick := 0.0

# --- Combos y botones ---
var _combo_step := 0
var _combo_timer := 0.0
var _alt_step := 0
var _alt_timer := 0.0
var _since_primary := 99.0
var _nth_count := 0
var _primary_down := false
var _primary_time := 0.0
var _primary_pending := false
var _secondary_down := false
var _secondary_time := 0.0
var _secondary_pending := false
var _charge_key := ""
var _charge_time := 0.0
var _charge_full := false
var _alt_cooldown := 0.0
var _stance_cooldown := 0.0

# --- Mecánicas de las armas ---
var _guarding := false
## Conjunto del que sale la guardia en curso (el arma o el escudo).
var _guard_moves: Weapon3DData
## Lleva escudo en la otra mano (lo pone Player3D al equipar).
var has_shield := false
var fury := 0.0
var _shout := 0.0
var _shout_full := false
var heat := 0.0
var _overheated := 0.0
var _sprint := 0.0
var _speed_stacks := 0
var _reach_stacks := 0
var _proc_stacks := 0
var _resist_stacks := 0
var _resist_timer := 0.0
var _stance_history: Array[int] = []
var _same_stance_hits := 0
var _zone_mark := Vector3.INF
var _zone_mark_time := 0.0

# --- Giros y volteretas de las copias remotas ---
var _avatar_base := Transform3D.IDENTITY
var _avatar_base_set := false
var _remote_attack: Attack3D
var _remote_time := 0.0
var _remote_length := 1.0
## Bola de las manos (Attack3D.hand_fx) en todos los peers.
var _hand_scene: PackedScene
var _hand_nodes: Array[Node3D] = []
## La cadena sale una vez de cada mano.
var _left_hand_next := false


func _ready() -> void:
	player = get_parent() as Player3D
	if multiplayer.is_server():
		Events.mob_died.connect(_on_mob_died)


func is_busy() -> bool:
	return attack != null or _guarding


func is_attacking() -> bool:
	return attack != null


func is_charging() -> bool:
	return _charge_key != ""


func is_guarding() -> bool:
	return _guarding


## Invulnerable por el ataque (esquivas ofensivas, efecto fantasma).
func is_invulnerable() -> bool:
	return attack != null and attack.invulnerable


## En el aire por un ataque (salto, caída en picado, flotando): Player3D no le aplica la gravedad normal.
func is_leaping() -> bool:
	return _leaping or _plunging


func is_hovering() -> bool:
	return attack != null and attack.hover and _windup <= 0.0


# --- Equipar y posturas -----------------------------------------------------

## El arma ha cambiado (en todos los peers).
func set_weapon(value: Weapon3DData) -> void:
	cancel()
	cancel_charge()
	_guarding = false
	weapon = value
	stance = 0
	_combo_step = 0
	_alt_step = 0
	_stance_history.clear()
	_same_stance_hits = 0
	_speed_stacks = 0
	_reach_stacks = 0
	_proc_stacks = 0
	heat = 0.0
	_overheated = 0.0
	_zone_mark = Vector3.INF
	_update_moves()


func _update_moves() -> void:
	if weapon == null:
		moves = null
		return
	moves = weapon.stances[stance] if not weapon.stances.is_empty() else weapon
	# las posturas que no admiten escudo lo esconden (la serpiente usa las dos manos)
	if has_shield and player and player.avatar:
		player.avatar.set_slot_visible(EquipmentData.Slot.OFF_HAND, moves == weapon or moves.allows_shield)
	stance_changed.emit(stance, moves)


## Teclas 1, 2, 3: cambia de postura (si el arma tiene).
func set_stance(index: int) -> void:
	if weapon == null or weapon.stances.is_empty() or index < 0 or index >= weapon.stances.size():
		return
	if index == stance or _stance_cooldown > 0.0 or not _allows(&"stances"):
		return
	_stance_cooldown = weapon.stance_cooldown
	var mid_combo := _combo_timer > 0.0 or attack != null
	if attack and not attack.channel:
		pass # el golpe en curso acaba; el siguiente ya es de la otra postura
	else:
		cancel()
	stance = index
	_same_stance_hits = 0
	_update_moves()
	player.stance_index = index
	if mid_combo and weapon.same_stance_bonus > 0.0:
		for i in stance_switch_streak:
			player.register_hit() # cambiar de estilo en mitad del combo da puntos de combo


## Índice del conjunto de ataques actual en weapon.movesets() (0 = el arma).
func _ms() -> int:
	return 0 if weapon == null or weapon.stances.is_empty() else stance + 1


## Para las copias remotas: la postura que manda el dueño.
func apply_remote_stance(index: int) -> void:
	if weapon and index != stance and index < maxi(weapon.stances.size(), 1):
		stance = index
		_update_moves()


# --- Botones -------------------------------------------------------------------

func primary_down() -> void:
	_primary_down = true
	_primary_time = 0.0
	if moves == null or player.is_dodging():
		return
	if _guarding:
		_release_guard()
		return
	if _overheated > 0.0:
		player.stamina_denied.emit()
		return
	if not player.is_on_floor() and moves.air and not is_attacking():
		start(moves.air, _k("air"))
		return
	match moves.hold_mode:
		Weapon3DData.HoldMode.CHARGE:
			if moves.heavy:
				_primary_pending = true # decidimos al soltar o al pasar el umbral
			else:
				_light_attack()
		_:
			_light_attack()


func primary_up() -> void:
	_primary_down = false
	if _charge_key.ends_with("heavy"):
		_release_charge()
	elif _primary_pending:
		_primary_pending = false
		_light_attack()
	if _channel_button == 1:
		_stop_channel()


func secondary_down() -> void:
	_secondary_down = true
	_secondary_time = 0.0
	if moves == null or player.is_dodging():
		return
	if _guarding:
		if _guard_moves.guard_shout:
			_guarding = false
			_start_shout()
		return
	if _shield_active():
		if not is_attacking():
			_start_guard(shield_moves)
		return
	if _overheated > 0.0 and moves.alt and moves.alt.channel_heat > 0.0:
		player.stamina_denied.emit()
		return
	# contraataque: clic derecho justo después de un clic izquierdo
	var extras := _allows(&"alt_extra")
	if extras and moves.alt_counter and (_is_combo_attack() or _since_primary < moves.combo_window):
		cancel()
		_since_primary = 99.0
		start(moves.alt_counter, _k("counter"))
		return
	if moves.guard:
		if not is_attacking():
			_start_guard(moves)
		return
	if extras and not player.is_on_floor() and moves.alt_air:
		if not is_attacking() or attack == moves.alt_air:
			if start(moves.alt_air, _k("alt_air"), 1.0, 1.0, true) and moves.alt_air.channel:
				_channel_button = 2
		return
	if extras and moves.alt_recast and _can_recast():
		if is_attacking():
			cancel()
		start(moves.alt_recast, _k("recast"))
		return
	if extras and moves.alt_hold:
		_secondary_pending = true
		return
	_alt_attack()


func secondary_up() -> void:
	_secondary_down = false
	if _charge_key.ends_with("alt_hold"):
		_release_charge()
	elif _secondary_pending:
		_secondary_pending = false
		_alt_attack()
	if _channel_button == 2:
		_stop_channel()


## Clave de red de un ataque del conjunto actual.
func _k(slot: String) -> String:
	return "%d:%s" % [_ms(), slot]


func _shield_active() -> bool:
	return has_shield and shield_moves != null and weapon != null and weapon.allows_shield \
		and (moves == weapon or moves.allows_shield)


func _is_combo_attack() -> bool:
	return attack != null and key.get_slice(":", 1).begins_with("combo")


# --- Cada frame (solo el dueño) --------------------------------------------------------

func tick(delta: float) -> void:
	_alt_cooldown = maxf(0.0, _alt_cooldown - delta)
	_stance_cooldown = maxf(0.0, _stance_cooldown - delta)
	_since_primary += delta
	_shout = maxf(0.0, _shout - delta)
	_sprint = maxf(0.0, _sprint - delta) if not (_primary_down and moves and moves.hold_mode == Weapon3DData.HoldMode.SPRINT) else _sprint
	lunge = lunge.move_toward(Vector3.ZERO, 60.0 * delta)
	if _resist_timer > 0.0:
		_resist_timer -= delta
		if _resist_timer <= 0.0:
			_resist_stacks = 0
	if _zone_mark_time > 0.0:
		_zone_mark_time -= delta
		if _zone_mark_time <= 0.0:
			_zone_mark = Vector3.INF
	_tick_heat(delta)
	if not is_attacking() and _combo_timer > 0.0:
		_combo_timer -= delta
		if _combo_timer <= 0.0:
			_combo_step = 0
			_reach_stacks = 0
			_proc_stacks = 0
			_stance_history.clear()
	if not is_attacking() and _alt_timer > 0.0:
		_alt_timer -= delta
		if _alt_timer <= 0.0:
			_alt_step = 0
	if _combo_timer <= -1.0 or (not is_attacking() and _combo_timer <= 0.0 and _since_primary > 2.0):
		_speed_stacks = 0
	_tick_holds(delta)
	if _guarding:
		_tick_guard(delta)


func _tick_heat(delta: float) -> void:
	if _overheated > 0.0:
		_overheated -= delta
		if _overheated <= 0.0:
			heat = 0.0
			heat_changed.emit(heat, false)
	elif heat > 0.0 and _channel_button == 0:
		heat = maxf(0.0, heat - (weapon.cooling if weapon else 0.5) * delta)
		heat_changed.emit(heat, false)


## Mantener clic: pasado el umbral empieza la carga, la ráfaga, la canalización o la carrerilla.
func _tick_holds(delta: float) -> void:
	if moves == null:
		return
	if _primary_down:
		_primary_time += delta
		var held := _primary_time >= moves.hold_threshold and _allows(&"hold")
		match moves.hold_mode:
			Weapon3DData.HoldMode.CHARGE:
				if _primary_pending and held and not is_attacking():
					_primary_pending = false
					_start_charge(_k("heavy"), moves.heavy)
			Weapon3DData.HoldMode.REPEAT:
				if held and not is_attacking() and not player.is_dodging():
					_light_attack(moves.repeat_speed_scale)
			Weapon3DData.HoldMode.CHANNEL:
				if held and moves.heavy and _channel_button == 0 and _overheated <= 0.0 \
						and (not is_attacking() or _time / maxf(_length, 0.01) > attack.hit_time + attack.hit_window):
					cancel()
					if start(moves.heavy, _k("heavy")):
						_channel_button = 1
			Weapon3DData.HoldMode.SPRINT:
				if held:
					_sprint = sprint_linger # corre más y sigue atacando sin frenar
					if not is_attacking() and not player.is_dodging():
						_light_attack()
	if _secondary_down:
		_secondary_time += delta
		if _secondary_pending and _secondary_time >= moves.hold_threshold and not is_attacking() and _alt_cooldown <= 0.0:
			_secondary_pending = false
			if moves.alt_hold.channel:
				if start(moves.alt_hold, _k("alt_hold")):
					_channel_button = 2
			else:
				_start_charge(_k("alt_hold"), moves.alt_hold)
	if is_charging():
		_charge_time += delta
		if not _charge_full and _charge_time >= moves.max_charge_time:
			_charge_full = true
			Events.camera_shake_requested.emit(0.12, 0.1)
			_juice.rpc(Juice.CHARGE_FULL, player.global_position + Vector3(0, 1.0, 0), 0.0, 1.0)


## Velocidad de movimiento (x la normal) según lo que esté haciendo.
func move_factor() -> float:
	if _sprint > 0.0 and moves and moves.hold_mode == Weapon3DData.HoldMode.SPRINT:
		return moves.sprint_speed # la carrerilla no frena al atacar
	if _guarding:
		return 0.25
	if attack:
		return attack.move_multiplier
	if is_charging():
		return 0.35
	return 1.0


## Velocidad horizontal que manda el ataque (saltos, carrerillas) o null si manda el jugador.
func forced_velocity(current: Vector3) -> Variant:
	if _dash_left > 0.0:
		return _dash_dir
	if _leaping or _waiting_projectile:
		return current
	if is_hovering():
		return current.move_toward(Vector3.ZERO, 30.0 * get_physics_process_delta_time())
	return null


## Mira hacia el ratón (cargas, guardia, canalizar).
func faces_aim() -> bool:
	return is_charging() or _guarding or (attack != null and attack.channel)


# --- Ataques -------------------------------------------------------------------------

## Los golpes del combo que salen con el clic izquierdo (índices de `moves.combo`): las piezas que el jugador ha
## puesto en sus casillas (WeaponMastery). Sin maestría (copias, armas sin familia), el combo entero.
func combo_chain() -> Array[int]:
	if player and player.mastery and weapon:
		return player.mastery.loadout(weapon, stance)
	var all: Array[int] = []
	for i in (moves.combo.size() if moves else 0):
		all.append(i)
	return all


## true si el nivel de familia del arma abre ese extra (ver WeaponMastery.allows).
func _allows(what: StringName) -> bool:
	return player == null or player.mastery == null or player.mastery.allows(weapon, what)


func _light_attack(speed_scale: float = 1.0) -> void:
	if moves == null or moves.combo.is_empty():
		return
	if is_attacking():
		_queued = true
		return
	var chain := combo_chain()
	if chain.is_empty():
		return
	_since_primary = 0.0
	var step := _combo_step % chain.size()
	var chosen := moves.combo[chain[step]]
	var slot := "combo%d" % chain[step] # la clave lleva el índice original: las copias lo buscan en el arma
	# secuencias (artista marcial): si los últimos golpes + este forman una, sale el remate
	if not weapon.sequences.is_empty() and _allows(&"sequences"):
		var history := _stance_history.duplicate()
		history.append(stance + 1)
		for i in weapon.sequences.size():
			var seq := weapon.sequences[i]
			if seq.finisher and _ends_with(history, seq.inputs):
				chosen = seq.finisher
				slot = "seq%d" % i
				history.clear()
				break
		_stance_history = history
	# cada tantos tiros sale el especial (el rifle se tira en plancha)
	if moves.nth_every > 0 and moves.nth_attack and slot.begins_with("combo") and _allows(&"nth"):
		_nth_count += 1
		if _nth_count >= moves.nth_every:
			_nth_count = 0
			chosen = moves.nth_attack
			slot = "nth"
	var bonus := 1.0
	if weapon.same_stance_bonus > 0.0:
		bonus += minf(_same_stance_hits * weapon.same_stance_bonus, weapon.same_stance_max)
		_same_stance_hits += 1
	if not start(chosen, _k(slot) if not slot.begins_with("seq") else "0:" + slot, bonus, speed_scale):
		return
	_combo_step = (_combo_step + 1) % chain.size()
	_combo_timer = moves.combo_window
	if moves.speed_per_hit > 0.0:
		_speed_stacks += 1
	if moves.reach_per_hit > 0.0:
		_reach_stacks += 1


static func _ends_with(history: Array[int], inputs: PackedInt32Array) -> bool:
	if inputs.is_empty() or history.size() < inputs.size():
		return false
	var offset := history.size() - inputs.size()
	for i in inputs.size():
		if history[offset + i] != inputs[i]:
			return false
	return true


func _alt_attack() -> void:
	if is_attacking() and not (attack.channel and _channel_button == 1):
		if not moves.alt_combo.is_empty():
			_queued_alt = true
		return
	if _alt_cooldown > 0.0:
		return
	if not moves.alt_combo.is_empty():
		var step := _alt_step % moves.alt_combo.size()
		if start(moves.alt_combo[step], _k("altc%d" % step)):
			_alt_step = (_alt_step + 1) % moves.alt_combo.size()
			_alt_timer = moves.combo_window
			if moves.alt_combo[step].channel:
				_channel_button = 2
		return
	if moves.alt == null:
		return
	if is_attacking():
		cancel()
	if start(moves.alt, _k("alt")):
		_alt_cooldown = moves.alt_cooldown
		if moves.alt.channel:
			_channel_button = 2


## Empieza a cargar: la animación del ataque va a cámara muy lenta (preparando el golpe).
func _start_charge(charge_key: String, charge_attack: Attack3D) -> void:
	if charge_attack == null:
		return
	_charge_key = charge_key
	_charge_time = 0.0
	_charge_full = false
	player.charging = true
	player.play_clip(charge_attack.clip, 0.12, true, _clip_start_time(charge_attack))


func _release_charge() -> void:
	var charge_key := _charge_key
	var ratio := clampf(_charge_time / maxf(moves.max_charge_time, 0.01), 0.0, 1.0)
	cancel_charge()
	var charged := moves.heavy if charge_key.ends_with("heavy") else moves.alt_hold
	if charge_key.ends_with("alt_hold"):
		_alt_cooldown = moves.alt_cooldown
	start(charged, charge_key, lerpf(1.0, moves.max_charge_multiplier, ratio), 1.0, false)


func cancel_charge() -> void:
	_charge_key = ""
	_primary_pending = false
	_secondary_pending = false
	if player:
		player.charging = false


func _clip_start_time(a: Attack3D) -> float:
	return player.avatar.clip_length(a.clip) * a.clip_start if a.clip != "" else 0.0


## Lanza un ataque. Devuelve false si no se puede (sin estamina, sin maná, sin marca...).
func start(a: Attack3D, attack_key: String, bonus: float = 1.0, speed_scale: float = 1.0, restart: bool = true) -> bool:
	if a == null:
		return false
	var target: Node3D = null
	if a.teleport == Attack3D.Teleport.BEHIND_MARKED:
		target = _marked_target(a.needs_mark)
		if target == null:
			return false
	if a.teleport == Attack3D.Teleport.ZONE_MARK and _zone_mark == Vector3.INF:
		return false
	if a.mana_cost > 0.0 and player.mana < a.mana_cost:
		player.stamina_denied.emit()
		return false
	if not player.spend_stamina(a.stamina_cost):
		return false
	if a.mana_cost > 0.0:
		player.spend_mana(a.mana_cost)
	attack = a
	key = attack_key
	_bonus = bonus
	_time = 0.0
	_hit_index = 0
	_fired = false
	_queued = false
	_queued_alt = false
	_dash_left = 0.0
	_dash_done = false
	_waiting_projectile = false
	_channel_time = 0.0
	_channel_tick = 0.0
	_trail_from = Vector3.INF
	player.hitbox.active = false
	player.area_hitbox.active = false
	var is_land := attack_key.ends_with("/land")
	if target:
		_teleport_behind(target)
	elif a.teleport == Attack3D.Teleport.ZONE_MARK:
		player.teleport_to(_zone_mark)
		_zone_mark = Vector3.INF
	elif not is_land:
		player.face(player.get_aim_target())
	var forward := player.forward()
	var speed := a.speed * speed_scale
	if not attack_key.begins_with("spell"):
		speed *= 1.0 + player.stat(&"attack_speed_pct") + _speed_bonus()
	if a.leap != Attack3D.Leap.NONE:
		_start_leap(a)
		if a.clip != "" and a.land_attack:
			# que el golpe de la animación coincida con el aterrizaje
			speed = _clip_len(a) * maxf(a.hit_time, 0.1) / a.leap_time
	if a.plunge and not player.is_on_floor():
		_plunging = true
		player.velocity.y = -player.plunge_speed
	if a.hop != 0.0:
		player.velocity.y = a.hop
		if a.land_attack:
			_plunging = true # el golpe de aterrizaje sale al caer
	_speed = speed
	_windup = a.windup if not shouting() else 0.0
	_length = (_clip_len(a) / maxf(speed, 0.01)) if a.clip != "" else 0.3
	if a.clip != "":
		player.play_clip(a.clip, speed * (0.12 if _windup > 0.0 else 1.0), restart, _clip_start_time(a))
	if a.lunge > 0.0 and player.is_on_floor():
		lunge = forward * a.lunge
	if a.shape == Attack3D.Shape.AREA:
		(player.area_shape.shape as SphereShape3D).radius = a.area_radius
	elif a.shape == Attack3D.Shape.FRONT:
		_size_front_hitbox(a)
	if a.dash_distance > 0.0:
		_dash_dir = _dash_direction(a)
	if a.detonate != &"":
		_detonate(a)
	if a.fx_scene and not a.fx_on_hit:
		_spawn_fx.rpc(attack_key)
	player.net_move = "%s#%d#%.2f" % [attack_key, player.next_counter(), speed]
	return true


func _clip_len(a: Attack3D) -> float:
	return player.avatar.clip_length(a.clip) * maxf(a.clip_end - a.clip_start, 0.05)


func _speed_bonus() -> float:
	if moves and moves.speed_per_hit > 0.0:
		return minf(_speed_stacks * moves.speed_per_hit, moves.speed_max)
	return 0.0


func _size_front_hitbox(a: Attack3D) -> void:
	var reach := moves.reach * a.reach_scale * (1.0 + _reach_bonus()) * _bonus_size()
	var box := player.hitbox_shape.shape as BoxShape3D
	box.size = Vector3(moves.width, 2.0, reach)
	player.hitbox_shape.position = Vector3(0, 1.0, reach * 0.5 + 0.3)


## Cargado o con furia, el golpe llega más lejos (la mitad de lo que sube el daño).
func _bonus_size() -> float:
	return 1.0 + maxf(_bonus - 1.0, 0.0) * 0.5


func _reach_bonus() -> float:
	if moves and moves.reach_per_hit > 0.0:
		return minf(maxf(_reach_stacks - 1, 0) * moves.reach_per_hit, moves.reach_max)
	return 0.0


func _dash_direction(a: Attack3D) -> Vector3:
	var aim := player.get_aim_target() - player.global_position
	aim.y = 0.0
	aim = aim.normalized() if aim.length() > 0.1 else player.forward()
	var move := player.move_direction()
	match a.dash_direction:
		Attack3D.DashDirection.MOVE:
			return move if move != Vector3.ZERO else aim
		Attack3D.DashDirection.BACK:
			return -aim
		Attack3D.DashDirection.MOVE_OR_BACK:
			return move if move != Vector3.ZERO else -aim
	return aim


func _start_leap(a: Attack3D) -> void:
	var aim := player.get_aim_target() - player.global_position
	aim.y = 0.0
	var offset: Vector3
	if a.leap == Attack3D.Leap.TO_TARGET:
		offset = aim.limit_length(a.leap_distance)
	else:
		offset = -aim.normalized() * a.leap_distance
	var t := maxf(a.leap_time, 0.1)
	player.velocity = Vector3(offset.x / t, 0.5 * player.gravity * t, offset.z / t)
	_leaping = true


## A la espalda del enemigo (mirándolo).
func _teleport_behind(target: Node3D) -> void:
	var from := player.global_position
	var dir := target.global_position - from
	dir.y = 0.0
	dir = dir.normalized() if dir.length() > 0.1 else player.forward()
	player.teleport_to(target.global_position + dir * 1.3)
	player.face(target.global_position)


## El enemigo con esa marca más cerca del ratón (o null).
func _marked_target(mark_name: StringName) -> Node3D:
	if mark_name == &"":
		return null
	var aim := player.get_aim_target()
	var best: Node3D = null
	var best_d := mark_pick_radius
	for node in player.get_tree().get_nodes_in_group(StringName("mark_" + mark_name)):
		var n := node as Node3D
		var d := Vector2(n.global_position.x - aim.x, n.global_position.z - aim.z).length()
		if d < best_d:
			best_d = d
			best = n
	return best


func _can_recast() -> bool:
	var a := moves.alt_recast
	match a.teleport:
		Attack3D.Teleport.BEHIND_MARKED:
			return _marked_target(a.needs_mark) != null
		Attack3D.Teleport.ZONE_MARK:
			return _zone_mark != Vector3.INF
	return true


## El ataque en curso (llamado desde Player3D en cada frame de física).
func update(delta: float) -> void:
	if not player.is_local():
		_update_remote_pose(delta)
		var windup := _remote_attack.windup if _remote_attack else 0.0
		_update_juice(_remote_attack, (_remote_time - windup) / maxf(_remote_length - windup, 0.01), 1.0)
	else:
		_apply_pose(attack, _time / maxf(_length, 0.01) if attack else 0.0)
		_update_juice(attack, -1.0 if _windup > 0.0 else _time / maxf(_length, 0.01), _bonus)
	if attack == null:
		return
	var a := attack
	if _windup > 0.0:
		_windup -= delta
		if _windup <= 0.0 and a.clip != "":
			player.play_clip(a.clip, _speed)
		return
	_time += delta
	if _dash_left > 0.0:
		_dash_left -= delta
	_tick_trail(a)
	if a.channel:
		_update_channel(delta)
		return
	var t := _time / maxf(_length, 0.01)
	_tick_hits(a, t)
	if _leaping or _plunging or _waiting_projectile:
		if _waiting_projectile and _time > _length + 1.5:
			cancel() # el proyectil se ha perdido
		return # el ataque sigue hasta aterrizar o llegar
	# Cancelar: pasado el golpe, moverse, encadenar o mantener corta la animación.
	var after_hit := t > a.hit_time + a.hit_window
	var moving := player.move_direction() != Vector3.ZERO
	if t >= 1.0 or (_queued and t >= 0.55) or (_queued_alt and after_hit) or (after_hit and moving and t >= 0.6 and _sprint <= 0.0):
		var queued := _queued
		var queued_alt := _queued_alt
		var recovery := a.recovery_clip if not queued and not moving else ""
		cancel()
		if queued:
			_light_attack()
		elif queued_alt:
			_alt_attack()
		elif recovery != "":
			player.play_recovery(recovery, _speed)


## Golpes dentro de la ventana (varios si `hits` > 1), disparos, zonas y carrerillas.
func _tick_hits(a: Attack3D, t: float) -> void:
	var count := maxi(a.hits, 1)
	var window_end := a.hit_time + a.hit_window
	var airborne := _leaping or _plunging
	if _hit_index < count and t >= a.hit_time + a.hit_window * float(_hit_index) / count:
		_strike(a, _hit_index)
		_hit_index += 1
	if a.shape in [Attack3D.Shape.FRONT, Attack3D.Shape.AREA] and a.projectiles == 0 and not airborne \
			and a.damage_multiplier > 0.0 and a.chain_targets == 0:
		var box := player.area_hitbox if a.shape == Attack3D.Shape.AREA else player.hitbox
		box.active = t >= a.hit_time and t <= window_end
	if a.dash_distance > 0.0 and not _dash_done and t >= a.hit_time:
		_dash_done = true
		_dash_left = a.dash_time
		_dash_dir = _dash_direction(a).normalized() * a.dash_distance / maxf(a.dash_time, 0.05)


## Un golpe del ataque: rearma la zona de golpe, dispara, deja la zona y los efectos.
func _strike(a: Attack3D, index: int) -> void:
	var box := player.area_hitbox if a.shape == Attack3D.Shape.AREA else player.hitbox
	if index > 0:
		box.active = false # vuelve a golpear a todos
	if a.chain_targets > 0:
		_chain(a)
	elif (a.shape == Attack3D.Shape.LINE or a.shape == Attack3D.Shape.CONE) and a.damage_multiplier > 0.0:
		_pulse(a)
	if a.projectiles > 0:
		_fire.rpc(key, player.muzzle.global_position, player.yaw, _bonus, player.get_aim_target())
		if a.teleport == Attack3D.Teleport.PROJECTILE:
			_waiting_projectile = true
	if a.recoil > 0.0:
		lunge = -player.forward() * a.recoil
	if index == 0:
		if _is_slam(a) and player.is_on_floor():
			var at := player.global_position
			if a.shape == Attack3D.Shape.FRONT:
				at += player.forward() * minf(moves.reach * 0.6, 2.0)
			var power := clampf(a.area_radius / 2.6, 0.7, 1.7) if a.shape == Attack3D.Shape.AREA else 0.8
			_juice.rpc(Juice.SLAM, at, 0.0, power * (1.0 + (_bonus - 1.0) * 0.4))
			Events.camera_punch_requested.emit(0.05 * power)
		if a.shake > 0.0:
			Events.camera_shake_requested.emit(a.shake, 0.15)
		if a.fx_scene and a.fx_on_hit:
			_spawn_fx.rpc(key)
		_try_chop(a)
	if a.zone_scene and (index == 0 or a.zone_each_hit):
		var at := _zone_position(a)
		if a.zone_scatter > 0.0:
			var angle := randf() * TAU
			at += Vector3(cos(angle), 0.0, sin(angle)) * a.zone_scatter * sqrt(randf())
		_spawn_zone.rpc(key, at)


## Tala: cualquier golpe cuerpo a cuerpo (puños incluidos) cuenta contra el árbol que tenga delante.
func _try_chop(a: Attack3D) -> void:
	if not player.is_local() or a.projectiles > 0 or a.chain_targets > 0 or a.damage_multiplier <= 0.0:
		return
	if a.shape == Attack3D.Shape.AREA:
		player.try_chop(player.global_position, maxf(a.area_radius, 1.0))
	elif a.shape == Attack3D.Shape.FRONT:
		var reach := moves.reach if moves else 1.5
		player.try_chop(player.global_position + player.forward() * reach * 0.6, maxf(reach * 0.6, 1.0))


func _zone_position(a: Attack3D) -> Vector3:
	match a.zone_at:
		Attack3D.ZoneAt.AIM:
			var aim := player.get_aim_target()
			var to := aim - player.global_position
			to.y = 0.0
			return player.global_position + to.limit_length(14.0)
		Attack3D.ZoneAt.FRONT:
			return player.global_position + player.forward() * (moves.reach if moves else 2.0)
	return player.global_position


## Rastro (fuego en el suelo): una zona cada `trail_every` metros.
func _tick_trail(a: Attack3D) -> void:
	if a.trail_every <= 0.0 or a.zone_scene == null:
		return
	var here := player.global_position
	if _trail_from == Vector3.INF or here.distance_to(_trail_from) >= a.trail_every:
		_trail_from = here
		_spawn_zone.rpc(key, here)


## Canalizar: golpea cada `channel_interval` mientras se mantiene el botón (y hay estamina, maná o calor).
func _update_channel(delta: float) -> void:
	var a := attack
	_channel_time += delta
	var held := (_channel_button == 1 and _primary_down) or (_channel_button == 2 and _secondary_down) \
		or (_channel_button == 0 and _time < 0.5)
	if not held:
		_stop_channel()
		return
	if a.channel_stamina > 0.0 and not player.spend_stamina(a.channel_stamina * delta):
		_stop_channel()
		return
	if a.channel_mana > 0.0:
		if player.mana < a.channel_mana * delta:
			player.stamina_denied.emit()
			_stop_channel()
			return
		player.spend_mana(a.channel_mana * delta)
	if a.channel_heat > 0.0:
		heat = minf(1.0, heat + a.channel_heat * delta)
		heat_changed.emit(heat, false)
		if heat >= 1.0:
			_overheated = weapon.overheat_time
			heat_changed.emit(heat, true)
			_stop_channel()
			return
	# acelera solo (`channel_accel`) y con la velocidad de ataque (Lord of Thunder, talentos)
	var accel := (1.0 + a.channel_accel * _channel_time) * maxf(0.2, 1.0 + player.stat(&"attack_speed_pct"))
	_channel_tick -= delta * accel
	if _channel_tick <= 0.0:
		_channel_tick = a.channel_interval
		var box := player.area_hitbox if a.shape == Attack3D.Shape.AREA else player.hitbox
		box.active = false
		_strike(a, _hit_index) # el primero deja la zona (meditación)
		_hit_index += 1
		if a.fx_scene and a.fx_on_hit:
			_spawn_fx.rpc(key) # efecto continuo (rayo láser, llamas): uno corto en cada golpe
		if a.shape in [Attack3D.Shape.FRONT, Attack3D.Shape.AREA] and a.projectiles == 0 and a.damage_multiplier > 0.0 \
				and a.chain_targets == 0:
			box.active = true
	# la animación en bucle (cada vez más rápida si acelera)
	if a.clip != "" and _time >= _length / accel:
		_time = 0.0
		player.play_clip(a.clip, _speed * accel, true, _clip_start_time(a))


func _stop_channel() -> void:
	var button := _channel_button
	_channel_button = 0
	if attack == null or not attack.channel:
		return
	var release := attack.release_attack
	var release_key := key + "/rel"
	cancel()
	if release and button != 0:
		start(release, release_key)


## Golpe a todo lo que toca una línea o un cono delante.
func _pulse(a: Attack3D) -> void:
	var forward := player.forward()
	var origin := player.global_position + Vector3(0, 1.0, 0)
	var shape: Shape3D
	var center: Vector3
	if a.shape == Attack3D.Shape.LINE:
		var length := moves.reach * a.reach_scale * (1.0 + _reach_bonus()) * _bonus_size()
		var box := BoxShape3D.new()
		box.size = Vector3(moves.width, 2.0, length)
		shape = box
		center = origin + forward * (length * 0.5 + 0.3)
	else:
		var sphere := SphereShape3D.new()
		sphere.radius = a.area_radius
		shape = sphere
		center = origin
	var xform := Transform3D(Basis(Vector3.UP, player.yaw), center)
	for hurtbox in DamageZone3D.query_shape(player, shape, xform):
		if a.shape == Attack3D.Shape.CONE:
			var to := hurtbox.global_position - player.global_position
			to.y = 0.0
			if to.length() > 0.5 and rad_to_deg(forward.angle_to(to.normalized())) > a.cone_degrees * 0.5:
				continue
		hit_target(hurtbox)


## Explota a los enemigos cercanos con un estado (los que se queman, al soltar el lanzallamas).
func _detonate(a: Attack3D) -> void:
	for hurtbox in DamageZone3D.query_sphere(player, player.global_position, a.detonate_radius):
		var status := hurtbox.get_parent().get_node_or_null(^"Status") as CombatStatus3D
		if status == null:
			continue
		if a.detonate == &"burn" and not status.is_burning():
			continue
		if a.detonate != &"burn" and not status.has_mark(a.detonate):
			continue
		hit_target(hurtbox)


## Cadena de rayos (`chain_targets`): el primer enemigo es el más cercano al ratón (a `chain_reach` m de ti como
## mucho) y el rayo salta al más cercano que aún no haya tocado; cada salto hace `chain_falloff` veces el daño.
## Sin nadie a tiro, el rayo cae al suelo hacia el ratón. Sale una vez de cada mano. Se ve en todos (`_spawn_chain`).
func _chain(a: Attack3D) -> void:
	var aim := player.get_aim_target()
	var me := player.global_position
	var hand := 2 if _left_hand_next else 1
	_left_hand_next = not _left_hand_next
	var target: Hurtbox3D = null
	var best := INF
	for hurtbox in DamageZone3D.query_sphere(player, me, a.chain_reach):
		var d := Vector2(hurtbox.global_position.x - aim.x, hurtbox.global_position.z - aim.z).length()
		if d < best and hurtbox.monitorable:
			best = d
			target = hurtbox
	var points := PackedVector3Array()
	if target == null:
		var to := aim - me
		to.y = 0.0
		points.append(me + to.limit_length(a.chain_reach) + Vector3(0, 0.05, 0))
		_spawn_chain.rpc(key, points, hand)
		return
	var done: Array[Hurtbox3D] = []
	var scale := 1.0
	while target and done.size() < a.chain_targets:
		var at := body_point(target)
		done.append(target)
		points.append(at)
		var next := nearest_hurtbox(at, a.chain_range, done)
		hit_target(target, scale, done.size() == 1)
		scale *= a.chain_falloff
		target = next
	_spawn_chain.rpc(key, points, hand)


## Un golpe nuestro ha entrado (cuerpo a cuerpo, cadena o proyectil del arma): con el arma imbuida (Queen of
## Thunder) rebota a otros enemigos con una parte del daño.
func on_hit_landed(target: Hurtbox3D, hit: HitData) -> void:
	var s := player.imbue_spell
	if s == null or s.bounces <= 0 or not player.effect_active(&"imbue") or hit.amount <= 0 \
			or hit.attack_name == &"imbue" or not is_instance_valid(target):
		return
	var done: Array[Hurtbox3D] = [target]
	var points := PackedVector3Array([body_point(target)])
	for i in s.bounces:
		var next := nearest_hurtbox(points[points.size() - 1], s.bounce_range, done)
		if next == null:
			break
		var bounce := HitData.new()
		bounce.amount = maxi(1, roundi(hit.amount * s.bounce_damage_pct))
		bounce.shock = 0.3
		bounce.source = player
		bounce.attack_name = &"imbue"
		done.append(next)
		points.append(body_point(next))
		next.receive_hit(bounce)
	if points.size() > 1:
		_spawn_chain.rpc("imbue", points, 0)


## El centro del cuerpo de quien recibe (su forma de golpe).
static func body_point(hurtbox: Hurtbox3D) -> Vector3:
	var shape := hurtbox.get_node_or_null(^"Shape") as Node3D
	return shape.global_position if shape else hurtbox.global_position + Vector3(0, 1.0, 0)


## El enemigo más cercano a `from` (a `radius` m como mucho) que no esté en `skip`.
func nearest_hurtbox(from: Vector3, radius: float, skip: Array[Hurtbox3D]) -> Hurtbox3D:
	var best: Hurtbox3D = null
	var best_distance := INF
	for hurtbox in DamageZone3D.query_sphere(player, from - Vector3(0, 1.0, 0), radius):
		if skip.has(hurtbox) or not hurtbox.monitorable:
			continue
		var d := from.distance_to(body_point(hurtbox))
		if d < best_distance:
			best_distance = d
			best = hurtbox
	return best


## Los rayos de una cadena o de un rebote en todos los peers (solo visual): de la mano (`hand`: 1 derecha,
## 2 izquierda; 0 = desde el primer punto) por todos los puntos, con el contacto en cada enemigo.
@rpc("authority", "call_local", "unreliable_ordered")
func _spawn_chain(source_key: String, points: PackedVector3Array, hand: int) -> void:
	var arc_scene: PackedScene = null
	var impact_scene: PackedScene = null
	if source_key == "imbue":
		if player.imbue_spell:
			arc_scene = player.imbue_spell.bounce_arc
			impact_scene = player.imbue_spell.bounce_impact
	else:
		var a := attack_by_key(source_key)
		if a:
			arc_scene = a.chain_arc
			impact_scene = a.chain_impact
	if arc_scene == null or points.is_empty():
		return
	var path := points
	if hand > 0 and player.avatar:
		path = PackedVector3Array([player.avatar.hand(hand == 2).global_position]) + points
	var parent := player.get_parent()
	var arc := arc_scene.instantiate() as LightningArc3D
	arc.points = path
	parent.add_child(arc)
	if impact_scene:
		for i in range(1 if hand == 0 else 0, points.size()):
			BurstFX.spawn(impact_scene, parent, points[i])


## La bola de las manos (`Attack3D.hand_fx`) mientras dura el ataque, en todos los peers. Va suelta en el mundo y
## sigue a las manos (así no le afecta la escala de los huesos).
func _update_hand_fx(a: Attack3D) -> void:
	var want: PackedScene = a.hand_fx if a else null
	if want != _hand_scene:
		for node in _hand_nodes:
			if is_instance_valid(node):
				if node is MagicSprite3D:
					(node as MagicSprite3D).stop()
				else:
					node.queue_free()
		_hand_nodes.clear()
		_hand_scene = want
		if want and player.avatar:
			for i in 2:
				var node := want.instantiate() as Node3D
				node.top_level = true
				player.add_child(node)
				_hand_nodes.append(node)
	for i in _hand_nodes.size():
		if is_instance_valid(_hand_nodes[i]):
			_hand_nodes[i].global_position = player.avatar.hand(i == 1).global_position


## Aplica el ataque en curso a un objetivo (lo llama la zona de golpe o una consulta). `scale` multiplica el daño
## (saltos de la cadena); sin `juice`, sin parón ni temblor (los saltos de una cadena).
func hit_target(target: Hurtbox3D, scale: float = 1.0, juice: bool = true) -> void:
	if attack == null or weapon == null:
		return
	var a := attack
	var w := moves
	var crit_mult := w.crit_multiplier
	if w.crit_multiplier_max > crit_mult:
		crit_mult = randf_range(crit_mult, w.crit_multiplier_max)
	var damage := w.base_damage * (1.0 + player.stat(&"damage_pct"))
	var crit_chance := w.crit_chance
	var spell_data := player.spell_by_key(key) if key.begins_with("spell") else null
	if spell_data: # hechizos con forma (Voltaje): su daño, no el del arma
		damage = spell_data.base_damage * (1.0 + player.stat(&"spell_damage_pct"))
		crit_chance = spell_data.crit_chance
		crit_mult = spell_data.crit_multiplier
	var hit := HitData.roll(damage, a.damage_multiplier * _bonus * scale,
		crit_chance + player.stat(&"crit_chance") + a.crit_bonus, crit_mult).apply_attack(a)
	var status := target.get_parent().get_node_or_null(^"Status") as CombatStatus3D
	if a.crit_on_mark != &"" and status and status.has_mark(a.crit_on_mark):
		if not hit.is_crit:
			hit.is_crit = true
			hit.amount = roundi(hit.amount * crit_mult)
		hit.consume_mark = a.crit_on_mark
	if a.teleport == Attack3D.Teleport.BEHIND_MARKED and a.needs_mark != &"":
		hit.consume_mark = a.needs_mark
	if a.pull_to != 0.0:
		hit.pull_to = player.global_position + player.forward() * a.pull_to
	var push := target.global_position - player.global_position
	hit.knockback = Vector2(push.x, push.z).normalized() * w.knockback * a.knockback_multiplier \
		* (1.0 + player.stat(&"knockback_pct"))
	# serpiente: cuantos más golpes seguidos, más probable lanzar al aire y repetir el golpe
	var repeat := false
	if w.proc_per_hit > 0.0:
		_proc_stacks += 1
		var chance := minf(_proc_stacks * w.proc_per_hit, w.proc_max)
		if randf() < chance:
			hit.launch = maxf(hit.launch, 7.0)
		repeat = randf() < chance
	hit.source = player
	hit.attack_name = StringName(key)
	target.receive_hit(hit)
	if repeat:
		target.receive_hit(hit)
	player.register_hit(hit.is_crit)
	on_hit_landed(target, hit)
	if a.lifesteal > 0.0:
		player.heal(hit.amount * a.lifesteal)
	if w.resist_per_cc > 0.0 and (a.launch > 0.0 or a.stun > 0.0 or a.slam):
		_resist_stacks += 1
		_resist_timer = w.resist_time
	if not juice:
		return
	var strong := hit.is_crit or _bonus > 1.3 or a.shape == Attack3D.Shape.AREA
	Events.hitstop_requested.emit(0.06 if strong else 0.035)
	Events.camera_shake_requested.emit(0.25 if strong else 0.12, 0.12)
	if strong:
		Events.camera_punch_requested.emit(0.03)


## Ha aterrizado (Player3D). Devuelve true si el ataque se encarga (golpe al caer).
func on_landed() -> bool:
	if not (_leaping or _plunging):
		return false
	_leaping = false
	_plunging = false
	player.velocity.x = 0.0
	player.velocity.z = 0.0
	var land := attack.land_attack if attack else null
	if land:
		start(land, key + "/land")
	else:
		cancel()
	return true


func _on_projectile_finished(at: Vector3) -> void:
	if not _waiting_projectile or attack == null:
		return
	_waiting_projectile = false
	var land := attack.land_attack
	var land_key := key + "/land"
	player.teleport_to(Vector3(at.x, player.global_position.y, at.z))
	cancel()
	if land:
		start(land, land_key)


func cancel() -> void:
	if attack and attack.channel and _channel_button != 0:
		_channel_button = 0
	if attack and attack.channel and player:
		player.net_move = "" # las copias no saben cuánto dura: se lo decimos
	attack = null
	_queued = false
	_queued_alt = false
	_leaping = false
	_plunging = false
	_waiting_projectile = false
	_dash_left = 0.0
	if player:
		player.hitbox.active = false
		player.area_hitbox.active = false
		_apply_pose(null, 0.0)


# --- Guardia y grito (espadón) ------------------------------------------------------

func _start_guard(from: Weapon3DData) -> void:
	_guarding = true
	_guard_moves = from
	cancel_charge()
	player.play_clip(from.guard.clip, from.guard.speed, true, _clip_start_time(from.guard))


func _tick_guard(delta: float) -> void:
	player.face(player.get_aim_target(), delta)
	if not player.spend_stamina(_guard_moves.guard_stamina * delta, false):
		_guarding = false # sin estamina se baja la guardia


## Sale de la guardia con un barrido: más fuerte, más lejos y más grande con más furia.
func _release_guard() -> void:
	_guarding = false
	var g := _guard_moves
	var full := fury >= 1.0 and g.guard_full_release != null
	var a := g.guard_full_release if full else g.guard_release
	if a == null:
		return
	var power := 1.0 + fury * 1.5
	fury = 0.0
	fury_changed.emit(fury)
	var slot := "full_release" if full else "release"
	start(a, "S:" + slot if g == shield_moves else _k(slot), power)


func _start_shout() -> void:
	_shout_full = fury >= 1.0
	_shout = _guard_moves.shout_time * maxf(fury, 0.25)
	fury = 0.0
	fury_changed.emit(fury)
	start(_guard_moves.guard_shout, _k("shout"))


## Con el grito no hay pausa antes de los golpes (armas pesadas).
func shouting() -> bool:
	return _shout > 0.0


## Daño recibido: guardia (y furia), resistencias del toro y grito. Devuelve el daño que se queda.
func modify_incoming(hit: HitData) -> int:
	var amount := float(hit.amount)
	if _guarding:
		amount *= 1.0 - _guard_moves.guard_reduction
		var front := player.forward()
		_juice.rpc(Juice.BLOCK, player.global_position + front * 0.7 + Vector3(0, 1.1, 0), atan2(front.x, front.z), 1.0)
		if _guard_moves.fury_per_damage > 0.0:
			fury = minf(1.0, fury + hit.amount * _guard_moves.fury_per_damage)
			fury_changed.emit(fury)
	if _resist_stacks > 0 and moves:
		amount *= 1.0 - minf(_resist_stacks * moves.resist_per_cc, moves.resist_max)
	if _shout > 0.0 and _shout_full:
		if hit.attack_name == &"projectile":
			return 0
		amount *= 0.5
	if attack and attack.channel and _channel_button == 1:
		_stop_channel() # las ráfagas acaban al recibir un golpe
	return roundi(amount)


func _on_mob_died(mob: Node3D) -> void:
	if player and player.global_position.distance_to(mob.global_position) < 10.0:
		_kill_nearby.rpc_id(player.get_multiplayer_authority())


@rpc("authority", "call_local", "reliable")
func _kill_nearby() -> void:
	if _shout > 0.0:
		player.heal(player.max_health * shout_heal)


# --- Giros y volteretas (procedurales, se suman a la animación) -----------------------------

func _apply_pose(a: Attack3D, t: float) -> void:
	var avatar := player.avatar
	if avatar == null:
		return
	if not _avatar_base_set:
		_avatar_base = avatar.transform
		_avatar_base_set = true
	if a == null or (a.spin_turns == 0.0 and a.flip_turns == 0.0):
		if avatar.transform != _avatar_base:
			avatar.transform = _avatar_base
		return
	var p := clampf(t, 0.0, 1.0) if a.channel else smoothstep(0.0, 1.0, clampf(t, 0.0, 1.0))
	var basis := Basis(Vector3.UP, a.spin_turns * TAU * p) * Basis(Vector3.RIGHT, a.flip_turns * TAU * p)
	var pivot := Vector3(0, 0.9, 0)
	avatar.transform = Transform3D(basis, pivot - basis * pivot) * _avatar_base


## Las copias remotas: `net_move` dice qué ataque hace el dueño y aquí se reproducen sus giros.
func on_net_move(value: String) -> void:
	var parts := value.split("#")
	_remote_attack = attack_by_key(parts[0]) if parts.size() > 0 and parts[0] != "" else null
	_remote_time = 0.0
	var speed := float(parts[2]) if parts.size() > 2 else 1.0
	_remote_length = (_clip_len(_remote_attack) / maxf(speed, 0.01)) if _remote_attack and _remote_attack.clip != "" else 0.3
	if _remote_attack:
		_remote_length += _remote_attack.windup


func _update_remote_pose(delta: float) -> void:
	if _remote_attack == null:
		return
	_remote_time += delta
	var windup := _remote_attack.windup
	_apply_pose(_remote_attack, (_remote_time - windup) / maxf(_remote_length - windup, 0.01))
	if _remote_time >= _remote_length and not _remote_attack.channel: # el canalizado dura hasta que acaba
		_remote_attack = null
		_apply_pose(null, 0.0)


# --- Claves de red ----------------------------------------------------------------

## Busca el ataque por su clave ("0:combo2", "1:alt", "0:seq1", "spell0", ".../land", ".../rel").
func attack_by_key(attack_key: String) -> Attack3D:
	var parts := attack_key.split("/")
	var a: Attack3D = null
	var head := parts[0]
	if head.begins_with("spell"):
		var s := player.spell_by_key(head)
		a = s.cast if s else null
	elif head == "buff" or head == "imbue":
		var s := player.effect_spell(StringName(head))
		a = s.cast if s else null
	elif weapon:
		var sets := weapon.movesets()
		var ms := head.get_slice(":", 0).to_int()
		var slot := head.get_slice(":", 1)
		var m: Weapon3DData = sets[ms] if ms >= 0 and ms < sets.size() else weapon
		if head.begins_with("S:") and shield_moves:
			m = shield_moves
		match slot:
			"heavy": a = m.heavy
			"alt": a = m.alt
			"alt_hold": a = m.alt_hold
			"alt_air": a = m.alt_air
			"air": a = m.air
			"counter": a = m.alt_counter
			"recast": a = m.alt_recast
			"nth": a = m.nth_attack
			"guard": a = m.guard
			"release": a = m.guard_release
			"full_release": a = m.guard_full_release
			"shout": a = m.guard_shout
			_:
				var i := slot.lstrip("abcdefghijklmnopqrstuvwxyz_").to_int()
				if slot.begins_with("combo") and i < m.combo.size():
					a = m.combo[i]
				elif slot.begins_with("altc") and i < m.alt_combo.size():
					a = m.alt_combo[i]
				elif slot.begins_with("seq") and i < weapon.sequences.size():
					a = weapon.sequences[i].finisher
	for i in range(1, parts.size()):
		if a == null:
			break
		a = a.land_attack if parts[i] == "land" else a.release_attack
	return a


## Crea los proyectiles en todos los peers; solo la copia del dueño hace daño.
@rpc("authority", "call_local", "reliable")
func _fire(attack_key: String, origin: Vector3, fire_yaw: float, bonus: float, target: Vector3) -> void:
	var a := attack_by_key(attack_key)
	if a == null:
		return
	var is_spell := attack_key.begins_with("spell")
	var spell_data := player.spell_by_key(attack_key) if is_spell else null
	var m := _moves_of(attack_key)
	var scene := a.projectile_scene if a.projectile_scene else (m.projectile_scene if m else null)
	if scene == null:
		return
	var base := spell_data.base_damage if is_spell else m.base_damage
	base *= 1.0 + player.stat(&"spell_damage_pct" if is_spell else &"damage_pct")
	# a quién va cada proyectil: al ratón, o uno a cada enemigo marcado
	var yaws: Array[float] = []
	if a.needs_mark != &"" and not is_spell:
		for node in player.get_tree().get_nodes_in_group(StringName("mark_" + a.needs_mark)):
			var to := (node as Node3D).global_position - origin
			if Vector2(to.x, to.z).length() < 16.0:
				yaws.append(atan2(to.x, to.z))
		if yaws.is_empty():
			return
	# Disparando desde el aire, los proyectiles bajan hacia el objetivo (a la altura del pecho).
	var flat_distance := Vector2(target.x - origin.x, target.z - origin.z).length()
	var drop := origin.y - (target.y + 1.0)
	var pitch := atan2(drop, maxf(flat_distance, 2.0)) if drop > 0.8 else 0.0
	var count := a.projectiles if yaws.is_empty() else yaws.size()
	if not is_spell and not a.channel and muzzle_fx:
		BurstFX.spawn(muzzle_fx, player.get_parent(), origin, Vector3(sin(fire_yaw), 0, cos(fire_yaw)),
			clampf(a.projectile_scale, 0.7, 1.6))
	var first := true
	for i in count:
		var spread := 0.0 if count == 1 else deg_to_rad(lerpf(-0.5, 0.5, float(i) / float(count - 1)) * a.spread_degrees)
		var projectile := scene.instantiate() as Projectile3D
		var yaw_i := fire_yaw + spread if yaws.is_empty() else yaws[i]
		projectile.direction = Vector3(sin(yaw_i) * cos(pitch), -sin(pitch), cos(yaw_i) * cos(pitch))
		if a.shoot_up:
			projectile.direction = Vector3(sin(yaw_i) * 0.15, 1.0, cos(yaw_i) * 0.15).normalized()
		projectile.speed = (spell_data.projectile_speed if is_spell else m.projectile_speed) * a.projectile_speed_scale
		projectile.damage = base * a.damage_multiplier * bonus
		projectile.crit_chance = (spell_data.crit_chance if is_spell else m.crit_chance) + player.stat(&"crit_chance") + a.crit_bonus
		projectile.crit_multiplier = spell_data.crit_multiplier if is_spell else m.crit_multiplier
		projectile.crit_multiplier_max = 0.0 if is_spell else m.crit_multiplier_max
		projectile.attack = a
		projectile.shooter = player
		projectile.visual_only = not player.is_local()
		if is_spell:
			var flat := Vector2(target.x - origin.x, target.z - origin.z).length()
			projectile.max_distance = clampf(flat, 1.5, spell_data.max_range)
		elif a.projectile_range > 0.0:
			projectile.max_distance = a.projectile_range
		projectile.scale = Vector3.ONE * a.projectile_scale
		player.get_parent().add_child(projectile)
		projectile.global_position = origin
		if first and player.is_local() and a.teleport == Attack3D.Teleport.PROJECTILE:
			projectile.finished.connect(_on_projectile_finished)
		first = false


## El conjunto de ataques al que pertenece una clave.
func _moves_of(attack_key: String) -> Weapon3DData:
	if weapon == null:
		return null
	if attack_key.begins_with("S:"):
		return weapon # el golpe de escudo usa el daño del arma
	var sets := weapon.movesets()
	var ms := attack_key.get_slice(":", 0).to_int()
	return sets[ms] if ms >= 0 and ms < sets.size() else weapon


## Golpe al suelo: áreas quietas, caídas en picado, aterrizajes y estampar.
func _is_slam(a: Attack3D) -> bool:
	if a.damage_multiplier <= 0.0 or a.projectiles > 0 or a.channel:
		return false
	return key.ends_with("/land") or a.plunge or a.slam \
		or (a.shape == Attack3D.Shape.AREA and absf(a.spin_turns) < 0.5 and a.dash_distance <= 0.0)


## Estela del arma y fantasmas según el ataque en curso (en todos los peers). `t` = avance del ataque (0..1;
## negativo = aún cogiendo impulso).
func _update_juice(a: Attack3D, t: float, bonus: float) -> void:
	_update_hand_fx(a)
	var trail_on := false
	if a and weapon and moves and moves.trail_color.a > 0.0 and a.projectiles == 0 and a.damage_multiplier > 0.0 \
			and a.shape != Attack3D.Shape.LINE and t >= 0.0:
		trail_on = a.channel or (t >= a.hit_time - trail_lead and t <= a.hit_time + a.hit_window + 0.12)
	if trail_on:
		var c := moves.trail_color
		var imbued := player.trail_override()
		if imbued.a > 0.0:
			c = imbued
		if bonus > 1.3:
			c = Color(c.lightened(0.25), 1.0)
		var mat := player.trail_material_override()
		player.trail_main.emit(c, mat)
		player.trail_off.emit(c, mat)
	else:
		player.trail_main.stop()
		player.trail_off.stop()
	if a and t >= 0.0 and t <= 1.0 and (a.dash_distance > 0.0 or a.invulnerable or a.leap != Attack3D.Leap.NONE \
			or absf(a.spin_turns) >= 1.0 or absf(a.flip_turns) >= 0.5 or a.hop > 4.0):
		player.ghosts.burst(0.06)


## Efectos sueltos del combate en todos los peers.
@rpc("authority", "call_local", "unreliable")
func _juice(kind: int, at: Vector3, yaw_dir: float, power: float) -> void:
	var parent := player.get_parent()
	match kind:
		Juice.SLAM:
			BurstFX.spawn(slam_fx, parent, at + Vector3(0, 0.05, 0), Vector3.ZERO, power)
		Juice.BLOCK:
			BurstFX.spawn(block_fx, parent, at, Vector3(sin(yaw_dir), 0.2, cos(yaw_dir)))
		Juice.CHARGE_FULL:
			BurstFX.spawn(charge_full_fx, parent, at)


## Efecto del ataque en todos los peers (solo visual).
@rpc("authority", "call_local", "reliable")
func _spawn_fx(attack_key: String) -> void:
	var a := attack_by_key(attack_key)
	if a == null or a.fx_scene == null:
		return
	var fx := a.fx_scene.instantiate() as Node3D
	if a.fx_attached:
		player.avatar_holder.add_child(fx) # gira con el personaje (rayos, auras)
	else:
		player.get_parent().add_child(fx)
		fx.global_position = player.global_position


## Zona del ataque en todos los peers; solo la copia del dueño hace daño.
@rpc("authority", "call_local", "reliable")
func _spawn_zone(attack_key: String, at: Vector3) -> void:
	var a := attack_by_key(attack_key)
	if a == null or a.zone_scene == null:
		return
	var zone := a.zone_scene.instantiate() as DamageZone3D
	var m := _moves_of(attack_key)
	var spell_data := player.spell_by_key(attack_key.get_slice("/", 0)) if attack_key.begins_with("spell") else null
	zone.damage = (m.base_damage if m else 10.0) * (1.0 + player.stat(&"damage_pct"))
	zone.crit_chance = (m.crit_chance if m else 0.1) + player.stat(&"crit_chance")
	zone.crit_multiplier = m.crit_multiplier if m else 2.0
	if spell_data: # Wang: su daño, no el del arma
		zone.damage = spell_data.base_damage * (1.0 + player.stat(&"spell_damage_pct"))
		zone.crit_chance = spell_data.crit_chance + player.stat(&"crit_chance")
		zone.crit_multiplier = spell_data.crit_multiplier
	zone.shooter = player
	zone.visual_only = not player.is_local()
	player.get_parent().add_child(zone)
	zone.global_position = at
	# un sitio marcado al que volver (espada de estilo)
	if player.is_local() and m and m.alt_recast and m.alt_recast.teleport == Attack3D.Teleport.ZONE_MARK and a == m.alt:
		_zone_mark = at
		_zone_mark_time = zone.duration
