extends Node
## Iconos y vitrina de las armas (necesita render).
##   --icons=carpeta   saca el icono 48x48 de cada arma (fondo transparente) en esa carpeta y sale.
##   --only=a,b        solo esas armas (por id).
##   (sin --icons)     vitrina: las armas girando en fila, para grabarla con Movie Maker (--write-movie).
## Uso:   godot --path . res://tests/weapon_shots.tscn -- --icons=res://assets/ui/icons --only=rifle_caza_cutre,arco_madera

const ITEMS := "res://src/equipment/items/"
const ICON_SIZE := 48

var _only: PackedStringArray = []


func _ready() -> void:
	var icons := ""
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--icons="):
			icons = arg.trim_prefix("--icons=")
		elif arg.begins_with("--only="):
			_only = arg.trim_prefix("--only=").split(",")
	if icons != "":
		_icons.call_deferred(icons)
	else:
		_showcase.call_deferred()


func _weapons() -> Array[Weapon3DData]:
	var list: Array[Weapon3DData] = []
	for file in DirAccess.get_files_at(ITEMS):
		if not file.ends_with(".tres"):
			continue
		var w := load(ITEMS + file) as Weapon3DData
		if w and w.scene and (_only.is_empty() or _only.has(String(w.id))):
			list.append(w)
	return list


## Un mundo pequeño con luz para enseñar un modelo.
func _stage(size: Vector2i, transparent: bool) -> SubViewport:
	var vp := SubViewport.new()
	vp.size = size
	vp.transparent_bg = transparent
	vp.own_world_3d = true
	vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	add_child(vp)
	var env := WorldEnvironment.new()
	env.environment = Environment.new()
	env.environment.background_mode = Environment.BG_CLEAR_COLOR if transparent else Environment.BG_COLOR
	env.environment.background_color = Color(0.11, 0.1, 0.12)
	env.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.environment.ambient_light_color = Color(0.8, 0.8, 0.86)
	vp.add_child(env)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-50, -35, 0)
	sun.light_energy = 2.0
	vp.add_child(sun)
	var cam := Camera3D.new()
	cam.name = "Camera"
	cam.projection = Camera3D.PROJECTION_ORTHOGONAL
	cam.position = Vector3(0, 0, 10)
	vp.add_child(cam)
	return vp


## El modelo en diagonal, como los iconos de siempre: hojas de abajo-izquierda a arriba-derecha, cañones a la derecha.
func _pose(w: Weapon3DData) -> Node3D:
	var pivot := Node3D.new()
	var model := w.scene.instantiate() as Node3D
	pivot.add_child(model)
	if w.kind == Weapon3DData.Kind.MELEE:
		model.rotation_degrees = Vector3(0, 30, -45)
	else:
		model.rotation_degrees = Vector3(0, 90, 0) # +Z (cañón) hacia la derecha
		pivot.rotation_degrees = Vector3(0, 0, 25)
	return pivot


func _bounds(root: Node3D) -> AABB:
	var box := AABB()
	var first := true
	for node in root.find_children("*", "MeshInstance3D", true, false):
		var mi := node as MeshInstance3D
		var a := mi.global_transform * mi.get_aabb()
		box = a if first else box.merge(a)
		first = false
	return box


func _icons(dir: String) -> void:
	var vp := _stage(Vector2i(ICON_SIZE, ICON_SIZE), true)
	var cam := vp.get_node("Camera") as Camera3D
	for w in _weapons():
		var pivot := _pose(w)
		vp.add_child(pivot)
		await get_tree().process_frame
		var box := _bounds(pivot)
		pivot.position = -box.get_center()
		cam.size = maxf(box.size.x, box.size.y) * 1.08
		await RenderingServer.frame_post_draw
		await RenderingServer.frame_post_draw
		var img := vp.get_texture().get_image()
		img.save_png(dir.path_join("%s.png" % w.id))
		print("icono: ", w.id)
		pivot.queue_free()
		await get_tree().process_frame
	get_tree().quit()


func _showcase() -> void:
	var weapons := _weapons()
	var vp := _stage(Vector2i(get_viewport().get_visible_rect().size), false)
	var view := TextureRect.new()
	view.texture = vp.get_texture()
	view.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(view)
	var cam := vp.get_node("Camera") as Camera3D
	cam.size = 2.4
	cam.position = Vector3(0, 0.25, 10)
	cam.rotation_degrees = Vector3(-8, 0, 0)
	for w in weapons:
		var pivot := Node3D.new()
		var model := w.scene.instantiate() as Node3D
		pivot.add_child(model)
		vp.add_child(pivot)
		await get_tree().process_frame
		model.position = -_bounds(model).get_center()
		var label := Label3D.new()
		label.text = w.display_name
		label.pixel_size = 0.004
		label.position = Vector3(0, -1.0, 0)
		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		vp.add_child(label)
		var t := 0.0
		while t < 4.0:
			t += get_process_delta_time()
			pivot.rotation.y = t * TAU / 4.0
			pivot.rotation.x = sin(t * 1.5) * 0.15
			await get_tree().process_frame
		print("vitrina: ", w.id)
		pivot.queue_free()
		label.queue_free()
	get_tree().quit()
