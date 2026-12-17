extends Node
## Anim Lab: graba fotograma a fotograma el golpe inicial de cada arma desde la vista isométrica del juego y desde un
## lado, y apunta en qué fase está cada fotograma (arranque, golpe, recuperación). Luego
## `tools/anim_lab_sheets.py` hace los vídeos y las tiras de fotogramas para revisarlos con el dueño.
## Uso (con pantalla; en la nube con xvfb-run):
##   godot --path . --fixed-fps 30 --rendering-driver opengl3 res://tests/anim_lab.tscn -- \
##     --out=/tmp/anim_lab [--weapons=daga_1,espada_1] [--zoom=7] [--side_zoom=3.4] [--clips=Punch_Jab,Sword_Dash]
##   --clips: además del golpe de siempre, lo graba con cada una de esas animaciones (para elegir otra).

const FASE1 := ["daga_1", "espada_1", "espadon_1", "martillo_1", "hacha_pequena_1", "hacha_1", "vara_madera",
	"vara_1", "arco_cutre", "arco_1", "arco_pesado_1", "rifle_1", "lanza_1", "estrella_ninja_1", "bomba_1",
	"granada_1", "garrote_1"]

var _out := "user://anim_lab"
var _only: PackedStringArray = PackedStringArray(FASE1)
var _zoom := 7.0
var _side_zoom := 3.4
var _scene: Game3D
var _player: Player3D
var _dummy: TrainingDummy3D
var _camera: Camera3D
var _side: Camera3D
var _focus: Node3D
var _clips: Array[Dictionary] = []
var _try_clips: PackedStringArray = []
var _suffix := ""
var _lean := 0.0


func _process(_delta: float) -> void:
	if _focus and _player and _dummy:
		# centrada en el personaje (con armas cuerpo a cuerpo, un poco hacia el muñeco)
		var p := _player.get_global_transform_interpolated().origin
		_focus.global_position = p.lerp(_dummy.global_position, _lean)


func _ready() -> void:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--out="):
			_out = arg.trim_prefix("--out=")
		elif arg.begins_with("--clips="):
			_try_clips = arg.trim_prefix("--clips=").split(",", false)
		elif arg.begins_with("--weapons="):
			_only = arg.trim_prefix("--weapons=").split(",", false)
		elif arg.begins_with("--zoom="):
			_zoom = float(arg.trim_prefix("--zoom="))
		elif arg.begins_with("--side_zoom="):
			_side_zoom = float(arg.trim_prefix("--side_zoom="))
	DirAccess.make_dir_recursive_absolute(_out)
	_run.call_deferred()


func _run() -> void:
	_scene = (load("res://src/world/game_3d.tscn") as PackedScene).instantiate() as Game3D
	add_child(_scene)
	await _wait(0.6)
	(_scene.find_child("MobDirector", true, false) as MobDirector).enabled = false
	var hud := _scene.find_child("HUD", false, false)
	if hud:
		hud.set(&"visible", false) # es un CanvasLayer
	var cycle := _scene.find_child("DayNight", true, false)
	if cycle and cycle.has_method("set_hour"):
		cycle.call("set_hour", 11.0)
	_camera = _scene.find_child("Camera", true, false) as Camera3D
	_camera.set(&"size", _zoom)
	_camera.set(&"_zoom", _zoom)
	_camera.set(&"mouse_lead", 0.0)
	_player = _scene.players.get_node("1") as Player3D
	_dummy = _scene.dummies.get_node("Dummy1") as TrainingDummy3D
	_focus = Node3D.new()
	_scene.add_child(_focus)
	_camera.set(&"target", _focus)
	# cámara de lado: ortográfica, a la altura del pecho, mirando el eje jugador-muñeco de perfil
	_side = Camera3D.new()
	_side.projection = Camera3D.PROJECTION_ORTHOGONAL
	_side.size = _side_zoom
	_side.near = 0.1
	_side.far = 60.0
	_camera.get_parent().add_child(_side)
	_player.max_health = 99999.0
	_player.health = 99999.0
	_player.mastery.unlock_all = true
	_player.give_test_bag()
	var weapons := {}
	for item in [_player.starting_main_hand] + _player.starting_bag + _player.test_bag:
		if item is Weapon3DData:
			weapons[item.id] = item
	for id in _only:
		if not weapons.has(id):
			push_warning("Anim Lab: no está el arma " + id)
			continue
		var w: Weapon3DData = weapons[id]
		_player.equip_weapon_item(w)
		await _wait(0.3)
		# la animación de siempre y luego cada una de --clips (se cambia en el ataque y se deja como estaba)
		var a: Attack3D = w.combo[0]
		var keep := [a.clip, a.recovery_clip]
		for clip in [""] + Array(_try_clips):
			if clip != "":
				a.clip = clip
				a.recovery_clip = ""
			_suffix = "" if clip == "" else "__" + clip
			print(w.display_name, " ", a.clip)
			for view in ["iso", "side"]:
				await _record(w, view)
		a.clip = keep[0]
		a.recovery_clip = keep[1]
	var file := FileAccess.open(_out.path_join("clips.json"), FileAccess.WRITE)
	file.store_string(JSON.stringify(_clips, "\t"))
	file.close()
	print("ANIM LAB OK: %d grabaciones" % _clips.size())
	get_tree().quit()


