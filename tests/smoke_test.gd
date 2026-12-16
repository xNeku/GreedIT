extends Node
## Test de humo del juego.
## - Aparece el jugador (personaje base con cuerpo, ojos, pelo y barba) y la cámara isométrica lo sigue.
## - Se mueve con WASD relativo a la cámara, salta hacia donde corre (esquivando golpes en lo alto) y esquiva.
## - Cada arma (la equipada, las de la bolsa y los puños sin arma) hace daño al muñeco con todos sus ataques:
##   clic, mantener (carga o ráfaga), clic derecho, mantener clic derecho (salto aplastante) y en el aire.
## - Bola de fuego con maná.
## - El HUD: orbes de vida y maná, estamina (la esquiva la gasta), combo (racha de golpes) y tubo de experiencia.
## - Panel del personaje (C): equipo, bolsa y equiparse desde la bolsa. Árbol de Legado (T): aprender un talento sube
##   las estadísticas.
## - Botín y experiencia: matar un bicho da experiencia; un objeto cae al suelo, se ve su nombre y se recoge pasando
##   por encima; al llenar la barra se sube de nivel (con un punto de Legado).
##
## Uso:   godot --headless --path . res://tests/smoke_test.tscn
## Con capturas (necesita render, no --headless):
##        godot --path . res://tests/smoke_test.tscn -- --shots=/ruta/carpeta

var _failures: Array[String] = []
var _shots_dir := ""
var _scene: Game3D
var _player: Player3D
var _dummy: TrainingDummy3D


func _ready() -> void:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--shots="):
			_shots_dir = arg.trim_prefix("--shots=")
	_run.call_deferred()


func _run() -> void:
	_scene = (load("res://src/world/game_3d.tscn") as PackedScene).instantiate() as Game3D
	add_child(_scene)
	await _wait(0.5)
	_player = _scene.players.get_node_or_null("1") as Player3D
	_dummy = _scene.dummies.get_node("Dummy1") as TrainingDummy3D
	if _player == null or _player.avatar == null:
		_fail("no aparece el jugador 3D")
		return _finish()
	print("jugador: %s con %s" % [_player.avatar.name, _player.current_weapon.display_name])
	for slot: EquipmentData.Slot in [EquipmentData.Slot.BODY, EquipmentData.Slot.FACE, EquipmentData.Slot.HAIR]:
		if _player.avatar.equipped(slot) == null:
			_fail("el personaje no lleva su %s" % EquipmentData.Slot.keys()[slot])
	await _shot("00_overview")

	await _test_movement()
	await _test_mastery()
	_equip_test_gear()
	var weapons: Array[Weapon3DData] = [_player.starting_main_hand]
	for item in _player.starting_bag + _player.test_bag:
		if item is Weapon3DData:
			weapons.append(item)
	weapons.append(null)
	for i in weapons.size():
		await _test_weapon(i, weapons[i])
	await _test_hud()
	await _test_fireball()
	await _test_effects()
	await _test_menu()
	await _test_mobs()
	await _test_loot()
	await _test_chop()
	_finish()


func _test_movement() -> void:
	# Con la cámara isométrica (girada 45°), "derecha" en el teclado = derecha en pantalla.
	var cam := _player.get_viewport().get_camera_3d() as FollowCamera3D
	var start := _player.global_position
	_player.move_input_override = Vector2(1, 0)
	await _wait(0.5)
	_player.move_input_override = null
	await _wait(0.2)
	var moved := _player.global_position - start
	var screen_right := Vector3(cam.global_basis.x.x, 0, cam.global_basis.x.z).normalized()
	if moved.length() < 1.5 or moved.normalized().dot(screen_right) < 0.9:
		_fail("el movimiento no va hacia la derecha de la pantalla (%s)" % moved)
	# Salto estilo Conquer: hacia donde corres, con aterrizaje.
	start = _player.global_position
	_player.move_input_override = Vector2(0, -1)
	await _wait(0.1)
	_player.jump()
	await _wait(0.25)
	if _player.global_position.y < 0.8:
		_fail("el salto no eleva al jugador (y = %.2f)" % _player.global_position.y)
	if not _player.is_invulnerable():
		_fail("en lo alto del salto deberías esquivar los golpes")
	_player.move_input_override = null
	await _wait(1.0)
	if not _player.is_on_floor():
		_fail("el jugador no vuelve al suelo tras saltar")
	if (_player.global_position - start).length() < 3.0:
		_fail("el salto no avanza hacia donde corres")
	var before := _player.global_position
	_player.dodge()
	await _wait(0.35)
	if _player.global_position.distance_to(before) < 2.0:
		_fail("la esquiva no desplaza al jugador")
	if _player.dash_fx and _player.get_node_or_null(^"DashFX") == null:
		_fail("tras la esquiva debería salir el aura")
	print("movimiento (relativo a la cámara), salto y esquiva OK")


