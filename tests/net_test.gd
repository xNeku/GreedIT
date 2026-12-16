extends Node
## Test de red del mundo 3D: dos copias del juego, una HOST y otra CLIENTE.
##
## Uso (dos terminales, o la primera en segundo plano):
##   godot --headless --path . res://tests/net_test.tscn -- --role=host --port=7795
##   godot --headless --path . res://tests/net_test.tscn -- --role=client --port=7795
##
## El cliente: se conecta, ve al host, cambia de hueco, pega al muñeco con la espada (el host aplica el daño y lo
## devuelve a todos) y le dispara con la ballesta.
## El host: ve llegar al cliente, su arma, su posición y sus animaciones, y ve el daño en el muñeco.

const WORLD := "res://src/world/game_3d.tscn"

var role := "host"
var port := 7795
var _failures: Array[String] = []
var _world: Game3D


func _ready() -> void:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--role="):
			role = arg.trim_prefix("--role=")
		elif arg.begins_with("--port="):
			port = arg.trim_prefix("--port=").to_int()
	Net.mode = Net.Mode.HOST if role == "host" else Net.Mode.JOIN
	Net.port = port
	Net.address = "127.0.0.1"
	_world = (load(WORLD) as PackedScene).instantiate() as Game3D
	add_child(_world)
	(_run_host if role == "host" else _run_client).call_deferred()


func _run_host() -> void:
	var dummy := _world.dummies.get_node("Dummy1") as TrainingDummy3D
	if not await _wait_until(func() -> bool: return _world.players.get_child_count() >= 2, 20.0):
		_fail("el cliente no llegó a aparecer")
		return _finish()
	var client := _client_player()
	# un bicho lejos de los jugadores (fuera de su vista, a menos de 60 m para que no desaparezca): el cliente
	# tiene que verlo y poder pegarle
	var director := _world.find_child("MobDirector", true, false) as MobDirector
	var mob_name := director.spawn_now(0, Vector3(45, 0, 0))
	# un objeto en el suelo: el cliente lo tiene que ver caer y poder recogerlo
	var loot := _world.find_child("LootDirector", true, false) as LootDirector
	loot.drop(loot.default_table.items[0], 2, Vector3(3, 0, 3))
	await _wait(0.3)
	print("[host] cliente conectado: jugador '%s' con %s" % [client.name, client.avatar.name])
	if client.avatar.equipped(EquipmentData.Slot.BODY) == null:
		_fail("el personaje del cliente no llegó vestido")
	if not await _wait_until(func() -> bool: return dummy.total_hits > 0, 25.0):
		_fail("el muñeco no recibió el daño del cliente")
	else:
		print("[host] el muñeco recibió %d golpe(s) del cliente" % dummy.total_hits)
	if not await _wait_until(func() -> bool: return client.current_weapon != null and client.current_weapon.id == &"espada_madera", 5.0):
		_fail("no se ve el cambio de arma del cliente")
	else:
		print("[host] veo al cliente con: %s" % client.current_weapon.display_name)
	if client.avatar.equipped(EquipmentData.Slot.OFF_HAND) == null:
		_fail("no veo el escudo del cliente")
	else:
		print("[host] veo su escudo")
	var sword_clips := []
	for attack in client.current_weapon.combo:
		sword_clips.append(attack.clip)
	if not await _wait_until(func() -> bool: return client.net_anim.get_slice("#", 0) in sword_clips, 8.0):
		_fail("no veo las animaciones de ataque del cliente (%s)" % client.net_anim)
	else:
		print("[host] veo su animación: %s" % client.net_anim.get_slice("#", 0))
	if client.global_position.distance_to(dummy.global_position) > 8.0:
		_fail("la posición del cliente no se sincroniza (%s)" % client.global_position)
	else:
		print("[host] el cliente está junto al muñeco: posición sincronizada")
	if not await _wait_until(func() -> bool: return client.auras.contains("buff") \
			and not client.find_children("*", "MagicAura3D", true, false).is_empty(), 25.0):
		_fail("no veo el aura de Lord of Thunder del cliente")
	else:
		print("[host] veo el aura de Lord of Thunder del cliente")
	await _wait_until(func() -> bool: return _world.players.get_child_count() < 2, 40.0)
	print("[host] el cliente se ha ido")
	var mob := _world.find_child("Mobs", true, false).get_node_or_null(mob_name) as Mob3D
	if mob == null or mob.health >= mob.data.max_health:
		_fail("el golpe del cliente no le llegó al bicho")
	else:
		print("[host] el bicho %s tiene %d de vida tras el golpe del cliente" % [mob_name, mob.health])
	_finish()


