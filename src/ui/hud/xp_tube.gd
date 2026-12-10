class_name XpBar
extends Control
## Tubo de la experiencia (a la izquierda de la pantalla): se llena desde abajo; al subir de nivel destella y se
## vacía. Ocupa todo el alto, pegado al borde; el nivel va a su lado arriba y "xp / necesaria" al pasar el ratón.

@export var fill_speed := 0.8

@onready var liquid: ColorRect = %Liquid
@onready var level_label: Label = %Level
@onready var value_label: Label = %Value

var _shown := 0.0
var _target := 0.0
var _level := 1
var _flash := 0.0


func _ready() -> void:
	_update_size()
	liquid.resized.connect(_update_size)
	value_label.hide()
	mouse_entered.connect(value_label.show)
	mouse_exited.connect(value_label.hide)


func _update_size() -> void:
	(liquid.material as ShaderMaterial).set_shader_parameter(&"size", liquid.size)


func set_xp(level: int, xp: int, needed: int) -> void:
	if level > _level:
		_shown = 0.0
		_flash = 1.0
	_level = level
	_target = clampf(float(xp) / maxf(float(needed), 1.0), 0.0, 1.0)
	level_label.text = str(level)
	value_label.text = "Nivel %d\n%d / %d" % [level, xp, needed]
	set_process(true)


func _process(delta: float) -> void:
	_shown = move_toward(_shown, _target, fill_speed * delta)
	_flash = maxf(0.0, _flash - delta * 1.2)
	var mat := liquid.material as ShaderMaterial
	mat.set_shader_parameter(&"fill", _shown)
	mat.set_shader_parameter(&"flash", _flash)
	if is_equal_approx(_shown, _target) and _flash <= 0.0:
		set_process(false)
