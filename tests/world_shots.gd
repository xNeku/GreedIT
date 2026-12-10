extends Node
## Capturas del mundo generado: la base y, en cada bioma, un camino y el pie de una montaña (necesita render).
## Uso:   godot --path . res://tests/world_shots.tscn -- --shots=/ruta/carpeta [--only=bosque] [--zoom=13.5] [--hour=22]
##        [--noshadow]

var _dir := "user://world_shots"
var _only := ""
var _zoom := 0.0
var _scene: Game3D


func _ready() -> void:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--shots="):
			_dir = arg.trim_prefix("--shots=")
		elif arg.begins_with("--only="):
			_only = arg.trim_prefix("--only=")
		elif arg.begins_with("--zoom="):
			_zoom = float(arg.trim_prefix("--zoom="))
	DirAccess.make_dir_recursive_absolute(_dir)
	_run.call_deferred()


func _run() -> void:
	var t0 := Time.get_ticks_msec()
	_scene = (load("res://src/world/game_3d.tscn") as PackedScene).instantiate() as Game3D
	add_child(_scene)
	print("mundo listo en %d ms" % (Time.get_ticks_msec() - t0))
	await _wait(0.6)
	var player := _scene.players.get_node("1") as Player3D
	(_scene.find_child("MobDirector", true, false) as MobDirector).enabled = false
	var land := _scene.land
	var cycle := _scene.find_child("DayNight", true, false)
	if cycle and cycle.has_method("set_hour"):
		var hour := 13.0
		for arg in OS.get_cmdline_user_args():
			if arg.begins_with("--hour="):
				hour = float(arg.trim_prefix("--hour="))
		cycle.call("set_hour", hour)
	if "--noshadow" in OS.get_cmdline_user_args():
		(_scene.find_child("Sun", true, false) as DirectionalLight3D).shadow_enabled = false
	if _zoom > 0.0:
		var cam := _scene.find_child("Camera", true, false)
		cam.set(&"size", _zoom)
		cam.set(&"_zoom", _zoom)
	if _only == "" or _only == "base":
		await _go(player, Vector3(4, 0, 6), "base")
	var map := land.map
	for b in land.settings.biomes.size():
		var id := String(land.settings.biomes[b].id)
		if _only != "" and _only != id:
			continue
		var road := _find(map, b, func(i: int) -> bool: return map.road[i] == 1)
		if road >= 0:
			await _go(player, map.cell_center(Vector2i(road % map.n, road / map.n)), id + "_camino")
		var plain := _find(map, b, func(i: int) -> bool: return map.road[i] == 0 and not _near_wall(map, i, 3))
		if plain >= 0:
			await _go(player, map.cell_center(Vector2i(plain % map.n, plain / map.n)), id + "_llano")
		var foot := _find(map, b, func(i: int) -> bool: return _near_wall(map, i, 1))
		if foot >= 0:
			var c := map.cell_center(Vector2i(foot % map.n, foot / map.n))
			await _go(player, c, id + "_montana")
	get_tree().quit()


## La celda transitable de ese bioma más cerca del inicio que cumpla la condición.
func _find(map: WorldMap, biome: int, ok: Callable) -> int:
	var best := -1
	var best_d := INF
	for i in map.n * map.n:
		if map.biome[i] != biome or map.wall[i] or map.dist[i] < 200.0 or map.dist[i] >= best_d:
			continue
		var cell := Vector2i(i % map.n, i / map.n)
		var all_same := true
		for d in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
			var j := map.index(cell + d)
			if map.biome[j] != biome:
				all_same = false
		if all_same and ok.call(i):
			best = i
			best_d = map.dist[i]
	return best


func _near_wall(map: WorldMap, i: int, r: int) -> bool:
	var cell := Vector2i(i % map.n, i / map.n)
	for dz in range(-r, r + 1):
		for dx in range(-r, r + 1):
			var c := cell + Vector2i(dx, dz)
			if c.x >= 0 and c.y >= 0 and c.x < map.n and c.y < map.n and map.wall[map.index(c)]:
				return true
	return false


func _go(player: Player3D, where: Vector3, shot_name: String) -> void:
	where.y = _scene.land.height_at(where.x, where.z) + 0.5
	player.global_position = where
	player.velocity = Vector3.ZERO
	var t0 := Time.get_ticks_msec()
	while not _scene.land.is_ready_at(where.x, where.z):
		player.global_position = where
		await get_tree().process_frame
	print("  trozo listo en %d ms" % (Time.get_ticks_msec() - t0))
	player.global_position = where
	await _wait(2.0)
	await _shot(shot_name)


func _shot(shot_name: String) -> void:
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("%s/%s.png" % [_dir, shot_name])
	print("captura: ", shot_name)


func _wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout
