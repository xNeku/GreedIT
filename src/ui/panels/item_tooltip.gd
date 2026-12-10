class_name ItemTooltip
extends VBoxContainer
## Ayuda de un objeto al pasar el ratón: nombre en el color de su rareza, tipo, números del arma y descripción.

const SCENE := preload("res://src/ui/panels/item_tooltip.tscn")


static func make(entry: Dictionary, slot_name: String, hint: String) -> ItemTooltip:
	var tip := SCENE.instantiate() as ItemTooltip
	tip.fill(entry, slot_name, hint)
	return tip


func fill(entry: Dictionary, slot_name: String, hint: String) -> void:
	var item: ItemData = entry.get("item")
	var rarity: RarityData = entry.get("rarity")
	var name_label: Label = %Name
	var kind: Label = %Kind
	var stats: Label = %Stats
	var desc: Label = %Description
	var hint_label: Label = %Hint
	if item == null:
		name_label.text = slot_name
		kind.text = "Vacío"
		stats.hide()
		desc.hide()
		hint_label.hide()
		return
	name_label.text = item.display_name
	name_label.add_theme_color_override(&"font_color", rarity.color if rarity else Color(0.85, 0.79, 0.66))
	var kind_text := _kind_name(item)
	kind.text = "%s · %s" % [kind_text, rarity.display_name] if rarity else kind_text
	var lines := PackedStringArray()
	var weapon := item as Weapon3DData
	if weapon:
		lines.append("Daño: %d" % roundi(weapon.base_damage))
		lines.append("Crítico: %d %% (x%.1f)" % [roundi(weapon.crit_chance * 100.0), weapon.crit_multiplier])
		lines.append("Alcance: %.1f m" % weapon.reach)
	var spell := item as Spell3DData
	if spell:
		lines.append("Daño: %d" % roundi(spell.base_damage))
		lines.append("Maná: %d · espera %.1f s" % [roundi(spell.mana_cost), spell.cooldown])
	stats.text = "\n".join(lines)
	stats.visible = not lines.is_empty()
	var text := item.description
	if weapon and weapon.moves_hint != "":
		text = weapon.moves_hint if text == "" else text + "\n" + weapon.moves_hint
	desc.text = text
	desc.visible = text != ""
	hint_label.text = hint
	hint_label.visible = hint != ""


static func _kind_name(item: ItemData) -> String:
	if item is Weapon3DData:
		return "Arma"
	if item is Spell3DData:
		return "Hechizo"
	if item is EquipmentData:
		match (item as EquipmentData).slot:
			EquipmentData.Slot.OFF_HAND:
				return "Mano izquierda"
			EquipmentData.Slot.HEAD:
				return "Cabeza"
			EquipmentData.Slot.CHEST:
				return "Pecho"
			EquipmentData.Slot.BACK:
				return "Capa"
		return "Equipo"
	return "Objeto"
