class_name HudBar
extends Control
## Barra del HUD (estamina, combo): relleno con bar_liquid.gdshader dentro de un marco de hierro.
## `ghost` deja ver un momento lo recién gastado; `flash()` la hace parpadear (p. ej. sin estamina).

@export var fill_speed := 4.0
## Rampa del relleno (5 tonos, de oscuro a claro).
@export var ramp: Array[Color] = [Color("06180a"), Color("0f3a14"), Color("1f6b22"), Color("42a33a"), Color("a6dc72")]
## Divisiones de la barra (0 = ninguna).
@export var segments := 0
## Lo que tarda el rastro de lo gastado en vaciarse (fracción por segundo).
@export var ghost_speed := 0.6
## Retraso antes de que el rastro empiece a bajar.
@export var ghost_delay := 0.35

@onready var fill_rect: ColorRect = $Fill

var _target := 1.0
var _shown := 1.0
var _ghost := 1.0
var _ghost_wait := 0.0
var _flash := 0.0


func _ready() -> void:
	fill_rect.material = fill_rect.material.duplicate()
	var mat := fill_rect.material as ShaderMaterial
	mat.set_shader_parameter(&"size", fill_rect.size)
	mat.set_shader_parameter(&"segments", float(segments))
	for i in mini(ramp.size(), 5):
		mat.set_shader_parameter("c%d" % i, ramp[i])


func set_fraction(frac: float, instant: bool = false) -> void:
	frac = clampf(frac, 0.0, 1.0)
	if frac < _target - 0.01:
		_ghost = maxf(_ghost, _shown)
		_ghost_wait = ghost_delay
	_target = frac
	if instant:
		_shown = frac
		_ghost = frac
	set_process(true)


func flash() -> void:
	_flash = 1.0
	set_process(true)


func _process(delta: float) -> void:
	_shown = move_toward(_shown, _target, fill_speed * delta)
	if _ghost_wait > 0.0:
		_ghost_wait -= delta
	else:
		_ghost = move_toward(_ghost, _shown, ghost_speed * delta)
	_flash = maxf(0.0, _flash - delta * 4.0)
	var mat := fill_rect.material as ShaderMaterial
	mat.set_shader_parameter(&"fill", _shown)
	mat.set_shader_parameter(&"ghost", _ghost)
	mat.set_shader_parameter(&"flash", _flash * (0.5 + 0.5 * sin(Time.get_ticks_msec() * 0.04)))
	if is_equal_approx(_shown, _target) and is_equal_approx(_ghost, _shown) and _flash <= 0.0:
		set_process(false)
