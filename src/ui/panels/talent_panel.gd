class_name TalentPanel
extends Control
## Árbol de Legado (tecla T): las 4 ramas una al lado de otra, los puntos que te quedan arriba.
## Clic = aprender (gasta 1 punto), clic derecho = quitar (de momento gratis, para probar).

@onready var columns: Array[TalentColumn] = []

var player: Player3D


func _ready() -> void:
	hide()
	for child in %Columns.get_children():
		if child is TalentColumn:
			columns.append(child)
	visibility_changed.connect(func() -> void:
		if visible:
			refresh())


func set_player(new_player: Player3D) -> void:
	player = new_player
	for column in columns:
		column.setup(player)
		column.learn_requested.connect(_on_learn)
		column.unlearn_requested.connect(_on_unlearn)
	player.stats_changed.connect(func() -> void:
		if visible:
			refresh())


func refresh() -> void:
	if player == null:
		return
	for column in columns:
		column.refresh()
	%Points.text = "Puntos: %d" % player.legacy_points
	%Points.add_theme_color_override(&"font_color", Color(0.95, 0.8, 0.42) if player.legacy_points > 0 \
		else Color(0.58, 0.53, 0.46))


func _on_learn(node: TalentNode) -> void:
	if player.learn_talent(node.talent):
		node.pop()
	refresh()


func _on_unlearn(node: TalentNode) -> void:
	player.unlearn_talent(node.talent)
	refresh()
