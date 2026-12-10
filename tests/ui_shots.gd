extends Node
## Capturas de la interfaz (necesita render, no --headless): HUD lleno y gastado, panel del personaje con la bolsa,
## árbol de Legado con puntos puestos y las ayudas de objeto y talento.
## Uso:   godot --path . res://tests/ui_shots.tscn -- --shots=/ruta/carpeta

var _dir := "user://ui_shots"
var _scene: Game3D


func _ready() -> void:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--shots="):
			_dir = arg.trim_prefix("--shots=")
	DirAccess.make_dir_recursive_absolute(_dir)
	_run.call_deferred()


func _run() -> void:
	_scene = (load("res://src/world/game_3d.tscn") as PackedScene).instantiate() as Game3D
	add_child(_scene)
	await _wait(0.6)
	var player := _scene.players.get_node("1") as Player3D
	var hud := _scene.hud
	(_scene.find_child("MobDirector", true, false) as MobDirector).enabled = false
	player.global_position = Vector3(-4, 0.2, 5)
	await _wait(0.5)
	# HUD a medias: experiencia, vida, maná, estamina y una racha de golpes
	player.gain_xp.rpc_id(1, player.xp_to_next())
	player.gain_xp.rpc_id(1, player.xp_to_next())
	player.gain_xp.rpc_id(1, player.xp_to_next())
	player.gain_xp.rpc_id(1, int(player.xp_to_next() * 0.55))
	await _wait(1.5)
	await _shot("ui_0_hud_full")
	player.health = player.max_health * 0.42
	player.health_changed.emit(player.health, player.max_health)
	player.mana = player.max_mana * 0.65
	player.mana_changed.emit(player.mana, player.max_mana)
	player.spend_stamina(45.0)
	for i in 7:
		player.register_hit()
	await _wait(0.9)
	await _shot("ui_1_hud_used")
	# panel del personaje con algo de botín en la bolsa
	var loot := _scene.find_child("LootDirector", true, false) as LootDirector
	var rarity_paths := []
	for r in loot.rarities:
		rarity_paths.append(r.resource_path)
	var items := loot.default_table.items
	for i in 6:
		player.receive_item.rpc_id(1, items[i % items.size()].resource_path, rarity_paths[(i + 1) % rarity_paths.size()])
	hud.character_panel.show()
	await _wait(0.6)
	await _shot("ui_2_character")
	# ayuda de un objeto (se pinta a mano: no hay ratón)
	var slot := hud.character_panel.bag_grid.get_child(6) as ItemSlot
	var tip := _tooltip(slot._make_custom_tooltip("") as Control, slot.global_position + Vector2(20, 18))
	await _wait(0.2)
	await _shot("ui_3_item_tooltip")
	tip.queue_free()
	hud.character_panel.hide()
	# árbol de Legado con puntos puestos
	player.legacy_points += 8
	var trees := player.legacy_trees
	for t in [trees[0].talents[0], trees[0].talents[0], trees[0].talents[1], trees[0].talents[1], trees[0].talents[1],
			trees[2].talents[0], trees[2].talents[0]]:
		player.learn_talent(t)
	hud.talent_panel.show()
	await _wait(0.6)
	await _shot("ui_4_talents")
	var column := hud.talent_panel.columns[0]
	var node := column.get_node("Nodes").get_child(2) as TalentNode
	tip = _tooltip(node._make_custom_tooltip("") as Control, node.global_position + Vector2(30, 0))
	await _wait(0.2)
	await _shot("ui_5_talent_tooltip")
	tip.queue_free()
	hud.talent_panel.hide()
	get_tree().quit()


## Pone una ayuda (tooltip) en pantalla dentro de su marco, como la pondría Godot al pasar el ratón.
func _tooltip(content: Control, at: Vector2) -> Control:
	var box := PanelContainer.new()
	box.theme_type_variation = &"TooltipPanel"
	box.add_theme_stylebox_override(&"panel", box.get_theme_stylebox(&"panel", &"TooltipPanel"))
	box.add_child(content)
	box.position = at
	_scene.hud.add_child(box)
	return box


func _shot(shot_name: String) -> void:
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("%s/%s.png" % [_dir, shot_name])
	print("captura: ", shot_name)


func _wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout
