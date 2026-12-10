class_name LootLabel
extends PanelContainer
## Nombre de un objeto del suelo, en el color de su rareza (lo coloca `LootLabels`).

@onready var text: Label = $Text

var _pulse := false
var _time := 0.0


func setup(item_name: String, rarity: RarityData) -> void:
	text.text = item_name
	text.add_theme_color_override(&"font_color", rarity.color)
	var box := get_theme_stylebox(&"panel").duplicate() as StyleBoxFlat
	# borde del color de la rareza solo en las que brillan en el suelo
	box.border_color = rarity.color if rarity.ring_size > 0.0 or rarity.beam_height > 0.0 else Color(0, 0, 0, 0)
	add_theme_stylebox_override(&"panel", box)
	_pulse = rarity.label_pulse
	scale = Vector2(0.4, 0.4)
	create_tween().tween_property(self, "scale", Vector2.ONE, 0.25).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)


func _process(delta: float) -> void:
	pivot_offset = size * 0.5
	_time += delta
	if _pulse and _time > 0.3:
		scale = Vector2.ONE * (1.0 + 0.07 * sin(_time * 5.0))
