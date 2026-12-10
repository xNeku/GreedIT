class_name CharacterPanel
extends Control
## Panel del personaje (tecla C): el equipo alrededor del muñeco (que gira arrastrando), la bolsa y las
## estadísticas. Clic derecho o doble clic equipa / quita; también se puede arrastrar entre huecos.
## Todo pasa en el ordenador del jugador (`Player3D.equip_from_bag`, `unequip`...); las manos viajan por red solas.

## Escena de cada hueco de la bolsa.
@export var slot_scene: PackedScene
## Velocidad de giro del muñeco al arrastrar (radianes por unidad).
@export var doll_drag_speed := 0.03

@onready var bag_grid: GridContainer = %BagGrid
@onready var bag_count: Label = %BagCount
@onready var doll_root: Node3D = %DollRoot
@onready var doll_view: SubViewportContainer = %DollView

var player: Player3D
var _equip_slots: Array[ItemSlot] = []
var _bag_slots: Array[ItemSlot] = []
var _doll: Avatar3D
var _dragging_doll := false


func _ready() -> void:
	hide()
	for slot in find_children("*", "ItemSlot", true, false):
		var item_slot := slot as ItemSlot
		if item_slot.slot_id != &"":
			_equip_slots.append(item_slot)
			_connect_slot(item_slot)
	visibility_changed.connect(_on_visibility_changed)
	doll_view.gui_input.connect(_on_doll_input)


func set_player(new_player: Player3D) -> void:
	player = new_player
	for i in player.bag_size:
		var slot := slot_scene.instantiate() as ItemSlot
		slot.bag_index = i
		bag_grid.add_child(slot)
		_bag_slots.append(slot)
		_connect_slot(slot)
	player.inventory_changed.connect(_refresh_if_open)
	player.stats_changed.connect(_refresh_if_open)
	player.spell_changed.connect(func(_s: Spell3DData) -> void: _refresh_if_open())
	player.xp_changed.connect(func(_l: int, _x: int, _n: int) -> void: _refresh_if_open())


func _connect_slot(slot: ItemSlot) -> void:
	slot.can_drop = _can_drop
	slot.activated.connect(_on_slot_activated)
	slot.dropped.connect(_on_slot_dropped)


func _on_visibility_changed() -> void:
	doll_root.process_mode = Node.PROCESS_MODE_INHERIT if visible else Node.PROCESS_MODE_DISABLED
	if visible:
		refresh()


func _refresh_if_open() -> void:
	if visible:
		refresh()


func refresh() -> void:
	if player == null:
		return
	for slot in _equip_slots:
		if slot.slot_id == &"spell":
			slot.set_entry({"item": player.spell} if player.spell else {})
			slot.hint = "Rueda del ratón: cambiar de hechizo"
		else:
			slot.set_entry(player.equipment.get(slot.slot_id, {}))
			slot.hint = "Clic derecho: quitar"
	for slot in _bag_slots:
		var i := slot.bag_index
		slot.set_entry(player.inventory[i] if i < player.inventory.size() else {})
		var item: ItemData = slot.entry.get("item")
		slot.hint = "Clic derecho: equipar" if item and Player3D.slot_for(item) != &"" else ""
	bag_count.text = "%d / %d" % [player.inventory.size(), player.bag_size]
	_refresh_stats()
	_dress_doll()


func _refresh_stats() -> void:
	var w := player.current_weapon
	%LevelValue.text = str(player.level)
	%XpValue.text = "%d / %d" % [player.xp, player.xp_to_next()]
	%HealthValue.text = str(roundi(player.max_health))
	%ManaValue.text = str(roundi(player.max_mana))
	%StaminaValue.text = str(roundi(player.max_stamina))
	%DamageValue.text = str(roundi(w.base_damage * (1.0 + player.stat(&"damage_pct")))) if w else "-"
	%CritValue.text = "%d %%" % roundi(((w.crit_chance if w else 0.0) + player.stat(&"crit_chance")) * 100.0)
	%AttackSpeedValue.text = "%+d %%" % roundi(player.stat(&"attack_speed_pct") * 100.0)
	%SpeedValue.text = "%+d %%" % roundi(player.stat(&"move_speed_pct") * 100.0)
	%LegacyValue.text = str(player.legacy_points)


# --- Mover objetos ------------------------------------------------------------------------------------

func _can_drop(from: ItemSlot, to: ItemSlot) -> bool:
	var item: ItemData = from.entry.get("item")
	if to.slot_id != &"":
		return from.slot_id == &"" and player.can_equip(item, to.slot_id)
	return true # a la bolsa: siempre (ordenar o quitarse algo)


func _on_slot_activated(slot: ItemSlot) -> void:
	if slot.slot_id != &"":
		player.unequip(slot.slot_id)
	else:
		player.equip_from_bag(slot.bag_index)


func _on_slot_dropped(from: ItemSlot, to: ItemSlot) -> void:
	if to.slot_id != &"":
		player.equip_from_bag(from.bag_index)
	elif from.slot_id != &"":
		player.unequip(from.slot_id, mini(to.bag_index, player.inventory.size()))
	else:
		player.move_in_bag(from.bag_index, mini(to.bag_index, player.inventory.size() - 1))


# --- Muñeco --------------------------------------------------------------------------------------------

func _dress_doll() -> void:
	if _doll == null:
		_doll = player.avatar_scene.instantiate() as Avatar3D
		doll_root.add_child(_doll)
	var weapon := player.current_weapon
	_doll.equip(weapon)
	_doll.unequip(EquipmentData.Slot.OFF_HAND)
	var off: Dictionary = player.equipment.get(&"off_hand", {})
	if weapon.offhand_scene:
		var offhand := EquipmentData.new()
		offhand.slot = EquipmentData.Slot.OFF_HAND
		offhand.scene = weapon.offhand_scene
		_doll.equip(offhand)
	elif off and weapon.allows_shield:
		_doll.equip(off.item)
	_doll.play(weapon.idle_clip, 1.0)


func _on_doll_input(event: InputEvent) -> void:
	var mb := event as InputEventMouseButton
	if mb and mb.button_index == MOUSE_BUTTON_LEFT:
		_dragging_doll = mb.pressed
	var motion := event as InputEventMouseMotion
	if motion and _dragging_doll:
		doll_root.rotation.y += motion.relative.x * doll_drag_speed
