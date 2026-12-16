class_name MasteryPanel
extends Control
## Maestro de armas (tecla K): la familia del arma que llevas, su nivel y experiencia, tus casillas de combo y las
## piezas (golpes del combo) que tienes desbloqueadas. No hay combos recomendados: tú pones las piezas en orden.
## Clic en una pieza = la pone en la siguiente casilla libre; clic en una casilla = la quita.

@export var piece_scene: PackedScene

var player: Player3D


func _ready() -> void:
	hide()
	visibility_changed.connect(func() -> void:
		if visible:
			refresh())


func set_player(new_player: Player3D) -> void:
	player = new_player
	player.mastery.changed.connect(_refresh_if_visible)
	player.weapon_changed.connect(func(_w: Weapon3DData) -> void: _refresh_if_visible())
	player.combat.stance_changed.connect(func(_i: int, _m: Weapon3DData) -> void: _refresh_if_visible())


func _refresh_if_visible() -> void:
	if visible:
		refresh()


func refresh() -> void:
	if player == null:
		return
	var weapon := player.current_weapon
	var mastery := player.mastery
	var stance := player.combat.stance
	var moves := player.combat.moves
	for box: Control in [%Slots, %Pieces]:
		for child in box.get_children():
			child.queue_free()
	if weapon == null or weapon.family == null or moves == null:
		%Family.text = weapon.display_name if weapon else "Sin arma"
		%Level.text = "Esta arma no tiene familia: todo abierto"
		%Xp.value = 0.0
		%Extras.text = ""
		return
	var family := weapon.family
	var level := mastery.level_of(family)
	%Family.text = "%s · %s" % [family.display_name, weapon.display_name]
	if level >= family.max_level:
		%Level.text = "Nivel %d (máximo)" % level
		%Xp.value = 1.0
	else:
		var need := family.xp_to_next(level)
		%Level.text = "Nivel %d · %d / %d" % [level, mastery.xp_of(family), need]
		%Xp.value = float(mastery.xp_of(family)) / need
	# casillas: las piezas puestas y las que quedan libres
	var chain := mastery.loadout(weapon, stance)
	var slots := mastery.slots_for(family)
	var used := 0
	for at in chain.size():
		var i := chain[at]
		var a := moves.combo[i]
		var piece := _piece(%Slots)
		piece.index = i
		piece.at = at
		piece.setup("%d. %s" % [at + 1, _name(a, i)], "Clic: quitar del combo" if chain.size() > 1 else "", chain.size() > 1)
		piece.pressed.connect(func() -> void: mastery.remove_piece(weapon, stance, piece.at))
		used += a.slot_cost
	for k in slots - used:
		_piece(%Slots).setup("· libre ·", "Pon aquí una pieza de abajo", false)
	%SlotsLabel.text = "Casillas de combo (%d / %d)" % [used, slots]
	# piezas: todos los golpes del combo del arma (los bloqueados dicen a qué nivel salen)
	for i in moves.combo.size():
		var a := moves.combo[i]
		var piece := _piece(%Pieces)
		piece.index = i
		var need := WeaponMastery.piece_level(a, i)
		if need > level:
			piece.setup("%s (nv %d)" % [_name(a, i), need], "Se desbloquea a nivel %d" % need, false)
		else:
			var fits := used + a.slot_cost <= slots
			var cost := " · ocupa %d" % a.slot_cost if a.slot_cost > 1 else ""
			piece.setup(_name(a, i), ("Clic: añadir al combo" if fits else "No quedan casillas") + cost, fits)
			piece.pressed.connect(func() -> void: mastery.add_piece(weapon, stance, piece.index))
	# extras que abre el nivel
	var lines: PackedStringArray = []
	lines.append(_extra("Mantener clic izquierdo", family.hold_level, level))
	lines.append(_extra("Clic derecho avanzado", family.alt_extra_level, level))
	if moves.nth_attack:
		lines.append(_extra("Especial cada %d golpes" % moves.nth_every, family.nth_level, level))
	if not weapon.stances.is_empty():
		lines.append(_extra("Posturas (1, 2, 3)", family.stance_level, level))
	if not weapon.sequences.is_empty():
		lines.append(_extra("Secuencias", family.sequence_level, level))
	%Extras.text = "\n".join(lines)


func _piece(parent: Control) -> MasteryPiece:
	var piece := piece_scene.instantiate() as MasteryPiece
	parent.add_child(piece)
	return piece


func _name(a: Attack3D, i: int) -> String:
	return a.display_name if a.display_name != "" else "Golpe %d" % (i + 1)


func _extra(text: String, need: int, level: int) -> String:
	return ("✓ " if level >= need else "· ") + text + ("" if level >= need else " (nivel %d)" % need)