## Coloca al jugador a `distance` del muñeco, apuntándole.
func _place(distance: float) -> void:
	_player._cancel_attack()
	_player._cancel_charge()
	_player.global_position = _dummy.global_position + Vector3(0, 0, distance)
	_player.velocity = Vector3.ZERO
	_player.aim_target_override = _dummy.global_position
	await _wait(0.2)


func _check(label: String, hits_before: int, at_least: int = 1) -> void:
	var got := _dummy.total_hits - hits_before
	if got < at_least:
		_fail("%s: %d golpe(s), esperaba %d" % [label, got, at_least])
	else:
		print("  %s: %d golpe(s)" % [label, got])


func _test_weapon(index: int, weapon: Weapon3DData) -> void:
	_player.equip_weapon_item(weapon)
	var w := _player.current_weapon
	if weapon == null and w != _player.unarmed:
		_fail("sin arma debería ser el artista marcial")
	print("%d %s" % [index + 1, w.display_name])
	if w.allows_shield and _player.equipment.has(&"off_hand") and _player.avatar.equipped(EquipmentData.Slot.OFF_HAND) == null:
		_fail("%s debería llevar escudo" % w.display_name)
	if w.offhand_scene and _player.avatar.equipped(EquipmentData.Slot.OFF_HAND) == null:
		_fail("%s debería llevar arma en la otra mano" % w.display_name)
	var combat := _player.combat
	if w.stances.is_empty():
		await _test_moves("w%d_%s" % [index + 1, w.id], w)
	else:
		for s in w.stances.size():
			combat._stance_cooldown = 0.0
			combat.set_stance(s)
			if combat.moves != w.stances[s] or _player.stance_index != s:
				_fail("%s: la tecla %d no cambia a la postura %s" % [w.display_name, s + 1, w.stances[s].display_name])
			print(" postura %d: %s" % [s + 1, combat.moves.display_name])
			await _test_moves("w%d_%s_%d" % [index + 1, w.id, s + 1], combat.moves)
		combat._stance_cooldown = 0.0
		combat.set_stance(0)
	if not w.sequences.is_empty():
		await _test_sequence(w)
	# con escudo, el clic derecho es la guardia del escudo; sin él, lo del arma
	if w.allows_shield and _player.equipment.has(&"off_hand"):
		await _test_guard("escudo", combat.shield_moves)
		var off: Dictionary = _player.equipment[&"off_hand"]
		_player.unequip(&"off_hand")
		if combat.has_shield:
			_fail("sin escudo, el clic derecho debería ser el del arma")
		await _test_right("w%d_%s_noshield" % [index + 1, w.id], combat.moves)
		_player.equipment[&"off_hand"] = off
		_player.inventory.erase(off)
		_player._sync_hands()
	_player.aim_target_override = null