func _record(w: Weapon3DData, view: String) -> void:
	var ranged := w.kind != Weapon3DData.Kind.MELEE
	var near := 5.5 if ranged else w.reach * 0.5 + 0.7
	_player._cancel_attack()
	_player.global_position = _dummy.global_position + Vector3(0, 0, near)
	_player.velocity = Vector3.ZERO
	_player.aim_target_override = _dummy.global_position
	_player.reset_physics_interpolation()
	_player.stamina = _player.max_stamina
	_player.face(_dummy.global_position)
	_lean = 0.0 if ranged else 0.3
	if view == "side":
		var mid := _player.global_position.lerp(_dummy.global_position, _lean)
		_side.global_position = mid + Vector3(8.0, 1.0, 0.0)
		_side.look_at(mid + Vector3(0, 1.0, 0), Vector3.UP)
		_side.make_current()
	else:
		_camera.make_current()
	await _wait(0.5)
	var dir := _out.path_join("%s%s_%s" % [w.id, _suffix, view])
	DirAccess.make_dir_recursive_absolute(dir)
	var combat := _player.combat
	var frames: Array[Dictionary] = []
	var a: Attack3D = w.combo[0] if not w.combo.is_empty() else null
	var started := false
	var idle_frames := 0
	var n := 0
	# un par de fotogramas quieto antes del clic
	while n < 200:
		if n == 3:
			_player.primary_down()
		elif n == 5:
			_player.primary_up()
		await RenderingServer.frame_post_draw
		var phase := "idle"
		var t := -1.0
		if _player.is_attacking() and combat.attack:
			started = true
			if combat._windup > 0.0:
				phase = "windup"
			else:
				t = combat._time / maxf(combat._length, 0.01)
				var ca := combat.attack
				phase = "windup" if t < ca.hit_time else ("hit" if t <= ca.hit_time + ca.hit_window else "recovery")
		elif started:
			phase = "rest"
			idle_frames += 1
		frames.append({"f": n, "phase": phase, "t": snappedf(t, 0.001)})
		get_viewport().get_texture().get_image().save_png(dir.path_join("%03d.png" % n))
		n += 1
		if idle_frames >= 12:
			break
	_clips.append({
		"weapon": w.id + _suffix, "name": w.display_name + ("" if _suffix == "" else " · " + a.clip), "view": view, "dir": dir.get_file(), "frames": frames,
		"clip": a.clip if a else "", "speed": a.speed if a else 0.0, "windup": a.windup if a else 0.0,
		"hit_time": a.hit_time if a else 0.0, "hit_window": a.hit_window if a else 0.0,
		"recovery_clip": a.recovery_clip if a else "", "attack": a.display_name if a else "",
	})


func _wait(seconds: float) -> void:
	await get_tree().create_timer(seconds, true, false, true).timeout
