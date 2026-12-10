class_name CombatStatus3D
extends Node3D
## Estados de quien recibe golpes (bichos, muñecos): aturdido, lento, vulnerable, quemándose, sangrando y marcas.
## Va como hijo (`combat_status.tscn`) y su dueño le pasa cada golpe con `apply(hit)`.
##
## RED: lo simula quien manda sobre el dueño (el host). Cuando cambia lo que se ve, avisa a todos con `_show` (iconos
## encima de la cabeza y el grupo "mark_<nombre>", con el que los jugadores buscan enemigos marcados).

## Daño de quemadura o sangrado (solo en el host): el dueño lo aplica como un golpe sin empuje.
signal dot_damage(amount: int)

## Segundos que dura una marca.
@export var mark_time := 8.0
## Daño extra mientras es vulnerable (resistencias rotas).
@export var vulnerable_bonus := 0.3
## Velocidad mientras está ralentizado.
@export var slow_factor := 0.45
## Cada cuánto hacen daño la quemadura y el sangrado (s).
@export var dot_interval := 0.5
## Colores de los iconos (provisionales).
@export var colors: Dictionary[StringName, Color] = {
	&"stun": Color(1, 0.95, 0.5), &"burn": Color(1, 0.5, 0.1), &"bleed": Color(0.85, 0.05, 0.1),
	&"slow": Color(0.45, 0.7, 1), &"vulnerable": Color(0.8, 0.4, 1), &"mark": Color(1, 0.85, 0.2),
}

var stun := 0.0
var slow := 0.0
var vulnerable := 0.0
var burn_dps := 0.0
var burn_time := 0.0
var bleed_dps := 0.0
var bleed_time := 0.0
## Marcas puestas (nombre -> segundos que le quedan). En los demás peers, solo los nombres.
var marks: Dictionary[StringName, float] = {}

var _dot_timer := 0.0
var _shown := ""

@onready var icons: Label3D = $Icons


func _ready() -> void:
	icons.text = ""
	set_physics_process(is_multiplayer_authority())


## Aplica lo que trae un golpe (solo el host). Devuelve el multiplicador de daño que toca (vulnerable).
func apply(hit: HitData) -> float:
	var factor := 1.0 + (vulnerable_bonus if vulnerable > 0.0 else 0.0)
	stun = maxf(stun, hit.stun)
	slow = maxf(slow, hit.slow)
	vulnerable = maxf(vulnerable, hit.vulnerable)
	if hit.burn > 0.0:
		burn_dps = maxf(burn_dps if burn_time > 0.0 else 0.0, hit.burn)
		burn_time = maxf(burn_time, maxf(hit.dot_time, 1.0))
	if hit.bleed > 0.0:
		bleed_dps = (bleed_dps if bleed_time > 0.0 else 0.0) + hit.bleed # el sangrado se acumula
		bleed_time = maxf(bleed_time, maxf(hit.dot_time, 1.0))
	if hit.consume_mark != &"" and marks.has(hit.consume_mark):
		marks.erase(hit.consume_mark)
	if hit.mark != &"":
		marks[hit.mark] = mark_time
	set_physics_process(true)
	_refresh()
	return factor


func has_mark(mark_name: StringName) -> bool:
	return marks.has(mark_name)


## Quita una marca (solo el host).
func clear_mark(mark_name: StringName) -> void:
	if marks.erase(mark_name):
		_refresh()


func is_stunned() -> bool:
	return stun > 0.0


func is_burning() -> bool:
	return burn_time > 0.0 or _shown.contains("burn")


func speed_factor() -> float:
	return slow_factor if slow > 0.0 else 1.0


## Lo quita todo (al morir).
func clear() -> void:
	stun = 0.0
	slow = 0.0
	vulnerable = 0.0
	burn_time = 0.0
	bleed_time = 0.0
	marks.clear()
	_refresh()


func _physics_process(delta: float) -> void:
	stun = maxf(0.0, stun - delta)
	slow = maxf(0.0, slow - delta)
	vulnerable = maxf(0.0, vulnerable - delta)
	burn_time = maxf(0.0, burn_time - delta)
	bleed_time = maxf(0.0, bleed_time - delta)
	for mark_name in marks.keys():
		marks[mark_name] -= delta
		if marks[mark_name] <= 0.0:
			marks.erase(mark_name)
	if burn_time > 0.0 or bleed_time > 0.0:
		_dot_timer += delta
		if _dot_timer >= dot_interval:
			_dot_timer = 0.0
			var amount := (burn_dps if burn_time > 0.0 else 0.0) + (bleed_dps if bleed_time > 0.0 else 0.0)
			dot_damage.emit(maxi(1, roundi(amount * dot_interval)))
	_refresh()
	if stun <= 0.0 and slow <= 0.0 and vulnerable <= 0.0 and burn_time <= 0.0 and bleed_time <= 0.0 and marks.is_empty():
		set_physics_process(false) # sin estados no gasta nada


## Avisa a todos si ha cambiado lo que se ve.
func _refresh() -> void:
	var parts := PackedStringArray()
	for key in [&"stun", &"slow", &"vulnerable"]:
		if get(key) > 0.0:
			parts.append(key)
	if burn_time > 0.0:
		parts.append("burn")
	if bleed_time > 0.0:
		parts.append("bleed")
	for mark_name in marks:
		parts.append("mark:" + mark_name)
	var shown := ",".join(parts)
	if shown != _shown:
		_show.rpc(shown)


@rpc("authority", "call_local", "reliable")
func _show(shown: String) -> void:
	var owner_node := get_parent()
	for group in owner_node.get_groups():
		if String(group).begins_with("mark_"):
			owner_node.remove_from_group(group)
	_shown = shown
	if not is_multiplayer_authority():
		marks.clear()
	var dots := ""
	for part in shown.split(",", false):
		if part.begins_with("mark:"):
			var mark_name := StringName(part.trim_prefix("mark:"))
			owner_node.add_to_group(StringName("mark_" + mark_name))
			if not is_multiplayer_authority():
				marks[mark_name] = 1.0
		dots += "●"
	# un punto por estado, del color del primero (iconos provisionales hasta que el dueño elija)
	icons.text = dots
	icons.modulate = _first_color(shown)


func _first_color(shown: String) -> Color:
	var parts := shown.split(",", false)
	if parts.is_empty():
		return Color.WHITE
	var key := StringName("mark" if parts[0].begins_with("mark:") else parts[0])
	return colors.get(key, Color.WHITE)
