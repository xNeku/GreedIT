class_name PickupFeed
extends VBoxContainer
## Lista de lo que vas recogiendo ("+ Hacha · Épico"), en el color de la rareza; cada línea se borra sola.

@export var entry_scene: PackedScene
## Líneas como mucho a la vez.
@export var max_entries := 6


func add(item: ItemData, rarity: RarityData) -> void:
	# los materiales (común, apilables) sin la rareza detrás
	var tail := " · " + rarity.display_name if rarity and item is EquipmentData else ""
	add_text("+ %s%s" % [item.display_name, tail], rarity.color if rarity and item is EquipmentData else Color.TRANSPARENT)


## Una línea cualquiera (subidas de maestría, avisos). `color` transparente = el del tema.
func add_text(text: String, color := Color.TRANSPARENT) -> void:
	var entry := entry_scene.instantiate() as Label
	entry.text = text
	if color.a > 0.0:
		entry.add_theme_color_override(&"font_color", color)
	add_child(entry)
	while get_child_count() > max_entries:
		var oldest := get_child(0)
		remove_child(oldest)
		oldest.queue_free()