func _run_client() -> void:
	if not await _wait_until(func() -> bool: return _world.local_player() != null, 20.0):
		_fail("no aparece mi jugador")
		return _finish()
	var me := _world.local_player()
	print("[cliente] conectado como peer %d con %s" % [multiplayer.get_unique_id(), me.avatar.name])
	if not await _wait_until(func() -> bool: return _world.players.has_node("1"), 10.0):
		_fail("no veo al jugador del host")
	else:
		print("[cliente] veo al host (%s)" % (_world.players.get_node("1") as Player3D).avatar.name)
	me.equip_weapon_item(load("res://src/equipment/items/espada_madera.tres")) # espada y escudo
	me.give_test_bag() # el escudo ya no viene de serie: está entre las armas de prueba (F7)
	for i in me.inventory.size():
		if me.inventory[i].item is EquipmentData and (me.inventory[i].item as EquipmentData).slot == EquipmentData.Slot.OFF_HAND:
			me.equip_from_bag(i)
			break
	await _wait(0.3)

	# 1) Espada: el host aplica el daño y nos devuelve los efectos.
	var dummy := _world.dummies.get_node("Dummy1") as TrainingDummy3D
	for i in 3:
		me.global_position = dummy.global_position + Vector3(0, 0, 1.6)
		me.velocity = Vector3.ZERO
		me.aim_target_override = dummy.global_position
		me.primary_down(); me.primary_up()
		await _wait(0.8)
	if not await _wait_until(func() -> bool: return dummy.total_hits > 0, 4.0):
		_fail("mis espadazos no llegan al muñeco")
	else:
		print("[cliente] el muñeco muestra %d golpe(s) (ida y vuelta por red)" % dummy.total_hits)

	# 2) Arco: las flechas se crean en todos, pero solo el mío hace daño.
	var before := dummy.total_hits
	me.equip_weapon_item(load("res://src/equipment/items/arco_madera.tres"))
	await _wait(0.2)
	me.global_position = dummy.global_position + Vector3(0, 0, 6)
	me.primary_down(); me.primary_up()
	if not await _wait_until(func() -> bool: return dummy.total_hits > before, 4.0):
		_fail("mis flechas no llegan al muñeco")
	else:
		print("[cliente] flecha en el muñeco: %d golpe(s) más" % (dummy.total_hits - before))
	# 2b) Manos de rayo: la cadena la calcula el cliente y el daño se aplica en el host; el bufo se ve allí.
	before = dummy.total_hits
	me.equip_weapon_item(load("res://src/equipment/items/lightning_hands.tres"))
	await _wait(0.2)
	me.mana = me.max_mana
	me.global_position = dummy.global_position + Vector3(0, 0, 5)
	me.velocity = Vector3.ZERO
	me.primary_down(); me.primary_up()
	if not await _wait_until(func() -> bool: return dummy.total_hits > before, 4.0):
		_fail("mi rayo en cadena no llega al muñeco")
	else:
		print("[cliente] rayo en cadena en el muñeco")
	await _wait(0.6)
	me.mana = me.max_mana
	if not me.cast_effect(&"buff"):
		_fail("no puedo encender Lord of Thunder")
	await _wait(0.8)
	# 3) Bichos: los crea el host y salen aquí con el mismo nombre; mis golpes le llegan al host.
	var mobs := _world.find_child("Mobs", true, false)
	if not await _wait_until(func() -> bool: return mobs.get_child_count() > 0, 10.0):
		_fail("no veo los bichos del host")
	else:
		var mob := mobs.get_child(0) as Mob3D
		var full := mob.health
		var hit := HitData.new()
		hit.amount = 7
		mob.hurtbox.receive_hit(hit)
		if not await _wait_until(func() -> bool: return mob.health < full, 4.0):
			_fail("mi golpe no le baja la vida al bicho (%d)" % mob.health)
		else:
			print("[cliente] veo el bicho %s y mi golpe le baja la vida a %d" % [mob.name, mob.health])
	# 4) Botín: el objeto que tira el host cae aquí igual y al pasar por encima me lo da.
	var drops := _world.find_child("Loot", true, false)
	if not await _wait_until(func() -> bool: return drops.get_child_count() > 0 and (drops.get_child(0) as LootDrop).landed, 10.0):
		_fail("no veo caer el objeto que tira el host")
	else:
		var drop := drops.get_child(0) as LootDrop
		var bag_before := me.inventory.size()
		me.global_position = drop.global_position + Vector3(0, 0.3, 0)
		me.velocity = Vector3.ZERO
		if not await _wait_until(func() -> bool: return me.inventory.size() > bag_before, 5.0):
			_fail("al pasar por encima no me llega el objeto")
		else:
			var got: Dictionary = me.inventory[-1]
			print("[cliente] recogido: %s (%s)" % [got.item.display_name, got.rarity.display_name])
		if not await _wait_until(func() -> bool: return drops.get_child_count() == 0, 3.0):
			_fail("el objeto recogido no desaparece")
	me.equip_weapon_item(load("res://src/equipment/items/espada_madera.tres"))
	me.global_position = dummy.global_position + Vector3(0, 0, 1.6)
	me.primary_down(); me.primary_up() # para que el host vea la animación de espada al final
	await _wait(1.5)
	_finish()


func _client_player() -> Player3D:
	for p in _world.players.get_children():
		if p.name != "1":
			return p
	return null


func _wait(seconds: float) -> void:
	await get_tree().create_timer(seconds, true, false, true).timeout


func _wait_until(condition: Callable, timeout: float) -> bool:
	var t := 0.0
	while not condition.call():
		if t >= timeout:
			return false
		await _wait(0.1)
		t += 0.1
	return true


func _fail(message: String) -> void:
	_failures.append(message)
	printerr("[%s] FALLO: %s" % [role, message])


func _finish() -> void:
	print("NET %s %s" % [role.to_upper(), "OK" if _failures.is_empty() else "FAILED (%d)" % _failures.size()])
	get_tree().quit(0 if _failures.is_empty() else 1)