## Ataques de un conjunto (el arma o una postura).
func _test_moves(tag: String, m: Weapon3DData) -> void:
	var ranged := _player.current_weapon.kind != Weapon3DData.Kind.MELEE
	var near := 6.0 if ranged else m.reach * 0.5 + 0.7
	_refill()
	# Pulsar = combo
	await _place(near)
	var hits := _dummy.total_hits
	_player.primary_down()
	await _wait(0.05)
	_player.primary_up()
	await _wait(0.4)
	await _shot(tag + "_combo")
	await _wait(0.6)
	await _check("clic", hits)
	# Mantener
	_refill()
	match m.hold_mode:
		Weapon3DData.HoldMode.CHARGE when m.heavy:
			await _place(2.0 if m.heavy.shape == Attack3D.Shape.AREA else near)
			hits = _dummy.total_hits
			_player.primary_down()
			await _wait(m.max_charge_time + 0.3)
			if not _player.charging:
				_fail("%s: al mantener no carga" % m.display_name)
			await _shot(tag + "_charge")
			_player.primary_up()
			await _wait(0.45)
			await _shot(tag + "_heavy")
			await _wait(1.4)
			await _check("cargado", hits)
		Weapon3DData.HoldMode.REPEAT, Weapon3DData.HoldMode.SPRINT, Weapon3DData.HoldMode.CHANNEL:
			await _place(2.0 if ranged and m.hold_mode == Weapon3DData.HoldMode.CHANNEL and m.heavy.projectiles > 0 \
				and m.heavy.projectile_range < 7.0 else near)
			hits = _dummy.total_hits
			_player.primary_down()
			await _wait(1.0)
			await _shot(tag + "_hold")
			await _wait(0.6)
			_player.primary_up()
			await _wait(0.8)
			await _check(Weapon3DData.HoldMode.keys()[m.hold_mode].to_lower(), hits, 2)
	await _test_right(tag, m)
	# En el aire
	if m.air:
		_refill()
		await _place(1.6 if not ranged else 6.0)
		hits = _dummy.total_hits
		_player.jump()
		await _wait(0.3)
		_player.primary_down()
		await _wait(0.05)
		_player.primary_up()
		await _wait(0.25)
		await _shot(tag + "_air")
		await _wait(1.2)
		await _check("en el aire", hits)


## Clic derecho: guardia, contraataque, ataque y segundo clic (volver a la marca), mantener.
func _test_right(tag: String, m: Weapon3DData) -> void:
	var combat := _player.combat
	var ranged := _player.current_weapon.kind != Weapon3DData.Kind.MELEE
	var near := 6.0 if ranged else m.reach * 0.5 + 0.7
	if combat._shield_active():
		await _test_guard("escudo", combat.shield_moves)
		return
	if m.guard:
		await _test_guard("guardia", m)
		return
	var hits := 0
	if m.alt_counter:
		_refill()
		await _place(near)
		hits = _dummy.total_hits
		_player.primary_down()
		await _wait(0.05)
		_player.primary_up()
		await _wait(0.1)
		_player.secondary_down()
		await _wait(0.05)
		_player.secondary_up()
		if combat.key.get_slice(":", 1) != "counter":
			_fail("%s: clic derecho tras un clic debería ser el contraataque" % m.display_name)
		await _wait(1.4)
		await _check("contraataque", hits, 3)
	var alt := m.alt if m.alt else (m.alt_combo[0] if not m.alt_combo.is_empty() else null)
	if alt:
		_refill()
		var self_zone := alt.zone_scene and alt.zone_at == Attack3D.ZoneAt.SELF and alt.damage_multiplier > 0.0
		var alt_near := 2.0 if alt.shape == Attack3D.Shape.AREA or (alt.zone_scene and alt.zone_at == Attack3D.ZoneAt.SELF) \
			else (4.0 if alt.leap == Attack3D.Leap.BACKWARD else (near if alt.projectiles > 0 or alt.zone_scene \
			else m.reach * 0.5 + 0.7))
		if alt.zone_scene and alt.damage_multiplier <= 0.0 and m.alt_recast == null:
			alt_near = 2.0
		await _place(alt_near)
		hits = _dummy.total_hits
		_player.secondary_down()
		await _wait(0.05)
		_player.secondary_up()
		await _wait(0.45)
		await _shot(tag + "_alt")
		await _wait(1.4)
		if alt.damage_multiplier > 0.0 or (alt.zone_scene and m.alt_recast == null) or self_zone:
			await _check("clic derecho", hits)
		# segundo clic: a la espalda del marcado o de vuelta al sitio marcado
		if m.alt_recast:
			_refill()
			if m.alt_recast.teleport == Attack3D.Teleport.ZONE_MARK:
				# te alejas y vuelves al sitio marcado con un barrido
				_player.global_position += Vector3(6, 0, 0)
				_player.reset_physics_interpolation()
				await _wait(0.2)
			elif not _player.combat._can_recast():
				_fail("%s: el enemigo debería quedar marcado" % m.display_name)
			hits = _dummy.total_hits
			_player.secondary_down()
			await _wait(0.05)
			_player.secondary_up()
			if combat.key.get_slice(":", 1) != "recast":
				_fail("%s: el segundo clic derecho debería volver (%s)" % [m.display_name, combat.key])
			await _wait(1.2)
			await _check("segundo clic derecho", hits)
			if _player.global_position.distance_to(_dummy.global_position) > 3.0:
				_fail("%s: el segundo clic derecho no te lleva junto al enemigo" % m.display_name)
	if m.alt_hold:
		_refill()
		var channel := m.alt_hold.channel
		await _place(2.0 if channel else 6.0)
		hits = _dummy.total_hits
		_player.secondary_down()
		await _wait(1.0 if channel else 0.5)
		_player.secondary_up()
		await _wait(0.3)
		await _shot(tag + "_alt_hold")
		await _wait(1.3)
		await _check("mantener clic derecho", hits, 2 if channel else 1)
		if not channel and _player.global_position.distance_to(_dummy.global_position) > 2.5:
			_fail("el salto aplastante no te lleva hacia el ratón")


