class_name LootLabels
extends Control
## Nombres de los objetos del suelo, estilo Diablo: nítidos (en el HUD, no en el mundo pixelado), en el color de su
## rareza y sin pisarse (si chocan, el de más atrás sube).

@export var label_scene: PackedScene

## La vista del mundo (para pasar de posición 3D a la pantalla). La pone el HUD.
var pixel_view: PixelView
var _labels := {} # LootDrop -> LootLabel


func _process(_delta: float) -> void:
	if pixel_view == null:
		return
	var drops := get_tree().get_nodes_in_group(&"loot_drops")
	if drops.is_empty() and _labels.is_empty():
		return
	var cam := pixel_view.world.get_camera_3d()
	var to_canvas := pixel_view.get_global_transform()
	var alive := {}
	var entries: Array = []
	for node in drops:
		var drop := node as LootDrop
		if cam == null or not drop.landed or drop.taken or drop.item == null:
			continue
		var point := drop.label_point()
		if cam.is_position_behind(point):
			continue
		var label := _labels.get(drop) as LootLabel
		if label == null:
			label = label_scene.instantiate() as LootLabel
			add_child(label)
			label.setup(drop.item.display_name, drop.rarity)
			_labels[drop] = label
		alive[drop] = true
		entries.append([to_canvas * cam.unproject_position(point), label])
	# de abajo arriba: los de delante se quedan en su sitio y los de detrás suben si chocan
	entries.sort_custom(func(a: Array, b: Array) -> bool: return a[0].y > b[0].y)
	var placed: Array[Rect2] = []
	for entry: Array in entries:
		var label := entry[1] as LootLabel
		var rect := Rect2(entry[0] - Vector2(label.size.x * 0.5, label.size.y), label.size)
		for attempt in 12:
			var hit := false
			for other in placed:
				if other.grow(0.5).intersects(rect):
					rect.position.y = other.position.y - rect.size.y - 1.0
					hit = true
			if not hit:
				break
		placed.append(rect)
		label.position = rect.position.round()
	for drop: Variant in _labels.keys():
		if not alive.has(drop):
			(_labels[drop] as LootLabel).queue_free()
			_labels.erase(drop)
