extends Node
## Capturas del arte original y del arte v2 (tecla F9, `ArtSwap`) en el mismo momento: bichos de cerca, golpes,
## crítico, muerte y números de daño. Necesita render (no --headless). Sirve para revisar lo que aprueba
## `art_upgrade/tools/postprocess.py --approve` y para `art_upgrade/compare.html`.
## Uso:   godot --path . res://tests/art_swap_shots.tscn -- --shots=/ruta/carpeta

var _dir := "user://art_swap_shots"
var _scene: Game3D
var _mobs: Array[Mob3D] = []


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
	player.set_physics_process(false)
	var camera := _scene.find_child("Camera", true, false) as Camera3D
	camera.set("_zoom", 8.0)
	for i in director.types.size():
		var mob_name := director.spawn_now(i, player.global_position + Vector3(-3.0 + 2.0 * i, 0, -2.4 + 0.5 * i), 1)
		var mob := director.get_parent().find_child(mob_name, true, false) as Mob3D
		if mob:
			_mobs.append(mob)
	await _wait(0.5)
	for mob in _mobs:
		mob.set_physics_process(false)
		mob.yaw = PI * 0.25
	await _wait(0.4)
	for version in ["original", "v2"]:
		if version == "v2" and ArtSwap.toggle() == 0:
			print("art_swap_shots: no hay arte v2 aprobado")
			break
		await _wait(0.2)
		await _shot("%s_0_mobs" % version)
		_hit_all()
		await _wait(0.09)
		await _shot("%s_1_hits" % version)
		await _wait(0.35)
		await _shot("%s_2_numbers" % version)
		await _wait(1.2)
	if ArtSwap.enabled:
		ArtSwap.toggle()
	get_tree().quit()


func _hit_all() -> void:
	for i in _mobs.size():
		var crit := i % 2 == 1
		var flags := HitFX.Flag.LETHAL if i == 3 else 0
		_mobs[i]._show_hit(37 + 111 * i, crit, Vector2(1, 0.3), flags, 1)


func _shot(shot_name: String) -> void:
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("%s/%s.png" % [_dir, shot_name])
	print("captura: ", shot_name)


func _wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout
