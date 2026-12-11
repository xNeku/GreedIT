class_name HudEffectSlot
extends HudSlot
## Hueco del HUD de un bufo o imbuir (Q, E): el icono del hechizo, la tecla en la esquina, una barrita encima con
## el tiempo que le queda (y el marco brillando mientras dura) y, en enfriamiento, el icono oscurecido de abajo
## arriba con los segundos que faltan. Se refresca unas pocas veces por segundo.

## Ranura del jugador (`buff` = Q, `imbue` = E).
@export var slot: StringName = &"buff"
## Color de la barrita del tiempo y del brillo del marco.
@export var color := Color(0.55, 0.82, 1.0)
## Veces por segundo que se refresca.
@export var refresh_rate := 15.0

@onready var key_label: Label = $Key
@onready var glow: NinePatchRect = $Glow
@onready var cooldown_shade: ColorRect = $Cooldown
@onready var seconds: Label = $Seconds
@onready var timer_bar: Control = $TimerBar
@onready var timer_fill: ColorRect = $TimerBar/Fill

var player: Player3D
var _accum := 0.0
var _full := 1.0


func _ready() -> void:
	glow.modulate = color
	timer_fill.color = color
	_show_state(0.0, 0.0)


func set_player(new_player: Player3D) -> void:
	player = new_player
	var s := player.effect_spell(slot)
	visible = s != null
	if s == null:
		return
	var key := "Q" if slot == &"buff" else "E"
	for event in InputMap.action_get_events(slot):
		if event is InputEventKey:
			key = OS.get_keycode_string((event as InputEventKey).physical_keycode)
	key_label.text = key
	set_icon(s.icon, "%s · %d de maná · %s\n%s" % [s.display_name, roundi(player.spell_cost(s)), key, s.description])
	player.effects_changed.connect(func() -> void: _full = maxf(player.effect_time(slot), 0.01))
	_full = maxf(s.duration, 0.01)


func _process(delta: float) -> void:
	if player == null:
		return
	_accum += delta
	if _accum < 1.0 / refresh_rate:
		return
	_accum = 0.0
	var s := player.effect_spell(slot)
	var left := player.effect_time(slot)
	_full = maxf(_full, left)
	_show_state(left / _full if left > 0.0 else 0.0, player.effect_cooldown(slot) / maxf(s.cooldown, 0.01) if s else 0.0)
	if s:
		seconds.text = str(ceili(player.effect_cooldown(slot)))


## `active` = parte del tiempo que le queda (0 = apagado), `cooling` = parte del enfriamiento que falta.
func _show_state(active: float, cooling: float) -> void:
	glow.visible = active > 0.0
	timer_bar.visible = active > 0.0
	timer_fill.anchor_right = active
	timer_fill.offset_right = 0.0
	# la sombra baja desde arriba según se recarga (pegada a la rejilla de píxeles)
	var inner := size.y - 8.0
	cooldown_shade.visible = cooling > 0.0 and active <= 0.0
	cooldown_shade.offset_top = 4.0 + roundf(inner * (1.0 - cooling))
	seconds.visible = cooldown_shade.visible
