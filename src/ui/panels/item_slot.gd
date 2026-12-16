class_name ItemSlot
extends Control
## Hueco de objeto (equipo o bolsa): marco hundido, brillo del color de la rareza, silueta cuando está vacío.
## Se puede arrastrar a otro hueco; clic derecho (o doble clic) avisa con `activated`. El panel decide qué hacer.

signal activated(slot: ItemSlot)
signal dropped(from: ItemSlot, to: ItemSlot)

## Ranura de equipo (`Player3D.EQUIP_SLOTS`); vacía = hueco de la bolsa.
@export var slot_id: StringName = &""
## Nombre de la ranura (sale en la ayuda cuando está vacía).
@export var display_name := ""
## Silueta que se ve cuando está vacía.
@export var ghost_icon: Texture2D
## Solo se mira (p. ej. el hechizo): no se arrastra ni se suelta nada aquí.
@export var read_only := false

@onready var glow: NinePatchRect = $Glow
@onready var ghost: TextureRect = $Ghost
@onready var icon_rect: TextureRect = $Icon
@onready var hover: NinePatchRect = $Hover
@onready var count_label: Label = %Count

## Índice en la bolsa (-1 en las ranuras de equipo).
var bag_index := -1
## {"item": ItemData, "rarity": RarityData} o vacío.
var entry: Dictionary = {}
## Función del panel que dice si se puede soltar `from` aquí: func(from: ItemSlot, to: ItemSlot) -> bool.
var can_drop: Callable
## Texto extra de la ayuda (p. ej. "Clic derecho: equipar").
var hint := ""


func _ready() -> void:
	ghost.texture = ghost_icon
	hover.hide()
	mouse_entered.connect(hover.show)
	mouse_exited.connect(hover.hide)
	set_entry({})


func set_entry(new_entry: Dictionary) -> void:
	entry = new_entry
	var item: ItemData = entry.get("item")
	var rarity: RarityData = entry.get("rarity")
	icon_rect.texture = item.icon if item else null
	ghost.visible = item == null
	glow.visible = item != null and rarity != null and rarity.weight < 50.0
	if rarity:
		glow.self_modulate = rarity.color
	var count := int(entry.get("count", 1))
	count_label.visible = item != null and count > 1
	count_label.text = str(count)
	tooltip_text = " " if (item or display_name != "") else ""


func _gui_input(event: InputEvent) -> void:
	var mb := event as InputEventMouseButton
	if mb and mb.pressed and (mb.button_index == MOUSE_BUTTON_RIGHT or (mb.button_index == MOUSE_BUTTON_LEFT and mb.double_click)):
		if entry and not read_only:
			activated.emit(self)
		accept_event()


func _get_drag_data(_at: Vector2) -> Variant:
	if entry.is_empty() or read_only:
		return null
	var preview := TextureRect.new()
	preview.texture = icon_rect.texture
	preview.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	preview.size = Vector2(16, 16)
	preview.position = -preview.size * 0.5
	var holder := Control.new()
	holder.add_child(preview)
	set_drag_preview(holder)
	return {"item_slot": self}


func _can_drop_data(_at: Vector2, data: Variant) -> bool:
	if read_only or not (data is Dictionary) or not data.has("item_slot"):
		return false
	var from: ItemSlot = data.item_slot
	return from != self and (not can_drop.is_valid() or can_drop.call(from, self))


func _drop_data(_at: Vector2, data: Variant) -> void:
	dropped.emit(data.item_slot, self)


func _make_custom_tooltip(_for_text: String) -> Object:
	return ItemTooltip.make(entry, display_name, hint)
