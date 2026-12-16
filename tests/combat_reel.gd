extends Node
## Bobina de combate: hace todos los ataques de cada arma (y sus posturas) contra los muñecos, uno tras otro, para
## grabarlos con Movie Maker y verlos en el Combat Lab. Apunta en un JSON en qué fotograma empieza y acaba cada uno.
## Uso (con pantalla; en la nube con xvfb-run):
##   godot --path . --fixed-fps 30 --write-movie /tmp/reel.avi res://tests/combat_reel.tscn -- \
##     --out=/tmp/reel [--weapon=espada_madera] [--zoom=10] [--shots]
##   --shots: además guarda una captura a mitad de cada ataque (para revisar sin vídeo).

var _out := "user://combat_reel"
var _only := ""
var _zoom := 9.5
var _shots := false
var _scene: Game3D
var _player: Player3D
var _dummy: TrainingDummy3D
var _clips: Array[Dictionary] = []
var _weapon_id := ""
var _stance_name := ""
var _start_frame := 0
var _clip_label := ""
var _clip_slot := ""
var _focus: Node3D


func _process(_delta: float) -> void:
	if _focus and _player and _dummy:
		var p := _player.get_global_transform_interpolated().origin
		_focus.global_position = p.lerp(_dummy.global_position, clampf(p.distance_to(_dummy.global_position) / 12.0, 0.0, 0.45))


func _ready() -> void:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--out="):
			_out = arg.trim_prefix("--out=")
		elif arg.begins_with("--weapon="):
			_only = arg.trim_prefix("--weapon=")
		elif arg.begins_with("--zoom="):
			_zoom = float(arg.trim_prefix("--zoom="))
		elif arg == "--shots":
			_shots = true
	DirAccess.make_dir_recursive_absolute(_out)
	_run.call_deferred()


func _run() -> void:
	_scene = (load("res://src/world/game_3d.tscn") as PackedScene).instantiate() as Game3D
	add_child(_scene)
	await _wait(0.6)
	(_scene.find_child("MobDirector", true, false) as MobDirector).enabled = false
	var hud := _scene.find_child("HUD", false, false) as CanvasItem
	if hud:
		hud.visible = false
	var cycle := _scene.find_child("DayNight", true, false)
	if cycle and cycle.has_method("set_hour"):
		cycle.call("set_hour", 11.0)
	var camera := _scene.find_child("Camera", true, false)
	camera.set(&"size", _zoom)
	camera.set(&"_zoom", _zoom)
	camera.set(&"mouse_lead", 0.0)
	_player = _scene.players.get_node("1") as Player3D
	_dummy = _scene.dummies.get_node("Dummy1") as TrainingDummy3D
	# la cámara mira entre el jugador y el muñeco (con armas a distancia se ven los dos)
	_focus = Node3D.new()
	_scene.add_child(_focus)
	camera.set(&"target", _focus)
	_player.max_health = 99999.0
	_player.health = 99999.0
	_equip_test_gear()
	var weapons: Array[Weapon3DData] = [_player.starting_main_hand]
	for item in _player.starting_bag + _player.test_bag:
		if item is Weapon3DData:
			weapons.append(item)
	weapons.append(_player.unarmed)
	for w in weapons:
		if _only != "" and w.id != _only:
			continue
		await _record_weapon(w)
	var file := FileAccess.open(_out.path_join("clips.json"), FileAccess.WRITE)
	file.store_string(JSON.stringify(_clips, "\t"))
	file.close()
	print("REEL OK: %d ataques" % _clips.size())
	get_tree().quit()


func _record_weapon(w: Weapon3DData) -> void:
	_player.equip_weapon_item(null if w == _player.unarmed else w)
	await _wait(0.3)
	_weapon_id = w.id
	var combat := _player.combat
	print(w.display_name)
	if w.stances.is_empty():
		_stance_name = ""
		await _record_moves(w)
	else:
		for s in w.stances.size():
			combat._stance_cooldown = 0.0
			combat.set_stance(s)
			_stance_name = combat.moves.display_name
			await _record_moves(combat.moves)
		combat._stance_cooldown = 0.0
		combat.set_stance(0)
		_stance_name = ""
	for i in w.sequences.size():
		await _record_sequence(w, i)
	if w.allows_shield and _player.equipment.has(&"off_hand"):
		_stance_name = "Con escudo"
		await _record_guard("escudo", "Escudo: guardia (clic der.) y golpe (clic izq.)", combat.shield_moves)
		# y el clic derecho del arma sin escudo
		var off: Dictionary = _player.equipment[&"off_hand"]
		_player.unequip(&"off_hand")
		await _wait(0.2)
		_stance_name = "Sin escudo"
		await _record_right(combat.moves, combat.moves.reach * 0.5 + 0.7)
		_player.equipment[&"off_hand"] = off
		_player.inventory.erase(off)
		_player._sync_hands()
		_stance_name = ""