## Guardia: clic derecho la sube (menos daño); clic izquierdo sale con un golpe.
func _test_guard(label: String, g: Weapon3DData) -> void:
	_refill()
	await _place(_player.current_weapon.reach * 0.5 + 0.7)
	var hits := _dummy.total_hits
	_player.secondary_down()
	await _wait(0.3)
	if not _player.combat.is_guarding():
		_fail("%s: el clic derecho no sube la guardia" % label)
	var hit := HitData.new()
	hit.amount = 20
	if _player.combat.modify_incoming(hit) >= 20:
		_fail("%s: la guardia no quita daño" % label)
	_player.secondary_up()
	_player.primary_down()
	await _wait(0.05)
	_player.primary_up()
	await _wait(1.2)
	await _check(label + " y golpe al salir", hits)
	_player.combat.fury = 0.0


## Artista marcial: cambiar de estilo siguiendo una secuencia saca el remate.
func _test_sequence(w: Weapon3DData) -> void:
	var seq := w.sequences[0]
	var combat := _player.combat
	_refill()
	await _place(w.reach * 0.5 + 0.7)
	var hits := _dummy.total_hits
	for stance_number in seq.inputs:
		combat._stance_cooldown = 0.0
		combat.set_stance(stance_number - 1)
		_player.primary_down()
		await _wait(0.05)
		_player.primary_up()
		var waited := 0.0
		while _player.is_attacking() and not combat.key.contains("seq") and waited < 2.0:
			await _wait(0.05)
			waited += 0.05
	if not combat.key.contains("seq"):
		_fail("%s: la secuencia %s no saca su remate (%s)" % [w.display_name, seq.display_name, combat.key])
	await _wait(1.2)
	await _check("secuencia %s" % seq.display_name, hits, seq.inputs.size())
	combat._stance_cooldown = 0.0
	combat.set_stance(0)


func _refill() -> void:
	_player.stamina = _player.max_stamina
	_player.mana = _player.max_mana
	_player.combat._alt_cooldown = 0.0
	_player.combat.heat = 0.0
	_player.combat._overheated = 0.0


func _test_fireball() -> void:
	_player.equip_weapon_item(_player.starting_main_hand)
	if _player.spells.size() < 2:
		_fail("debería llevar varios hechizos para cambiar con la rueda")
	# cada hechizo de la rueda hace daño
	for i in _player.spells.size():
		_player.spell_index = 0
		_player.next_spell(i)
		if _player.spell != _player.spells[i]:
			_fail("la rueda no elige el hechizo %d" % i)
		await _place(7.0)
		_player.mana = _player.max_mana
		_player._spell_cooldown = 0.0
		var hits := _dummy.total_hits
		_player.cast_spell()
		if _player.mana > _player.max_mana - _player.spell.mana_cost + 1.0:
			_fail("%s no gasta maná" % _player.spell.display_name)
		await _wait(0.5)
		await _shot("85_spell_%d" % i)
		await _wait(1.0)
		await _check(_player.spell.display_name, hits)
	_player.spell_index = 0
	await _wait(0.05)
	if _scene.hud.spell_name.text != _player.spell.display_name or _scene.hud.spell_slot.tooltip_text.find(_player.spell.display_name) < 0:
		_fail("el HUD no dice qué hechizo llevas")
	_player.mana = 1.0
	var before := _player.mana
	_player.cast_spell()
	if _player.is_attacking():
		_fail("sin maná no debería lanzar")
	_player.mana = maxf(before, _player.mana)
	_player.aim_target_override = null


