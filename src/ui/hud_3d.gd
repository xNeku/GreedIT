class_name HUD3D
extends CanvasLayer
## HUD estilo Diablo: abajo en el centro los orbes de vida y maná unidos por un puente con la barra de combo (racha
## de golpes, amarilla) y la de estamina (verde); a los lados el arma que llevas y el hechizo elegido, y tras él los
## huecos del bufo (Q) y del imbuir (E) con su tiempo y su enfriamiento. A la izquierda
## el tubo de la experiencia. También los nombres de los objetos del suelo, la lista de lo recogido y los paneles
## (C = personaje y bolsa, T = árbol de Legado).

## La vista del mundo (para poner los nombres de los objetos del suelo encima de ellos).
@export var pixel_view: PixelView
@export var character_panel: CharacterPanel
@export var talent_panel: TalentPanel
@export var mastery_panel: MasteryPanel

var _bag_full_at := -10000
## Segundos que se ve el nombre del hechizo al cambiarlo con la rueda.
@export var spell_name_time := 1.4

@onready var health_orb: HudOrb = %HealthOrb
@onready var mana_orb: HudOrb = %ManaOrb
@onready var stamina_bar: HudBar = %StaminaBar
@onready var combo_bar: HudBar = %ComboBar
@onready var combo_count: Label = %ComboCount
@onready var weapon_slot: HudSlot = %WeaponSlot
@onready var spell_slot: HudSlot = %SpellSlot
@onready var spell_name: Label = %SpellName
@onready var buff_slot: HudEffectSlot = %BuffSlot
@onready var imbue_slot: HudEffectSlot = %ImbueSlot
@onready var xp_bar: XpBar = %XpTube
## Mapa de prueba del mundo (tecla M).
@onready var world_map: WorldMapView = %WorldMap

var player: Player3D
var _spell_tween: Tween
var _combo_tween: Tween
var _last_hits := 0


func _ready() -> void:
	%LootLabels.pixel_view = pixel_view
	spell_name.modulate.a = 0.0
	combo_count.hide()
	combo_bar.set_fraction(0.0, true)


func set_player(new_player: Player3D) -> void:
	player = new_player
	player.weapon_changed.connect(_set_weapon)
	player.health_changed.connect(health_orb.set_value)
	player.mana_changed.connect(mana_orb.set_value)
	player.stamina_changed.connect(func(value: float, max_value: float) -> void:
		stamina_bar.set_fraction(value / maxf(max_value, 1.0)))
	player.stamina_denied.connect(stamina_bar.flash)
	player.streak_changed.connect(_set_streak)
	player.spell_changed.connect(_set_spell.bind(true))
	player.xp_changed.connect(xp_bar.set_xp)
	player.item_received.connect(%PickupFeed.add)
	player.bag_full.connect(func() -> void:
		var now := Time.get_ticks_msec()
		if now - _bag_full_at > 3000: # el aviso, como mucho cada 3 s
			_bag_full_at = now
			%PickupFeed.add_text("Bolsa llena", Color("d0603f")))
	player.mastery.level_up.connect(func(family: FamilyData, lv: int) -> void:
		%PickupFeed.add_text("%s: nivel %d de maestría · %d casillas" % [family.display_name, lv, family.slots_at(lv)],
			Color("e8c25a")))
	xp_bar.set_xp(player.level, player.xp, player.xp_to_next())
	health_orb.set_value(player.health, player.max_health)
	mana_orb.set_value(player.mana, player.max_mana)
	stamina_bar.set_fraction(player.stamina / maxf(player.max_stamina, 1.0), true)
	_set_spell(player.spell, false)
	_set_weapon(player.current_weapon)
	buff_slot.set_player(player)
	imbue_slot.set_player(player)
	if character_panel:
		character_panel.set_player(player)
	if talent_panel:
		talent_panel.set_player(player)
	if mastery_panel:
		mastery_panel.set_player(player)


## Abre o cierra los paneles (C, T, K) y los cierra con Esc antes que el menú de opciones.
func _input(event: InputEvent) -> void:
	if player == null:
		return
	if event.is_action_pressed("leave_game"):
		var closed := false
		for panel: Control in [character_panel, talent_panel, mastery_panel]:
			if panel and panel.visible:
				panel.hide()
				closed = true
		if closed:
			get_viewport().set_input_as_handled()
	elif event.is_action_pressed("toggle_character") and character_panel:
		character_panel.visible = not character_panel.visible
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("toggle_talents") and talent_panel:
		talent_panel.visible = not talent_panel.visible
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("toggle_mastery") and mastery_panel:
		mastery_panel.visible = not mastery_panel.visible
		get_viewport().set_input_as_handled()


func _set_weapon(weapon: Weapon3DData) -> void:
	if weapon == null:
		return
	weapon_slot.set_icon(weapon.icon, "%s\nClic izquierdo y derecho" % weapon.display_name)


func _set_spell(spell: Spell3DData, announce: bool) -> void:
	if spell == null:
		spell_slot.set_icon(null, "")
		return
	spell_slot.set_icon(spell.icon, "%s · %d de maná\nRueda: cambiar · clic de la rueda: lanzar" % [
		spell.display_name, roundi(player.spell_cost(spell)) if player else roundi(spell.mana_cost)])
	if not announce:
		return
	spell_name.text = spell.display_name
	if _spell_tween:
		_spell_tween.kill()
	spell_name.modulate.a = 1.0
	_spell_tween = create_tween()
	_spell_tween.tween_interval(spell_name_time)
	_spell_tween.tween_property(spell_name, ^"modulate:a", 0.0, 0.4)


## Racha de golpes: la barra amarilla es el tiempo que queda y el número los golpes seguidos.
func _set_streak(hits: int, time_left: float) -> void:
	combo_bar.set_fraction(time_left, true)
	combo_count.visible = hits > 1
	if hits > _last_hits and hits > 1:
		combo_count.text = "x%d" % hits
		if _combo_tween:
			_combo_tween.kill()
		combo_count.pivot_offset = combo_count.size * Vector2(1.0, 0.5)
		combo_count.scale = Vector2.ONE * 1.5
		_combo_tween = create_tween()
		_combo_tween.tween_property(combo_count, ^"scale", Vector2.ONE, 0.15)
	_last_hits = hits
