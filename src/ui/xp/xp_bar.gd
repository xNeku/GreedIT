class_name XpBar
extends Control
## Barra de experiencia del HUD. Hay varias opciones de aspecto (escenas `xp_bar_*.tscn`) con este mismo script:
## `bar` es el nodo con el ShaderMaterial (`xp_bar.gdshader` o `xp_ring.gdshader`), `level_label` el número de nivel.

@export var bar: CanvasItem
@export var level_label: Label
## Formato del nivel ("%d" = el número).
@export var level_format := "%d"
## Texto "xp / necesaria" (opcional).
@export var value_label: Label
## Velocidad a la que se llena la barra (fracción por segundo).
@export var fill_speed := 1.2

var _shown := 0.0
var _target := 0.0
var _level := 1
var _flash := 0.0


func set_xp(level: int, xp: int, needed: int) -> void:
	if level > _level:
		_shown = 0.0
		_flash = 1.0
	_level = level
	_target = clampf(float(xp) / maxf(float(needed), 1.0), 0.0, 1.0)
	if level_label:
		level_label.text = level_format % level
	if value_label:
		value_label.text = "%d / %d" % [xp, needed]


func _process(delta: float) -> void:
	_shown = move_toward(_shown, _target, fill_speed * delta)
	_flash = maxf(0.0, _flash - delta * 1.2)
	var material := bar.material as ShaderMaterial if bar else null
	if material:
		material.set_shader_parameter(&"fill", _shown)
		material.set_shader_parameter(&"flash", _flash)