# --- Un ataque ---------------------------------------------------------------------------------

func _begin(slot: String, label: String) -> void:
	_clip_slot = slot
	_clip_label = label
	_start_frame = Engine.get_frames_drawn()


func _end() -> void:
	_clips.append({
		"weapon": _weapon_id, "stance": _stance_name, "slot": _clip_slot, "label": _clip_label,
		"start": _start_frame, "end": Engine.get_frames_drawn(),
	})
	print("  ", _clip_label, " [", _start_frame, "-", Engine.get_frames_drawn(), "]")


func _shot() -> void:
	if not _shots:
		return
	await RenderingServer.frame_post_draw
	var name := "%s_%s_%s" % [_weapon_id, _stance_name.to_snake_case(), _clip_slot]
	get_viewport().get_texture().get_image().save_png(_out.path_join(name.validate_filename() + ".png"))


func _tap(left := true) -> void:
	if left:
		_player.primary_down()
		await _wait(0.04)
		_player.primary_up()
	else:
		_player.secondary_down()
		await _wait(0.04)
		_player.secondary_up()


## Espera a que acabe lo que esté haciendo (con tope) y un respiro.
func _settle(limit := 3.0) -> void:
	var waited := 0.0
	while (_player.is_attacking() or not _player.is_on_floor()) and waited < limit:
		await _wait(0.05)
		waited += 0.05
	await _wait(0.35)


func _place(distance: float, side := 0.0) -> void:
	_player._cancel_attack()
	_player._cancel_charge()
	_player.global_position = _dummy.global_position + Vector3(side, 0, distance)
	_player.velocity = Vector3.ZERO
	_player.aim_target_override = _dummy.global_position
	_player.reset_physics_interpolation()
	_player.ghosts.reset()
	_player.stamina = _player.max_stamina
	_player.mana = _player.max_mana
	_player.combat._alt_cooldown = 0.0
	_player.combat.heat = 0.0
	_player.combat._overheated = 0.0
	await _wait(0.45)


# --- Lo que hace cada conjunto de ataques -----------------------------------------------------------

func _record_moves(m: Weapon3DData) -> void:
	var combat := _player.combat
	var ranged := _player.current_weapon.kind != Weapon3DData.Kind.MELEE
	var near := 5.5 if ranged else m.reach * 0.5 + 0.7
	# combo entero
	if not m.combo.is_empty():
		await _place(near)
		_begin("combo", "Combo: clic izq. x%d" % m.combo.size())
		for i in m.combo.size():
			await _tap()
			await _wait(0.12)
			var waited := 0.0
			while _player.is_attacking() and waited < 1.2 and i < m.combo.size() - 1:
				if combat._time / maxf(combat._length, 0.01) > 0.5:
					break
				await _wait(0.03)
				waited += 0.03
			if i == m.combo.size() / 2:
				await _shot()
		await _settle()
		_end()
	# mantener
	match m.hold_mode:
		Weapon3DData.HoldMode.CHARGE when m.heavy:
			await _place(2.0 if m.heavy.shape == Attack3D.Shape.AREA else near)
			_begin("heavy", "Mantener clic izq.: carga y suelta")
			_player.primary_down()
			await _wait(m.max_charge_time + 0.25)
			_player.primary_up()
			await _wait(0.3)
			await _shot()
			await _settle()
			_end()
		Weapon3DData.HoldMode.REPEAT, Weapon3DData.HoldMode.SPRINT, Weapon3DData.HoldMode.CHANNEL:
			var close := ranged and m.hold_mode == Weapon3DData.HoldMode.CHANNEL and m.heavy \
				and m.heavy.projectiles > 0 and m.heavy.projectile_range < 7.0
			await _place(2.5 if close else (near + (3.0 if m.hold_mode == Weapon3DData.HoldMode.SPRINT else 0.0)))
			var what: String = {Weapon3DData.HoldMode.REPEAT: "ráfaga", Weapon3DData.HoldMode.SPRINT: "carrerilla",
				Weapon3DData.HoldMode.CHANNEL: "canalizar"}[m.hold_mode]
			_begin("hold", "Mantener clic izq.: " + what)
			_player.primary_down()
			await _wait(0.9)
			await _shot()
			await _wait(0.8)
			_player.primary_up()
			await _settle()
			_end()
	if m.nth_attack and m.nth_every > 0:
		await _place(near)
		_begin("nth", "Cada %d clics: ataque especial" % m.nth_every)
		for i in m.nth_every:
			await _tap()
			await _wait(0.25)
		await _shot()
		await _settle()
		_end()
	await _record_right(m, near)
	if m.air:
		await _place(1.8 if not ranged else 5.5)
		_begin("air", "En el aire: salto + clic izq.")
		_player.jump()
		await _wait(0.3)
		await _tap()
		await _wait(0.2)
		await _shot()
		await _settle()
		_end()
	if m.alt_air:
		await _place(1.8 if not ranged else 5.5)
		_begin("alt_air", "En el aire: salto + clic der.")
		_player.jump()
		await _wait(0.3)
		await _tap(false)
		await _wait(0.2)
		await _shot()
		await _settle()
		_end()