## Bichos: persiguen y pegan al jugador fuera de la base, el tirador dispara, mueren y en la base no sale nada.
func _test_mobs() -> void:
	var director := _scene.find_child("MobDirector", true, false) as MobDirector
	var land := _scene.land
	director.enabled = false
	# un sitio llano fuera de la zona segura
	var spot := Vector3.INF
	for i in 72:
		var a := TAU * i / 72.0
		var p := Vector3(cos(a), 0, sin(a)) * (director.safe_radius + 25.0)
		if land.sample(p.x, p.z).y < 0.01 and land.sample(p.x + 4, p.z).y < 0.01 and land.sample(p.x - 12, p.z).y < 0.01:
			spot = p
			break
	if spot == Vector3.INF:
		_fail("no hay sitio llano fuera de la base para probar los bichos")
		return
	spot.y = land.height_at(spot.x, spot.z) + 0.2
	_player._cancel_attack()
	_player.global_position = spot
	_player.velocity = Vector3.ZERO
	_player.health = _player.max_health
	await _wait(0.3)
	var mobs := _scene.find_child("Mobs", true, false)
	for i in director.types.size():
		var data := director.types[i]
		var offset := Vector3(10.0 if data.projectile_scene else 4.0, 0, 0)
		var mob_name := director.spawn_now(i, spot + offset)
		await _wait(0.1)
		var mob := mobs.get_node_or_null(mob_name) as Mob3D
		if mob == null:
			_fail("no aparece el bicho %s" % data.display_name)
			continue
		var start_d := mob.global_position.distance_to(_player.global_position)
		_player.health = _player.max_health
		await _wait(3.5)
		var hurt := _player.health < _player.max_health
		var d := mob.global_position.distance_to(_player.global_position)
		if not hurt:
			_fail("%s no le hace daño al jugador" % data.display_name)
		if not data.projectile_scene and d > start_d - 0.5:
			_fail("%s no persigue al jugador" % data.display_name)
		# matarlo
		var hit := HitData.new()
		hit.amount = 9999
		mob.hurtbox.receive_hit(hit)
		await _wait(0.1)
		if not mob.is_dead():
			_fail("%s no muere" % data.display_name)
		print("  %s: persigue %.1f→%.1f m, pega (vida %d), muere" % [data.display_name, start_d, d, _player.health])
		_player.health = _player.max_health
		_player.global_position = spot
	# en la base no aparece nada
	_player.global_position = Vector3(0, 0.5, 3)
	director.enabled = true
	var before := mobs.get_child_count()
	await _wait(director.spawn_interval * 2.5)
	var spawned := 0
	for child in mobs.get_children():
		if not (child as Mob3D).is_dead():
			spawned += 1
	if spawned > 0:
		_fail("dentro de la zona segura no deberían salir bichos (%d)" % spawned)
	print("bichos: perseguir, pegar, disparar, morir y zona segura OK (%d cuerpos)" % before)


