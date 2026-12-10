class_name PickupFeed
extends VBoxContainer
## Lista de lo que vas recogiendo ("+ Hacha · Épico"), en el color de la rareza; cada línea se borra sola.

@export var entry_scene: PackedScene
## Líneas como mucho a la vez.
@export var max_entries := 6


func add(item: ItemData, rarity: RarityData) -> void:
	var entry := entry_scene.instantiate() as Label
	entry.text = "+ %s · %s" % [item.display_name, rarity.display_name if rarity else ""]
	if rarity:
		entry.add_theme_color_override(&"font_color", rarity.color)
	add_child(entry)
	while get_child_count() > max_entries:
		var oldest := get_child(0)
		remove_child(oldest)
		oldest.queue_free()
