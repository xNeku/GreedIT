class_name HUD3D
extends CanvasLayer
## HUD: orbe de vida (abajo a la izquierda, estilo Diablo), la barra de 8 huecos (1-8) y, encima, el hechizo
## elegido (rueda del ratón para cambiarlo); la barra de experiencia, los nombres de los objetos del suelo y la lista
## de lo que vas recogiendo.

## Barra de experiencia (hay varias opciones: `src/ui/xp/xp_bar_*.tscn`).
@export var xp_bar_scene: PackedScene
## La vista del mundo (para poner los nombres de los objetos del suelo encima de ellos).
@export var pixel_view: PixelView

@onready var health_orb: ColorRect = %HealthOrb
## Mapa de prueba del mundo (tecla M).
@onready var world_map: WorldMapView = %WorldMap
@onready var slots: Array[HotbarSlot3D] = []

var player: Player3D
var xp_bar: XpBar


func _ready() -> void:
	for child in %Hotbar.get_children():
		if child is HotbarSlot3D:
			slots.append(child)
	%LootLabels.pixel_view = pixel_view
	set_xp_bar(xp_bar_scene)


## Cambia la barra de experiencia por otra escena (para comparar opciones).
func set_xp_bar(scene: PackedScene) -> void:
	if xp_bar:
		xp_bar.queue_free()
		xp_bar = null
	if scene:
		xp_bar = scene.instantiate() as XpBar
		%XpHolder.add_child(xp_bar)
		if player:
			xp_bar.set_xp(player.level, player.xp, player.xp_to_next())


func set_player(new_player: Player3D) -> void:
	player = new_player
	player.weapon_changed.connect(func(_w: Weapon3DData) -> void: _refresh())
	player.health_changed.connect(_set_health)
	player.spell_changed.connect(_set_spell)
	player.xp_changed.connect(func(lvl: int, xp: int, needed: int) -> void:
		if xp_bar:
			xp_bar.set_xp(lvl, xp, needed))
	player.item_received.connect(%PickupFeed.add)
	if xp_bar:
		xp_bar.set_xp(player.level, player.xp, player.xp_to_next())
	_set_spell(player.spell)
	_set_health(player.health, player.max_health)
	_refresh()


func _refresh() -> void:
	if player == null:
		return
	for i in slots.size():
		var item: Weapon3DData = player.hotbar[i] if i < player.hotbar.size() else null
		slots[i].set_item(item, i == player.slot_index)


func _set_health(value: float, max_value: float) -> void:
	(health_orb.material as ShaderMaterial).set_shader_parameter(&"fill", clampf(value / maxf(max_value, 1.0), 0.0, 1.0))


func _set_spell(spell: Spell3DData) -> void:
	%Spell.text = "Magia (rueda): %s" % spell.display_name if spell else ""
