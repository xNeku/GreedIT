extends Node
## Capturas de los bichos (necesita render, no --headless): los 4 tipos quietos, de cerca, y un grupo atacando.
## Sirven de referencia para el arte (art_upgrade/) y para comparar el arte nuevo con el original.
## Uso:   godot --path . res://tests/mob_shots.tscn -- --shots=/ruta/carpeta

var _dir := "user://mob_shots"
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
	var director := _scene.find_child("MobDirector", true, false) as MobDirector
	director.enabled = false
	_scene.find_child("Dummies", true, false).visible = false
	player.global_position = Vector3(-6, 0.2, 6)
	player.yaw = PI * 0.75
	player.set_physics_process(false) # quieto: que los bichos no lo persigan todavía
	await _wait(0.4)
	var camera := _scene.find_child("Camera", true, false) as Camera3D
	var zoom: float = camera.get("_zoom") # el zoom elegido (la cámara lo aplica en cada frame)
	camera.set("_zoom", 6.0)
	var names: Array[String] = []
	for i in director.types.size():
		names.append(director.spawn_now(i, player.global_position + Vector3(-3.0 + 2.0 * i, 0, -2.4 + 0.5 * i), 1))
	await _wait(0.4)
	for n in names:
		var mob := director.get_parent().find_child(n, true, false) as Mob3D
		if mob:
			mob.set_physics_process(false) # posan quietos
			mob.yaw = PI * 0.25
	await _wait(0.6)
	await _shot("mobs_0_lineup")
	camera.set("_zoom", zoom)
	for n in names:
		var mob := director.get_parent().find_child(n, true, false) as Mob3D
		if mob:
			mob.set_physics_process(true)
	player.set_physics_process(true)
	for i in 6:
		director.spawn_now(i % director.types.size(), player.global_position + Vector3(randf_range(-6, 6), 0, randf_range(-6, -3)), 1)
	await _wait(1.6)
	await _shot("mobs_1_group")
	get_tree().quit()


func _shot(shot_name: String) -> void:
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("%s/%s.png" % [_dir, shot_name])
	print("captura: ", shot_name)


func _wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout
