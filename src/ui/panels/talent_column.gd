class_name TalentColumn
extends Control
## Una rama del árbol de Legado: fondo con su árbol teñido, cabecera con el nombre y los puntos, y los talentos
## colocados por fila y columna (`TalentData.row`/`column`) unidos por líneas que se encienden al cumplirse.

signal learn_requested(node: TalentNode)
signal unlearn_requested(node: TalentNode)

@export var tree: TalentTree
@export var node_scene: PackedScene
## Altura de la primera fila y distancia entre filas y columnas (en unidades de la UI).
@export var top := 44
@export var row_height := 54
@export var column_spacing := 36

@onready var links: Control = $Links
@onready var nodes_holder: Control = $Nodes

var player: Player3D
var _nodes: Dictionary[TalentData, TalentNode] = {}


func _ready() -> void:
	links.draw.connect(_draw_links)
	if tree:
		$Bg.color = tree.color.darkened(0.88)
		$Art.texture = tree.background
		$Art.self_modulate = Color(tree.color, 0.18)
		%TreeName.text = tree.display_name
		%TreeName.add_theme_color_override(&"font_color", tree.color.lightened(0.35))


func setup(new_player: Player3D) -> void:
	player = new_player
	for talent in tree.talents:
		var node := node_scene.instantiate() as TalentNode
		nodes_holder.add_child(node)
		node.setup(talent, tree, player)
		node.position = (_center(talent) - node.size * 0.5).round()
		node.learn_requested.connect(learn_requested.emit)
		node.unlearn_requested.connect(unlearn_requested.emit)
		_nodes[talent] = node
	refresh()


func refresh() -> void:
	if player == null:
		return
	for node in _nodes.values():
		node.refresh()
	%TreePoints.text = str(player.tree_points(tree))
	links.queue_redraw()


func _center(talent: TalentData) -> Vector2:
	return Vector2(roundf(size.x * 0.5) + (talent.column - 1) * column_spacing, top + talent.row * row_height)


func _draw_links() -> void:
	if player == null:
		return
	var dark := Color(0.13, 0.12, 0.11)
	var lit := tree.color.lightened(0.15)
	for talent in tree.talents:
		for parent in talent.requires:
			if not _nodes.has(parent):
				continue
			var on := player.talent_rank(parent) >= parent.max_rank
			var a := _center(parent) + Vector2(0, _nodes[parent].size.y * 0.5)
			var b := _center(talent) - Vector2(0, _nodes[talent].size.y * 0.5)
			var mid_y := roundf((a.y + b.y) * 0.5)
			var path: Array[Vector2] = [a, Vector2(a.x, mid_y), Vector2(b.x, mid_y), b]
			for i in path.size() - 1:
				_segment(path[i], path[i + 1], 2, Color(0.02, 0.02, 0.02))
			for i in path.size() - 1:
				_segment(path[i], path[i + 1], 1, lit if on else dark)
	# puntos que pide cada fila, a la izquierda
	var font := get_theme_default_font()
	var spent := player.tree_points(tree)
	for row in range(1, 4):
		var need := row * tree.points_per_row
		var used := false
		for talent in tree.talents:
			used = used or talent.row == row
		if not used:
			continue
		var y := top + row * row_height + 4
		var color := Color(0.4, 0.37, 0.33) if spent >= need else Color(0.62, 0.3, 0.24)
		links.draw_string(font, Vector2(7, y), str(need), HORIZONTAL_ALIGNMENT_LEFT, -1, 10, color)


## Línea recta de píxeles (horizontal o vertical) de grosor 2*half.
func _segment(a: Vector2, b: Vector2, half: int, color: Color) -> void:
	var r := Rect2(a.min(b), (b - a).abs())
	r = r.grow(half)
	links.draw_rect(Rect2(r.position.round(), r.size.round()), color)
