extends Node
## Tecla F9 (prueba del arte v2): cambia en directo entre el arte original y el aprobado en `assets_v2/`.
##
## `assets_v2/map.json` (lo escribe `art_upgrade/tools/postprocess.py --approve`) dice qué cambia:
##  - "res://assets/...png" → "res://assets_v2/...png": se cambia esa textura donde salga (texturas de nodos, cajas del
##    tema, materiales de shader: interfaz, iconos, pieles de los bichos...).
##  - "id:A3", "id:P04"...: sprites en grises de las partículas (`fx_sprite_*`, ver FX_SPRITES).
##  - "id:N01" / "id:N02": números de daño (fuente de imagen para `DamageLabel3D`).
## Lo que no tenga versión v2 se queda como está. Al pulsar otra vez F9 se deshace todo.

const MAP_PATH := "res://assets_v2/map.json"
## Partículas: entrada del manifest → forma de `fx_sprite_*` que sustituye (`rays` separa estrella de 4 y de 6).
const FX_SPRITES := {
	"A3": {"shape": 1, "rays": 4}, "P02": {"shape": 1, "rays": 6}, "P08": {"shape": 0}, "P03": {"shape": 2},
	"P04": {"shape": 3, "frames": 4}, "P06": {"shape": 4}, "P05": {"shape": 5, "frames": 4},
	"P10": {"shape": 6}, "P09": {"shape": 7}, "P07": {"shape": 8},
}
const FX_SHADERS := ["fx_sprite_mix.gdshader", "fx_sprite_add.gdshader", "fx_sprite_top.gdshader"]
const DIGITS := "0123456789!+"

## Arte v2 puesto ahora mismo.
var enabled := false

var _textures := {} # ruta original → Texture2D nueva
var _fx := {} # id → Texture2D
var _fonts := {} # "N01"/"N02" → FontFile
var _undo: Array = [] # [objeto, "propiedad" o "shader:parámetro", valor original]
var _seen := {} # objetos ya cambiados (no se cambian dos veces)


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and (event as InputEventKey).keycode == KEY_F9:
		toggle()
		get_viewport().set_input_as_handled()


## Pone o quita el arte v2. Devuelve cuántas cosas ha cambiado.
func toggle() -> int:
	if enabled:
		_restore()
		return 0
	if not _load_map():
		print("Arte v2: no hay nada aprobado todavía (", MAP_PATH, ")")
		return 0
	enabled = true
	_swap_resource(ThemeDB.get_project_theme())
	_visit(get_tree().root)
	get_tree().node_added.connect(_on_node_added)
	print("Arte v2 puesto: %d cambios (F9 para volver)" % _undo.size())
	return _undo.size()


func _load_map() -> bool:
	if not FileAccess.file_exists(MAP_PATH):
		return false
	var map: Variant = JSON.parse_string(FileAccess.get_file_as_string(MAP_PATH))
	if not map is Dictionary:
		return false
	_textures.clear()
	_fx.clear()
	for key: String in map:
		var tex := load(map[key]) as Texture2D if ResourceLoader.exists(map[key]) else null
		if tex == null:
			continue
		if key.begins_with("id:N0"):
			_fonts[key.trim_prefix("id:")] = _digit_font(tex.get_image())
		elif key.begins_with("id:"):
			_fx[key.trim_prefix("id:")] = tex
		else:
			_textures[key] = tex
	return not (_textures.is_empty() and _fx.is_empty() and _fonts.is_empty())


func _restore() -> void:
	if get_tree().node_added.is_connected(_on_node_added):
		get_tree().node_added.disconnect(_on_node_added)
	_undo.reverse()
	for change: Array in _undo:
		if not is_instance_valid(change[0]):
			continue
		var target: Object = change[0]
		var what: String = change[1]
		if what.begins_with("shader:"):
			(target as ShaderMaterial).set_shader_parameter(what.trim_prefix("shader:"), change[2])
		elif what.begins_with("icon:"):
			var parts := what.split(":")
			(target as Theme).set_icon(parts[2], parts[1], change[2])
		else:
			target.set(what, change[2])
	_undo.clear()
	_seen.clear()
	enabled = false
	print("Arte v2 quitado: arte original")


func _on_node_added(node: Node) -> void:
	_swap_node(node)


func _visit(node: Node) -> void:
	_swap_node(node)
	for child in node.get_children():
		_visit(child)


func _change(target: Object, what: String, value: Variant) -> void:
	if what.begins_with("shader:"):
		var param := what.trim_prefix("shader:")
		_undo.append([target, what, (target as ShaderMaterial).get_shader_parameter(param)])
		(target as ShaderMaterial).set_shader_parameter(param, value)
	else:
		_undo.append([target, what, target.get(what)])
		target.set(what, value)


