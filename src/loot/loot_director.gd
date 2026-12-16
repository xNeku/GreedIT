class_name LootDirector
extends Node
## Botín y experiencia al matar bichos. Cuando un bicho muere, el host tira su tabla de botín (`MobData.loot`, o
## `default_table`), elige la rareza de cada objeto (más suerte en zonas más difíciles) y lo tira al suelo; y reparte
## la experiencia entre los jugadores vivos cercanos.
##
## RED: solo el host decide. Los objetos los crea su MultiplayerSpawner (`spawner`), así existen en todos con el mismo
## nombre; la experiencia le llega a cada jugador por RPC (`Player3D.gain_xp`).

@export var spawner: MultiplayerSpawner
@export var land: WorldStreamer
@export var drop_scene: PackedScene
## Rarezas de peor a mejor (cada una con su peso y su espectáculo).
@export var rarities: Array[RarityData] = []
## Tabla de los bichos que no traen la suya (estilo Terraria: materiales, y equipo muy de vez en cuando).
@export var default_table: LootTable
## Tabla de la tecla de prueba L (las armas de prueba, una de cada rareza).
@export var test_table: LootTable
## Suerte: por cada nivel del bicho por encima de 1, las rarezas buenas salen un tanto así más (0.15 = un 15 %
## más por nivel y escalón de rareza).
@export var luck_per_level := 0.15
## La experiencia se reparte entre los jugadores vivos a menos de esto (m) del bicho.
@export var xp_share_radius := 50.0
## Cada nivel del bicho por encima de 1 da este tanto más de experiencia.
@export var xp_per_level := 0.5
## Hasta dónde salen despedidos los objetos alrededor del bicho (m).
@export var scatter := 1.8

var _counter := 0


func _ready() -> void:
	spawner.spawn_function = _spawn_drop
	Events.mob_died.connect(_on_mob_died)
	Events.tree_felled.connect(_on_tree_felled)


## Tecla de prueba (L, solo el host): tira un objeto de cada rareza junto a ti.
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("debug_loot") and multiplayer.is_server() and test_table:
		var me := get_tree().get_first_node_in_group(&"players") as Player3D
		for node in get_tree().get_nodes_in_group(&"players"):
			if (node as Player3D).is_local():
				me = node as Player3D
		if me == null:
			return
		var forward := Vector3(sin(me.yaw), 0, cos(me.yaw))
		for i in rarities.size():
			drop(test_table.roll_item(), i, me.global_position + forward * 3.0)


func _on_mob_died(mob: Node) -> void:
	var dead := mob as Mob3D
	if not multiplayer.is_server() or dead == null:
		return
	_give_xp(dead)
	_credit_kill(dead)
	var table := dead.data.loot if dead.data.loot else default_table
	if table == null or randf() > table.drop_chance:
		return
	for i in randi_range(table.min_drops, table.max_drops):
		var item := table.roll_item()
		if item:
			drop(item, _rarity_for(item, dead.level), dead.global_position)


## Los materiales salen siempre comunes (la rareza es del equipo).
func _rarity_for(item: ItemData, level: int) -> int:
	return roll_rarity(level) if item is EquipmentData else 0


## La baja cuenta para todos los que le hicieron daño: se la apunta cada jugador (bajas y maestría de su arma).
func _credit_kill(dead: Mob3D) -> void:
	var mob_id := StringName(dead.data.resource_path if dead.data else "")
	for node in get_tree().get_nodes_in_group(&"players"):
		var player := node as Player3D
		var peer := player.get_multiplayer_authority() if player else 0
		if peer > 0 and (dead.damagers.has(peer) or dead.killer_peer == peer):
			player.credit_kill.rpc_id(peer, mob_id)


## Al caer un árbol (solo el host) suelta su madera.
func _on_tree_felled(at: Vector3, tree: TreeData) -> void:
	if not multiplayer.is_server() or tree.wood == null:
		return
	for i in randi_range(tree.wood_min, tree.wood_max):
		drop(tree.wood, 0, at + Vector3(0, 0.6, 0))


## Tira un objeto al suelo desde `origin` (solo el host). Devuelve el nombre del objeto en el suelo.
func drop(item: ItemData, rarity_index: int, origin: Vector3) -> String:
	_counter += 1
	var drop_name := "Loot%d" % _counter
	var angle := randf() * TAU
	var dist := randf_range(0.7, scatter)
	var to := origin + Vector3(cos(angle) * dist, 0, sin(angle) * dist)
	to.y = land.height_at(to.x, to.z) if land and land.map else origin.y
	spawner.spawn({"name": drop_name, "item": item.resource_path, "rarity": rarity_index,
		"from": origin + Vector3(0, 1.2, 0), "to": to})
	return drop_name


## Elige una rareza según sus pesos; los bichos de nivel alto suben las buenas.
func roll_rarity(level: int = 1) -> int:
	var luck := 1.0 + luck_per_level * maxi(level - 1, 0)
	var weights: Array[float] = []
	var total := 0.0
	for i in rarities.size():
		var w := rarities[i].weight * pow(luck, i)
		weights.append(w)
		total += w
	var roll := randf() * total
	for i in weights.size():
		roll -= weights[i]
		if roll <= 0.0:
			return i
	return rarities.size() - 1


func _give_xp(mob: Mob3D) -> void:
	var amount := roundi(mob.data.xp * (1.0 + xp_per_level * (mob.level - 1)))
	if amount <= 0:
		return
	for node in get_tree().get_nodes_in_group(&"players"):
		var player := node as Player3D
		if player and not player.is_dead() and player.global_position.distance_to(mob.global_position) < xp_share_radius:
			player.gain_xp.rpc_id(player.get_multiplayer_authority(), amount)


## Corre en todos los peers (MultiplayerSpawner): mismo nombre, objeto, rareza y caída en todos.
func _spawn_drop(info: Dictionary) -> Node:
	var loot := drop_scene.instantiate() as LootDrop
	loot.name = info.name
	loot.item = load(info.item) as ItemData
	loot.rarity = rarities[clampi(info.rarity, 0, rarities.size() - 1)]
	loot.from = info.from
	loot.to = info.to
	return loot