func _test_loot() -> void:
	var loot := _scene.find_child("LootDirector", true, false) as LootDirector
	var director := _scene.find_child("MobDirector", true, false) as MobDirector
	director.enabled = false
	_player.global_position = Vector3(0, 0.5, 4)
	_player.velocity = Vector3.ZERO
	_player.health = _player.max_health
	await _wait(0.3)
	# experiencia al matar un bicho
	var xp_before := _player.xp + _player.level * 100000
	var mob_name := director.spawn_now(0, _player.global_position + Vector3(3, 0, 0))
	await _wait(0.1)
	var mob := _scene.find_child("Mobs", true, false).get_node_or_null(mob_name) as Mob3D
	if mob:
		var hit := HitData.new()
		hit.amount = 9999
		mob.hurtbox.receive_hit(hit)
	await _wait(0.2)
	if _player.xp + _player.level * 100000 <= xp_before:
		_fail("matar un bicho no da experiencia")
	# un objeto legendario cae, se ve su nombre y se recoge al pasar por encima
	for node in get_tree().get_nodes_in_group(&"loot_drops"):
		node.queue_free()
	await _wait(0.1)
	var drop_name := loot.drop(loot.default_table.items[0], loot.rarities.size() - 1, _player.global_position + Vector3(0, 0, -3))
	var drop := _scene.find_child("Loot", true, false).get_node_or_null(drop_name) as LootDrop
	if drop == null:
		_fail("no aparece el objeto en el suelo")
		return
	_player.global_position += Vector3(6, 0, 0)
	await _wait(drop.rarity.pop_time * 3.0 + 0.3)
	if not drop.landed:
		_fail("el objeto no llega al suelo")
	if drop.get_node_or_null(^"LootBeam") == null:
		_fail("el objeto legendario no tiene haz de luz")
	var labels := _scene.hud.get_node("%LootLabels")
	if labels.get_child_count() == 0:
		_fail("no se ve el nombre del objeto del suelo")
	await _shot("97_loot")
	var got: Array = []
	var drop_item := drop.item
	var bag_before := _player.count_of(drop_item)
	_player.item_received.connect(func(item: ItemData, _r: RarityData) -> void: got.append(item), CONNECT_ONE_SHOT)
	_player.global_position = drop.global_position + Vector3(0, 0.3, 0)
	await _wait(0.6)
	if got.is_empty() or _player.count_of(drop_item) <= bag_before: # los materiales se apilan
		_fail("pasar por encima no recoge el objeto")
	if is_instance_valid(drop) and not drop.is_queued_for_deletion():
		_fail("el objeto recogido sigue en el suelo")
	if _scene.hud.get_node("%PickupFeed").get_child_count() == 0:
		_fail("no sale el aviso de lo recogido")
	# subir de nivel
	var level := _player.level
	var points := _player.legacy_points
	_player.gain_xp.rpc_id(1, _player.xp_to_next())
	await _wait(0.1)
	if _player.level != level + 1 or _player.legacy_points != points + 1:
		_fail("llenar la barra no sube de nivel (nivel %d)" % _player.level)
	if _player.find_child("LevelUpFX", false, false) == null:
		_fail("no sale el efecto de subir de nivel")
	print("botín y experiencia: xp al matar, caída, nombre, recoger y subir de nivel OK")


func _test_hud() -> void:
	var hud := _scene.hud
	_player.equip_weapon_item(_player.starting_main_hand)
	await _wait(0.1)
	if hud.weapon_slot.icon_rect.texture != _player.current_weapon.icon:
		_fail("el HUD no enseña el arma equipada")
	# la esquiva gasta estamina y la barra lo enseña
	_player.stamina = _player.max_stamina
	_player.dodge()
	await _wait(0.1)
	if _player.stamina >= _player.max_stamina:
		_fail("la esquiva no gasta estamina")
	_player.stamina = 1.0
	var denied := [false]
	_player.stamina_denied.connect(func() -> void: denied[0] = true, CONNECT_ONE_SHOT)
	await _wait(0.5)
	_player.dodge()
	if not denied[0]:
		_fail("sin estamina se puede esquivar")
	_player.stamina = _player.max_stamina
	# racha de golpes (barra de combo)
	_player.register_hit()
	_player.register_hit()
	await _wait(0.05)
	if not hud.combo_count.visible or hud.combo_count.text != "x%d" % _player.streak_hits:
		_fail("la barra de combo no cuenta los golpes")
	# panel del personaje: equipo y bolsa
	var panel := hud.character_panel
	panel.show()
	await _wait(0.2)
	var bag_slots := panel.bag_grid.get_child_count()
	if bag_slots != _player.bag_size:
		_fail("la bolsa debería tener %d huecos (tiene %d)" % [_player.bag_size, bag_slots])
	var first: Dictionary = _player.inventory[0]
	var old_weapon := _player.current_weapon
	_player.equip_from_bag(0)
	await _wait(0.1)
	if _player.current_weapon != first.item or _player.inventory[0].item != old_weapon:
		_fail("equiparse desde la bolsa no cambia el arma")
	await _shot("95_character")
	_player.equip_from_bag(0)
	panel.hide()
	# árbol de Legado: un punto en Vigor da +10 de vida
	var vigor := _player.legacy_trees[2].talents[0]
	var health_before := _player.max_health
	_player.legacy_points += 1
	hud.talent_panel.show()
	await _wait(0.1)
	if not _player.learn_talent(vigor) or _player.max_health <= health_before:
		_fail("aprender un talento no sube la vida")
	await _shot("96_talents")
	_player.unlearn_talent(vigor)
	_player.legacy_points -= 1
	hud.talent_panel.hide()
	print("HUD: orbes, estamina, combo, panel del personaje y árbol de Legado OK")

