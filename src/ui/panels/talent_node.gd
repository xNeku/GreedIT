class_name TalentNode
extends Control
## Nodo de un talento en su rama: icono en un marco de hierro (de latón al máximo), rango abajo a la derecha y
## parpadeo suave cuando se puede aprender. Clic = aprender, clic derecho = quitar (avisa al panel).

signal learn_requested(node: TalentNode)
signal unlearn_requested(node: TalentNode)

@export var frame_iron: Texture2D
@export var frame_gold: Texture2D
@export var capstone_iron: Texture2D
@export var capstone_gold: Texture2D

@onready var frame: TextureRect = $Frame
@onready var icon_rect: TextureRect = $Icon
@onready var rank_label: Label = $Rank

var talent: TalentData
var tree: TalentTree
var player: Player3D
var _available := false
var _time := 0.0


func setup(new_talent: TalentData, new_tree: TalentTree, new_player: Player3D) -> void:
	talent = new_talent
	tree = new_tree
	player = new_player
	size = Vector2(30, 30) if talent.capstone else Vector2(26, 26)
	pivot_offset = size * 0.5
	icon_rect.texture = talent.icon
	tooltip_text = " "
	refresh()


func refresh() -> void:
	var rank := player.talent_rank(talent)
	var maxed := rank >= talent.max_rank
	_available = player.can_learn(talent)
	if talent.capstone:
		frame.texture = capstone_gold if maxed else capstone_iron
	else:
		frame.texture = frame_gold if maxed else frame_iron
	if rank > 0:
		icon_rect.modulate = Color.WHITE
	elif _available or player.talent_unlocked(talent):
		icon_rect.modulate = Color(0.62, 0.6, 0.58)
	else:
		icon_rect.modulate = Color(0.26, 0.25, 0.25)
	rank_label.text = "%d/%d" % [rank, talent.max_rank]
	if maxed:
		rank_label.add_theme_color_override(&"font_color", Color(0.95, 0.8, 0.42))
	elif rank > 0:
		rank_label.add_theme_color_override(&"font_color", tree.color.lightened(0.35))
	else:
		rank_label.add_theme_color_override(&"font_color", Color(0.5, 0.47, 0.42))
	frame.self_modulate = Color.WHITE
	set_process(_available)


func _process(delta: float) -> void:
	_time += delta
	var t := 0.5 + 0.5 * sin(_time * 4.0)
	frame.self_modulate = Color.WHITE.lerp(tree.color.lightened(0.5) * 1.5, t * 0.8)


## Pequeño salto al aprender.
func pop() -> void:
	scale = Vector2.ONE * 1.25
	create_tween().tween_property(self, ^"scale", Vector2.ONE, 0.18).set_trans(Tween.TRANS_BACK)


func _gui_input(event: InputEvent) -> void:
	var mb := event as InputEventMouseButton
	if mb == null or not mb.pressed:
		return
	if mb.button_index == MOUSE_BUTTON_LEFT:
		learn_requested.emit(self)
		accept_event()
	elif mb.button_index == MOUSE_BUTTON_RIGHT:
		unlearn_requested.emit(self)
		accept_event()


func _make_custom_tooltip(_for_text: String) -> Object:
	return TalentTooltip.make(talent, tree, player)