func _record_right(m: Weapon3DData, near: float) -> void:
	var combat := _player.combat
	if combat._shield_active():
		return # lo enseña el escudo al final
	if m.guard:
		await _record_guard("guard", "Guardia (clic der.) y salida (clic izq.)", m)
		if m.guard_shout:
			await _place(near)
			_begin("shout", "Guardia + clic der.: grito")
			_player.secondary_down()
			await _wait(0.5)
			combat.fury = 1.0
			_player.secondary_up()
			await _tap(false)
			await _wait(0.4)
			await _shot()
			await _settle()
			_end()
		return
	if m.alt_counter:
		await _place(near)
		_begin("counter", "Clic izq. y enseguida clic der.: contraataque")
		await _tap()
		await _wait(0.08)
		await _tap(false)
		await _wait(0.35)
		await _shot()
		await _settle()
		_end()
	var alt := m.alt if m.alt else (m.alt_combo[0] if not m.alt_combo.is_empty() else null)
	if alt:
		var alt_near := 2.0 if alt.shape == Attack3D.Shape.AREA or (alt.zone_scene and alt.zone_at == Attack3D.ZoneAt.SELF) \
			else (4.0 if alt.leap == Attack3D.Leap.BACKWARD else (near if alt.projectiles > 0 or alt.zone_scene \
			else m.reach * 0.5 + 0.7))
		await _place(alt_near)
		var count := maxi(m.alt_combo.size(), 1)
		_begin("alt", "Clic der." + (" x%d" % count if count > 1 else ""))
		for i in count:
			await _tap(false)
			await _wait(0.12)
			var waited := 0.0
			while _player.is_attacking() and waited < 1.2 and i < count - 1:
				if combat._time / maxf(combat._length, 0.01) > 0.5:
					break
				await _wait(0.03)
				waited += 0.03
		await _wait(0.25)
		await _shot()
		await _settle()
		if m.alt_recast:
			if m.alt_recast.teleport == Attack3D.Teleport.ZONE_MARK:
				_player.global_position += Vector3(5, 0, 0)
				_player.reset_physics_interpolation()
				_player.ghosts.reset()
				await _wait(0.3)
			await _tap(false)
			_clip_label += " y segundo clic der."
			await _wait(0.3)
			await _settle()
		_end()
	if m.alt_hold:
		var channel := m.alt_hold.channel
		await _place(2.0 if channel else 6.0)
		_begin("alt_hold", "Mantener clic der.")
		_player.secondary_down()
		await _wait(1.2 if channel else 0.6)
		_player.secondary_up()
		await _wait(0.3)
		await _shot()
		await _settle()
		_end()


func _record_guard(slot: String, label: String, _g: Weapon3DData) -> void:
	await _place(_player.current_weapon.reach * 0.5 + 0.7)
	_begin(slot, label)
	_player.secondary_down()
	await _wait(0.35)
	# un golpe a la guardia (para ver la parada)
	var hit := HitData.new()
	hit.amount = 10
	_player.combat.modify_incoming(hit)
	await _wait(0.35)
	_player.secondary_up()
	await _tap()
	await _wait(0.3)
	await _shot()
	await _settle()
	_end()
	_player.combat.fury = 0.0


func _record_sequence(w: Weapon3DData, index: int) -> void:
	var seq := w.sequences[index]
	var combat := _player.combat
	await _place(w.reach * 0.5 + 0.7)
	_stance_name = "Secuencias"
	var keys := PackedStringArray()
	for n in seq.inputs:
		keys.append(str(n))
	_begin("seq%d" % index, "%s (%s)" % [seq.display_name, "-".join(keys)])
	for stance_number in seq.inputs:
		combat._stance_cooldown = 0.0
		combat.set_stance(stance_number - 1)
		await _tap()
		var waited := 0.0
		while _player.is_attacking() and not combat.key.contains("seq") and waited < 2.0:
			await _wait(0.05)
			waited += 0.05
	await _wait(0.3)
	await _shot()
	await _settle()
	_end()
	combat._stance_cooldown = 0.0
	combat.set_stance(0)
	_stance_name = ""


func _wait(seconds: float) -> void:
	await get_tree().create_timer(seconds, true, false, true).timeout


## Las armas de prueba (F7) y el escudo en la mano izquierda, como empezaba antes el jugador.
func _equip_test_gear() -> void:
	_player.mastery.unlock_all = true # todos los golpes de cada arma, sin subir la maestría
	_player.give_test_bag()
	for i in _player.inventory.size():
		var entry: Dictionary = _player.inventory[i]
		if entry.item is EquipmentData and (entry.item as EquipmentData).slot == EquipmentData.Slot.OFF_HAND:
			_player.equip_from_bag(i)
			break
