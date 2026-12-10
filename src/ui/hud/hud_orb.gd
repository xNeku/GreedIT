class_name HudOrb
extends Control
## Orbe del HUD (vida o maná): el líquido baja con el valor, destella al bajar de golpe y enseña "valor / máximo"
## al pasar el ratón. Los colores van en el material del nodo `Liquid` (orb_liquid.gdshader).

## Nombre que sale encima del número ("Vida", "Maná").
@export var title := "Vida"
## Lo que tarda el líquido en llegar al valor nuevo (fracción por segundo).
@export var fill_speed := 2.5
## Rampa del líquido (5 tonos, de oscuro a claro).
@export var ramp: Array[Color] = [Color("1c0306"), Color("4a0a0e"), Color("8c1418"), Color("c8301f"), Color("f07a4a")]
## Color de la gema de arriba.
@export var gem_color := Color("d23a2a")

@onready var liquid: ColorRect = $Liquid
@onready var value_label: Label = %Value

var _target := 1.0
var _shown := 1.0
var _flash := 0.0
var _value := 0.0
var _max := 0.0


func _ready() -> void:
	liquid.material = liquid.material.duplicate()
	for i in mini(ramp.size(), 5):
		(liquid.material as ShaderMaterial).set_shader_parameter("c%d" % i, ramp[i])
	$Gem.self_modulate = gem_color
	value_label.hide()
	mouse_entered.connect(value_label.show)
	mouse_exited.connect(value_label.hide)
	set_process(false)


func set_value(value: float, max_value: float) -> void:
	var frac := clampf(value / maxf(max_value, 1.0), 0.0, 1.0)
	if frac < _target - 0.04:
		_flash = 1.0
	_target = frac
	_value = value
	_max = max_value
	value_label.text = "%s  %d / %d" % [title, roundi(value), roundi(max_value)]
	set_process(true)


func _process(delta: float) -> void:
	_shown = move_toward(_shown, _target, fill_speed * delta)
	_flash = maxf(0.0, _flash - delta * 3.0)
	var mat := liquid.material as ShaderMaterial
	mat.set_shader_parameter(&"fill", _shown)
	mat.set_shader_parameter(&"flash", _flash)
	if is_equal_approx(_shown, _target) and _flash <= 0.0:
		set_process(false)
