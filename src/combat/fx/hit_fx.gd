class_name HitFX
extends RefCounted
## Efectos de recibir un golpe, en todos los peers (los llama el `_show_hit` de la víctima): destello y chispas
## que salen hacia donde empuja el golpe (más grandes con crítico), polvo al lanzar al aire y estallido al morir.
## Al que dio el golpe (si es este ordenador) le toca además el tirón de cámara y la pausa de los golpes fuertes.

## PLAIN = golpe que trae su propio impacto (la magia de rayo: chispazo azul): sin destello ni chispas amarillas.
enum Flag { LETHAL = 1, LAUNCH = 2, HEAVY = 4, PLAIN = 8 }

const SPARK := preload("res://src/combat/fx/impacts/hit_spark.tscn")
const CRIT := preload("res://src/combat/fx/impacts/hit_crit.tscn")
const KILL := preload("res://src/combat/fx/impacts/hit_kill.tscn")
const LAUNCH := preload("res://src/combat/fx/impacts/launch_burst.tscn")
## Milisegundos mínimos entre dos destellos normales en la misma víctima (ráfagas, lanzallamas): los críticos,
## los lanzamientos y las muertes salen siempre.
const MIN_GAP_MS := 110

static var _last_spark: Dictionary = {}


## `at` = centro del cuerpo de la víctima, `push` = empuje del golpe (en el suelo), `feet` = sus pies.
static func show(parent: Node, at: Vector3, push: Vector2, is_crit: bool, flags: int, source_peer: int,
		feet: Vector3) -> void:
	var dir := Vector3(push.x, 0.0, push.y).normalized()
	if dir == Vector3.ZERO:
		dir = Vector3(randf_range(-1, 1), 0, randf_range(-1, 1)).normalized()
	var spot := at - dir * 0.55 # en la cara que recibe el golpe
	var key := Vector3i(at.round())
	var now := Time.get_ticks_msec()
	if flags & Flag.PLAIN:
		pass
	elif is_crit or flags != 0 or now - int(_last_spark.get(key, -1000)) >= MIN_GAP_MS:
		_last_spark[key] = now
		if _last_spark.size() > 64:
			_last_spark.clear()
		BurstFX.spawn(CRIT if is_crit else SPARK, parent, spot, dir + Vector3(0, 0.25, 0))
	if flags & Flag.LAUNCH:
		BurstFX.spawn(LAUNCH, parent, feet + Vector3(0, 0.05, 0))
	if flags & Flag.LETHAL:
		BurstFX.spawn(KILL, parent, at)
	var mine := parent.multiplayer.get_unique_id() == source_peer
	if mine and flags & Flag.LETHAL:
		Events.hitstop_requested.emit(0.1)
		Events.camera_punch_requested.emit(0.09)
	elif mine and is_crit:
		Events.camera_punch_requested.emit(0.05)