func _test_menu() -> void:
	var menu := _scene.get_node("OptionsMenu") as OptionsMenu
	var esc := InputEventAction.new()
	esc.action = &"leave_game"
	esc.pressed = true
	menu._unhandled_input(esc)
	if not menu.panel.visible:
		_fail("Esc no abre el menú de opciones")
	(menu.get_node("%Night") as Button).pressed.emit()
	if absf(menu.cycle.hour) > 0.01 or not menu.cycle.paused:
		_fail("el botón Noche no pone la noche")
	await _wait(0.2)
	await _shot("95_night")
	(menu.get_node("%Noon") as Button).pressed.emit()
	(menu.get_node("%Exposure") as HSlider).value = 1.2
	if not is_equal_approx(float(menu.post_material.get_shader_parameter(&"exposure")), 1.2):
		_fail("el brillo del menú no cambia el filtro")
	(menu.get_node("%Exposure") as HSlider).value = 0.9
	menu._unhandled_input(esc)
	if menu.panel.visible:
		_fail("Esc no cierra el menú")
	menu.cycle.paused = false
	print("menú de Esc OK")


func _fail(message: String) -> void:
	_failures.append(message)
	printerr("FALLO: ", message)


func _finish() -> void:
	if _failures.is_empty():
		print("SMOKE OK")
	else:
		print("SMOKE FAILED (%d)" % _failures.size())
	get_tree().quit(0 if _failures.is_empty() else 1)


func _wait(seconds: float) -> void:
	await get_tree().create_timer(seconds, true, false, true).timeout


func _shot(shot_name: String) -> void:
	if _shots_dir.is_empty():
		return
	await RenderingServer.frame_post_draw
	var img := get_viewport().get_texture().get_image()
	img.save_png(_shots_dir.path_join(shot_name + ".png"))


## Q y E: Lord of Thunder (más velocidad, aura en todos) y Queen of Thunder (los golpes rebotan a otros enemigos).
func _test_effects() -> void:
	_player.equip_weapon_item(_player.starting_main_hand)
	_refill()
	var speed := _player.move_speed
	if not _player.cast_effect(&"buff"):
		_fail("Q no enciende Lord of Thunder")
	await _wait(0.1)
	if _player.move_speed <= speed or not _player.auras.contains("buff") or _player.find_children("*", "MagicAura3D", true, false).is_empty():
		_fail("Lord of Thunder: no sube la velocidad o no sale el aura")
	if _player.cast_effect(&"buff"):
		_fail("Lord of Thunder no tiene enfriamiento")
	_refill()
	if not _player.cast_effect(&"imbue"):
		_fail("E no imbuye el arma")
	await _wait(0.5)
	# rebotes: hace falta otro muñeco cerca del primero
	var dummies := _dummy.get_parent().get_children().filter(func(n: Node) -> bool: return n is TrainingDummy3D)
	var near := dummies.filter(func(n: Node) -> bool:
		return n != _dummy and (n as Node3D).global_position.distance_to(_dummy.global_position) < _player.imbue_spell.bounce_range)
	await _place(_player.current_weapon.reach * 0.5 + 0.7)
	var before := 0
	for d in near:
		before += (d as TrainingDummy3D).total_hits
	_player.primary_down()
	await _wait(0.05)
	_player.primary_up()
	await _wait(1.0)
	var after := 0
	for d in near:
		after += (d as TrainingDummy3D).total_hits
	if not near.is_empty() and after <= before:
		_fail("Queen of Thunder: el golpe no rebota a los muñecos de al lado")
	print("  bufos: Lord y Queen of Thunder (%d muñeco(s) cerca para rebotar)" % near.size())
	# se apagan solos
	_player._effects[&"buff"] = 0.01
	_player._effects[&"imbue"] = 0.01
	await _wait(0.2)
	if _player.auras != "" or not is_equal_approx(_player.move_speed, speed):
		_fail("los bufos no se apagan al acabar")


