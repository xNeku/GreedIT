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
## Vueltas por segundo de las estrellas del aturdido.
@export var stun_spin := 0.8

var stun := 0.0
var slow := 0.0
var vulnerable := 0.0
## Electrocutado (rayo): solo se ve.
var shock := 0.0
var burn_dps := 0.0
var burn_time := 0.0
var bleed_dps := 0.0
var bleed_time := 0.0
## Marcas puestas (nombre -> segundos que le quedan). En los demás peers, solo los nombres.
var marks: Dictionary[StringName, float] = {}

var _dot_timer := 0.0
var _shown := ""

## Lo que se ve de cada estado (nodos de la escena): mallas que se enseñan o partículas que se encienden.
@onready var visuals: Dictionary[StringName, Node3D] = {
	&"stun": $Stun, &"burn": $Burn, &"bleed": $Bleed, &"slow": $Slow, &"vulnerable": $Vulnerable, &"mark": $Mark,
	&"shock": $Shock,
}
@onready var stun_node: Node3D = $Stun
@onready var mark_node: Node3D = $Mark
var _spin := 0.0


func _ready() -> void:
	# el aura de electrocutado va a los pies (este nodo está encima de la cabeza)
	($Shock as Node3D).position = Vector3(0, -position.y, 0)
	set_physics_process(is_multiplayer_authority())
	set_process(false)


## Aplica lo que trae un golpe (solo el host). Devuelve el multiplicador de daño que toca (vulnerable).
func apply(hit: HitData) -> float:
	var factor := 1.0 + (vulnerable_bonus if vulnerable > 0.0 else 0.0)
	stun = maxf(stun, hit.stun)
	slow = maxf(slow, hit.slow)
	vulnerable = maxf(vulnerable, hit.vulnerable)
	shock = maxf(shock, hit.shock)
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
	shock = 0.0
	burn_time = 0.0
	bleed_time = 0.0
	marks.clear()
	_refresh()


func _physics_process(delta: float) -> void:
	stun = maxf(0.0, stun - delta)
	slow = maxf(0.0, slow - delta)
	vulnerable = maxf(0.0, vulnerable - delta)
	shock = maxf(0.0, shock - delta)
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
	if stun <= 0.0 and slow <= 0.0 and vulnerable <= 0.0 and shock <= 0.0 and burn_time <= 0.0 and bleed_time <= 0.0 and marks.is_empty():
		set_physics_process(false) # sin estados no gasta nada


## Avisa a todos si ha cambiado lo que se ve.
func _refresh() -> void:
	var parts := PackedStringArray()
	for key in [&"stun", &"slow", &"vulnerable", &"shock"]:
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
	var active: Dictionary[StringName, bool] = {}
	for part in shown.split(",", false):
		if part.begins_with("mark:"):
			var mark_name := StringName(part.trim_prefix("mark:"))
			owner_node.add_to_group(StringName("mark_" + mark_name))
			if not is_multiplayer_authority():
				marks[mark_name] = 1.0
		active[&"mark" if part.begins_with("mark:") else StringName(part)] = true
	for key in visuals:
		var node := visuals[key]
		if node is CPUParticles3D:
			(node as CPUParticles3D).emitting = active.has(key)
		else:
			node.visible = active.has(key)
	# aturdido por el rayo: ya lo dice el aura de electrocutado, sin estrellas encima
	if active.has(&"shock"):
		stun_node.visible = false
	set_process(active.has(&"stun") or active.has(&"mark"))


## Estrellas girando y runa latiendo (solo mientras se ven).
func _process(delta: float) -> void:
	_spin += delta
	stun_node.rotation.y = _spin * TAU * stun_spin
	for i in stun_node.get_child_count():
		var star := stun_node.get_child(i) as Node3D
		star.position.y = sin(_spin * 6.0 + i * 2.1) * 0.08
	mark_node.scale = Vector3.ONE * (1.0 + sin(_spin * 5.0) * 0.08)