func _swap_node(node: Node) -> void:
	_swap_resource(node)
	if node is GeometryInstance3D:
		var geo := node as GeometryInstance3D
		_swap_resource(geo.material_override)
		if node is MeshInstance3D and (node as MeshInstance3D).mesh:
			var mesh := (node as MeshInstance3D).mesh
			for i in mesh.get_surface_count():
				_swap_resource((node as MeshInstance3D).get_surface_override_material(i))
				_swap_resource(mesh.surface_get_material(i))
		if node is GPUParticles3D or node is CPUParticles3D:
			var m: Variant = node.get("mesh")
			if m is Mesh:
				for i in (m as Mesh).get_surface_count():
					_swap_resource((m as Mesh).surface_get_material(i))
	if node is CanvasItem:
		_swap_resource((node as CanvasItem).material)
	if node is Label3D and not _fonts.is_empty() and node.get_script() and "is_crit" in node:
		var crit: bool = node.get("is_crit")
		var font: FontFile = _fonts.get("N02" if crit and _fonts.has("N02") else "N01")
		if font:
			_change(node, "font", font)
			_change(node, "outline_size", 0)
			_change(node, "texture_filter", BaseMaterial3D.TEXTURE_FILTER_NEAREST)


## Cambia las texturas que tenga un objeto (propiedades, cajas del tema, parámetros de shader).
func _swap_resource(obj: Object) -> void:
	if obj == null or _seen.has(obj):
		return
	_seen[obj] = true
	if obj is ShaderMaterial:
		_swap_shader(obj as ShaderMaterial)
		return
	if obj is Theme:
		var theme := obj as Theme
		for type in theme.get_stylebox_type_list():
			for sb_name in theme.get_stylebox_list(type):
				_swap_resource(theme.get_stylebox(sb_name, type))
		for type in theme.get_icon_type_list():
			for icon_name in theme.get_icon_list(type):
				var icon := theme.get_icon(icon_name, type)
				if icon and _textures.has(icon.resource_path):
					_undo.append([theme, "icon:%s:%s" % [type, icon_name], icon])
					theme.set_icon(icon_name, type, _textures[icon.resource_path])
		return
	for prop in obj.get_property_list():
		if prop.type != TYPE_OBJECT or not (prop.usage & PROPERTY_USAGE_STORAGE):
			continue
		var value: Variant = obj.get(prop.name)
		if value is Texture2D and _textures.has((value as Texture2D).resource_path):
			_change(obj, prop.name, _textures[(value as Texture2D).resource_path])
		elif value is StyleBox:
			_swap_resource(value)


func _swap_shader(mat: ShaderMaterial) -> void:
	if mat.shader == null:
		return
	for u in mat.shader.get_shader_uniform_list():
		var value: Variant = mat.get_shader_parameter(u.name)
		if value is Texture2D and _textures.has((value as Texture2D).resource_path):
			_change(mat, "shader:" + u.name, _textures[(value as Texture2D).resource_path])
	if FX_SHADERS.has(mat.shader.resource_path.get_file()) and not _fx.is_empty():
		var shape: int = mat.get_shader_parameter(&"shape") if mat.get_shader_parameter(&"shape") != null else 0
		var rays: int = mat.get_shader_parameter(&"rays") if mat.get_shader_parameter(&"rays") != null else 4
		for id: String in FX_SPRITES:
			var spec: Dictionary = FX_SPRITES[id]
			if spec.shape != shape or not _fx.has(id) or (spec.has("rays") and spec.rays != rays and _fx.has("P02")):
				continue
			_change(mat, "shader:sprite", _fx[id])
			_change(mat, "shader:sprite_frames", spec.get("frames", 1))
			_change(mat, "shader:use_sprite", true)
			break


## Fuente de imagen con la tira de dígitos "0123456789!+" (celdas iguales, cada signo recortado a su ancho).
func _digit_font(img: Image) -> FontFile:
	img.convert(Image.FORMAT_RGBA8)
	var cell_w := img.get_width() / DIGITS.length()
	var h := img.get_height()
	var size := Vector2i(h, 0)
	var font := FontFile.new()
	font.fixed_size = h
	font.fixed_size_scale_mode = TextServer.FIXED_SIZE_SCALE_ENABLED
	font.set_texture_image(0, size, 0, img)
	font.set_cache_ascent(0, h, h)
	font.set_cache_descent(0, h, 0)
	for i in DIGITS.length():
		var x0 := cell_w
		var x1 := 0
		for x in cell_w:
			for y in h:
				if img.get_pixel(i * cell_w + x, y).a > 0.5:
					x0 = mini(x0, x)
					x1 = maxi(x1, x + 1)
		if x1 <= x0:
			continue
		var glyph := DIGITS.unicode_at(i)
		var rect := Rect2(i * cell_w + x0, 0, x1 - x0, h)
		font.set_glyph_advance(0, h, glyph, Vector2(x1 - x0 + 1, 0))
		font.set_glyph_offset(0, size, glyph, Vector2(0, -h))
		font.set_glyph_size(0, size, glyph, rect.size)
		font.set_glyph_uv_rect(0, size, glyph, rect)
		font.set_glyph_texture_idx(0, size, glyph, 0)
	return font
