extends Node
## Capturas de la magia de rayo (necesita render, no --headless): cadena, rayo del cielo, tormenta, Wang, Voltaje,
## Lord of Thunder y Queen of Thunder contra un grupo de bichos quietos.
## Uso:   godot --path . res://tests/magic_shots.tscn -- --shots=/ruta/carpeta [--zoom=8] [--hour=21]

var _dir := "user://magic_shots"
var _zoom := 0.0
var _hour := -1.0
var _scene: Game3D
var _player: Player3D
var _mobs: Array[Mob3D] = []


func _ready() -> void:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--shots="):
			_dir = arg.trim_prefix("--shots=")
		elif arg.begins_with("--hour="):
			_hour = arg.trim_prefix("--hour=").to_float()
		elif arg.begins_with("--zoom="):
			_zoom = arg.trim_prefix("--zoom=").to_float()
	DirAccess.make_dir_recursive_absolute(_dir)
	_run.call_deferred()


func _run() -> void:
	_scene = (load("res://src/world/game_3d.tscn") as PackedScene).instantiate() as Game3D
	add_child(_scene)
	await _wait(0.6)
	_player = _scene.players.get_node("1") as Player3D
	var director := _scene.find_child("MobDirector", true, false) as MobDirector
	director.enabled = false
	_scene.find_child("Dummies", true, false).visible = false
	var cycle := _scene.find_child("DayNight", true, false)
	if cycle and _hour >= 0.0:
		cycle.call("set_hour", _hour)
	if _zoom > 0.0:
		(_scene.find_child("Camera", true, false) as Camera3D).set("_zoom", _zoom)
	_player.global_position = Vector3(-6, 0.2, 6)
	await _wait(0.3)
	var spots := [Vector3(-1.5, 0, -4.5), Vector3(1.2, 0, -5.5), Vector3(-3.5, 0, -6.5), Vector3(2.8, 0, -3.2),
		Vector3(0.0, 0, -7.5)]
	for i in spots.size():
		var n := director.spawn_now(i % director.types.size(), _player.global_position + spots[i], 1)
		await _wait(0.05)
		var mob := director.get_parent().find_child(n, true, false) as Mob3D
		if mob:
			_mobs.append(mob)
	await _wait(1.2) # que acaben de salir del suelo
	for mob in _mobs:
		mob.set_physics_process(false) # posan quietos
		mob.health = 100000.0
	_player.equip_weapon_item(load("res://src/equipment/items/lightning_hands.tres"))
	_aim(_mobs[0])
	await _wait(0.4)

	# clic izquierdo mantenido: cadena
	_player.primary_down()
	await _wait(0.55)
	await _shot("rayo_1_cadena_a")
	await _wait(0.09)
	await _shot("rayo_1_cadena_b")
	await _wait(0.3)
	_player.primary_up()
	await _wait(0.5)
	# clic derecho: rayo del cielo
	_refill()
	_aim(_mobs[1])
	_player.secondary_down()
	await _wait(0.03)
	_player.secondary_up()
	await _wait(0.2)
	await _shot("rayo_2_cielo_a")
	await _wait(0.08)
	await _shot("rayo_2_cielo_b")
	await _wait(0.7)
	# derecho mantenido: tormenta
	_refill()
	_aim(_mobs[0])
	_player.secondary_down()
	await _wait(1.3)
	await _shot("rayo_3_tormenta")
	_player.secondary_up()
	await _wait(0.8)
	# Wang
	_refill()
	_cast(&"wang", _mobs[0])
	await _wait(0.9)
	await _shot("rayo_4_wang_a")
	await _wait(0.65)
	await _shot("rayo_4_wang_b")
	await _wait(0.12)
	await _shot("rayo_4_wang_c")
	await _wait(1.0)
	# Voltaje
	_refill()
	_cast(&"voltaje", _mobs[3])
	await _wait(0.2)
	await _shot("rayo_5_voltaje_a")
	await _wait(0.1)
	await _shot("rayo_5_voltaje_b")
	await _wait(0.8)
	# Lord of Thunder
	_refill()
	_player.cast_effect(&"buff")
	await _wait(0.9)
	await _shot("rayo_6_lord")
	# Queen of Thunder con la espada
	_refill()
	_player.equip_weapon_item(_player.starting_main_hand)
	_player.cast_effect(&"imbue")
	await _wait(0.8)
	_player.global_position = _mobs[0].global_position + Vector3(0, 0.2, 1.6)
	_aim(_mobs[0])
	await _wait(0.2)
	_player.primary_down()
	await _wait(0.05)
	_player.primary_up()
	await _wait(0.33)
	await _shot("rayo_7_queen_a")
	await _wait(0.1)
	await _shot("rayo_7_queen_b")
	await _wait(0.5)
	get_tree().quit()


func _aim(mob: Mob3D) -> void:
	_player.aim_target_override = mob.global_position


func _refill() -> void:
	_player.mana = _player.max_mana
	_player.stamina = _player.max_stamina
	_player.combat._alt_cooldown = 0.0
	_player._spell_cooldown = 0.0


func _cast(spell_id: StringName, at: Mob3D) -> void:
	for i in _player.spells.size():
		if _player.spells[i].id == spell_id:
			_player.spell_index = i
	_aim(at)
	_player.cast_spell()


func _shot(shot_name: String) -> void:
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("%s/%s.png" % [_dir, shot_name])
	print("captura: ", shot_name)


func _wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout
