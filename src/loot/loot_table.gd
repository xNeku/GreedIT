class_name LootTable
extends Resource
## Lo que puede soltar un bicho al morir. La rareza de cada objeto la tira `LootDirector` (pesos de cada RarityData).

## Objetos que pueden caer.
@export var items: Array[ItemData] = []
## Lo a menudo que sale cada objeto (mismo orden que `items`; vacío = todos igual).
@export var item_weights: PackedFloat32Array = []
## Probabilidad de que suelte algo (0..1).
@export_range(0.0, 1.0, 0.01) var drop_chance := 0.6
## Cuántos objetos suelta cuando suelta algo.
@export var min_drops := 1
@export var max_drops := 1


func roll_item() -> ItemData:
	if items.is_empty():
		return null
	var total := 0.0
	for i in items.size():
		total += item_weights[i] if i < item_weights.size() else 1.0
	var roll := randf() * total
	for i in items.size():
		roll -= item_weights[i] if i < item_weights.size() else 1.0
		if roll <= 0.0:
			return items[i]
	return items[items.size() - 1]
