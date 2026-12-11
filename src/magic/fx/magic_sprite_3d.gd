class_name MagicSprite3D
extends MeshInstance3D
## Dibujo de magia en 5 grises sobre un quad (QuadMesh a 40 px por metro, como el mundo; el pivote con
## `center_offset`). Lo colorea la rampa de su material (`magic_sprite.gdshader`) y este nodo lo anima cambiando
## los parámetros de instancia del shader: fotograma, revelado (calcos del suelo), destello y fundido final.
## Un mismo material vale para todas las copias. Tiempos y aspecto se tocan en el inspector de cada escena.

## Ha acabado (no en bucle): ya se ha ocultado o borrado.
signal finished

## Fotogramas del dibujo (la rejilla hframes x vframes de su material, en orden de lectura).
@export var frames := 1
## Milisegundos de cada fotograma (vacío = todos a `fps`).
@export var frame_ms: PackedFloat32Array = []
@export var fps := 12.0
## En bucle (auras, bola en la mano) hasta `stop()`. Si no, al acabar se desvanece y avisa con `finished`.
@export var loop := false
## Empieza en un fotograma al azar (que varias auras iguales no vayan a la vez).
@export var random_start := false
## Empieza solo al entrar en el árbol (si no, con `play()`; en bucle, también al hacerse visible).
@export var autoplay := true
## Segundos antes de salir (hasta entonces no se ve).
@export var delay := 0.0
## Segundos que tarda en revelarse por tonos (calcos del suelo: el blanco primero). 0 = sale entero.
@export var reveal_time := 0.0
## Segundos que se queda entero al acabar la animación (o el revelado) antes de desvanecerse.
@export var hold := 0.0
## Segundos de desvanecerse con tramado al final (0 = desaparece de golpe).
@export var fade_time := 0.0
## Destello al salir (sube los tonos) y cuánto dura.
@export var start_flash := 0.0
@export var start_flash_time := 0.08
## Destello mientras se desvanece (el sello de Wang al detonar).
@export var end_flash := 0.0
## Al acabar: se borra (si no, solo se oculta).
@export var free_when_done := false

var playing := false
var _t := 0.0
var _stopping := -1.0
var _length := 0.0
var _last := {}


func _ready() -> void:
	_length = _anim_length()
	if autoplay:
		play()
	else:
		visible = false
		set_process(false)


func _notification(what: int) -> void:
	# las auras de estado (electrocutado) están ocultas casi siempre: ocultas no gastan
	if what == NOTIFICATION_VISIBILITY_CHANGED and loop and is_inside_tree():
		if is_visible_in_tree() and not playing:
			play()
		set_process(is_visible_in_tree())
		if is_visible_in_tree():
			_stopping = -1.0


func play() -> void:
	_t = randf() * _length if random_start and loop else 0.0
	_stopping = -1.0
	playing = true
	visible = delay <= 0.0
	set_process(true)
	_apply()


## Para un bucle: se desvanece en `fade_time` y acaba.
func stop() -> void:
	if playing and _stopping < 0.0:
		_stopping = _t


func _process(delta: float) -> void:
	if not playing:
		return
	_t += delta
	_apply()


func _anim_length() -> float:
	if frame_ms.is_empty():
		return float(frames) / maxf(fps, 0.01)
	var total := 0.0
	for ms in frame_ms:
		total += ms * 0.001
	return total


func _frame_at(t: float) -> int:
	if frames <= 1:
		return 0
	if loop:
		t = fposmod(t, maxf(_length, 0.001))
	if frame_ms.is_empty():
		return mini(int(t * fps), frames - 1)
	var acc := 0.0
	for i in frame_ms.size():
		acc += frame_ms[i] * 0.001
		if t < acc:
			return mini(i, frames - 1)
	return frames - 1


func _apply() -> void:
	var t := _t - delay
	if t < 0.0:
		visible = false
		return
	if not visible and not loop:
		visible = true
	_param(&"frame", float(_frame_at(t)))
	if reveal_time > 0.0:
		_param(&"progress", clampf(t / reveal_time, 0.0, 1.0))
	var flash := start_flash if t < start_flash_time else 0.0
	var fade := 1.0
	var end := -1.0
	if loop:
		end = _stopping - delay if _stopping >= 0.0 else -1.0
	else:
		end = maxf(_length if frames > 1 else 0.0, reveal_time) + hold
	if end >= 0.0 and t >= end:
		flash = maxf(flash, end_flash)
		fade = 1.0 - (t - end) / fade_time if fade_time > 0.0 else 0.0
		if fade <= 0.0:
			_done()
			return
	_param(&"flash", flash)
	_param(&"fade", fade)


func _param(param: StringName, value: float) -> void:
	if _last.get(param, -999.0) != value:
		_last[param] = value
		set_instance_shader_parameter(param, value)


func _done() -> void:
	playing = false
	visible = false
	set_process(false)
	finished.emit()
	if free_when_done:
		queue_free()