## Las armas de prueba (F7) y el escudo en la mano izquierda, como empezaba antes el jugador.
func _equip_test_gear() -> void:
	_player.mastery.unlock_all = true # todos los golpes de cada arma, sin subir la maestría
	_player.give_test_bag()
	for i in _player.inventory.size():
		var entry: Dictionary = _player.inventory[i]
		if entry.item is EquipmentData and (entry.item as EquipmentData).slot == EquipmentData.Slot.OFF_HAND:
			_player.equip_from_bag(i)
			break


## Maestría: se empieza con 1 casilla y la primera pieza; cada nivel de familia abre otra y desbloquea piezas.
func _test_mastery() -> void:
	var m := _player.mastery
	var w := _player.current_weapon
	if w.family == null:
		_fail("el arma inicial no tiene familia")
		return
	if str(m.loadout(w, 0)) != "[0]" or m.slots_for(w.family) != 1:
		_fail("la maestría no empieza con una casilla y la primera pieza (%s)" % [m.loadout(w, 0)])
	if m.allows(w, &"hold") or m.add_piece(w, 0, 1):
		_fail("a nivel 0 no debería poder mantener ni poner la segunda pieza")
	m.add_xp(w.family, w.family.xp_to_next(0))
	if m.level_of(w.family) != 1 or not m.add_piece(w, 0, 1) or str(m.loadout(w, 0)) != "[0, 1]":
		_fail("a nivel 1 debería caber la segunda pieza (%s)" % [m.loadout(w, 0)])
	if str(_player.combat.combo_chain()) != "[0, 1]":
		_fail("el combo del clic izquierdo no usa las casillas")
	if not m.remove_piece(w, 0, 1) or m.loadout(w, 0).size() != 1 or m.remove_piece(w, 0, 0):
		_fail("quitar piezas no funciona (o deja el combo vacío)")
	var panel: MasteryPanel = _scene.hud.mastery_panel
	if panel:
		panel.show()
		await get_tree().process_frame
		if panel.get_node("%Pieces").get_child_count() != w.combo.size():
			_fail("el panel del Maestro de armas no enseña las piezas del arma")
		panel.hide()
	print("maestría: %s nivel %d, combo %s" % [w.family.display_name, m.level_of(w.family), m.loadout(w, 0)])


## Tala: un árbol cargado aguanta `chop_hits` golpes, cae y suelta madera.
func _test_chop() -> void:
	var land := _scene.land
	var rec := {}
	for id: String in land._tree_by_id:
		rec = land._tree_by_id[id]
		break
	if rec.is_empty():
		print("tala: no hay árboles cargados cerca, se salta")
		return
	var td: TreeData = rec.td
	var before := get_tree().get_nodes_in_group(&"loot_drops").size()
	if land.tree_near(rec.pos, 1.5) != rec.id:
		_fail("tree_near no encuentra el árbol que tiene al lado")
	for i in td.chop_hits:
		land.request_chop(rec.id)
	await _wait(1.2)
	if not land._felled.has(rec.id) or land.tree_near(rec.pos, 1.5) == rec.id:
		_fail("el árbol no cae tras %d golpes" % td.chop_hits)
	var drops := get_tree().get_nodes_in_group(&"loot_drops").size() - before
	if drops < td.wood_min:
		_fail("el árbol talado no suelta madera (%d)" % drops)
	print("tala: %s cae y suelta %d de madera" % [td.resource_name, drops])
