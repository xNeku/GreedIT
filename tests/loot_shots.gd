extends Node
## Capturas del botín y de las opciones de barra de experiencia (necesita render, no --headless).
## Uso:   godot --path . res://tests/loot_shots.tscn -- --shots=/ruta/carpeta

const XP_BARS := ["res://src/ui/xp/xp_bar_long.tscn", "res://src/ui/xp/xp_bar_hotbar.tscn", "res://src/ui/xp/xp_bar_ring.tscn"]

var _dir := "user://loot_shots"
var _scene: Game3D


func _ready() -> void:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--shots="):
			_dir = arg.trim_prefix("--shots=")
	DirAccess.make_dir_recursive_absolute(_dir)
	_run.call_deferred()


func _run() -> void:
	_scene = (load("res://src/world/game_3d.tscn") as PackedScene).instantiate() as Game3D
	add_child(_scene)
	await _wait(0.6)
	var player := _scene.players.get_node("1") as Player3D
	var loot := _scene.find_child("LootDirector", true, false) as LootDirector
	(_scene.find_child("MobDirector", true, false) as MobDirector).enabled = false
	_scene.find_child("Dummies", true, false).visible = false
	var cycle := _scene.find_child("DayNight", true, false)
	player.global_position = Vector3(-6, 0.2, 6)
	player.yaw = PI * 0.75
	await _wait(0.5)
	var table := loot.default_table
	var items := table.items
	# una fila con una rareza de cada
	for i in loot.rarities.size():
		loot.drop(items[i % items.size()], i, player.global_position + Vector3(2.2 * i - 1.0, 0, -1.5 - 1.6 * i))
	await _wait(0.35)
	await _shot("loot_0_flying")
	await _wait(0.5)
	await _shot("loot_1_flying")
	await _wait(1.5)
	await _shot("loot_2_ground")
	if cycle and cycle.has_method("set_hour"):
		cycle.call("set_hour", 22.0)
		await _wait(0.6)
		await _shot("loot_3_night")
		cycle.call("set_hour", 13.0)
		await _wait(0.3)
	# opciones de barra de experiencia (a mitad de nivel 3)
	player.gain_xp.rpc_id(1, player.xp_to_next())
	player.gain_xp.rpc_id(1, player.xp_to_next())
	player.gain_xp.rpc_id(1, int(player.xp_to_next() * 0.6))
	await _wait(0.2)
	for i in XP_BARS.size():
		_scene.hud.set_xp_bar(load(XP_BARS[i]))
		await _wait(1.6)
		await _shot("xp_%d" % i)
	# subir de nivel (efecto)
	player.gain_xp.rpc_id(1, player.xp_to_next())
	await _wait(0.3)
	await _shot("xp_levelup")
	# recoger
	var before := player.inventory.size()
	for node in get_tree().get_nodes_in_group(&"loot_drops"):
		player.global_position = (node as Node3D).global_position
		await _wait(0.25)
	await _wait(0.6)
	await _shot("loot_picked")
	print("inventario: %d -> %d" % [before, player.inventory.size()])
	get_tree().quit()


func _shot(shot_name: String) -> void:
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("%s/%s.png" % [_dir, shot_name])
	print("captura: ", shot_name)


func _wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout
