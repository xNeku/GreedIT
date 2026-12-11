class_name DamageZone3D
extends Node3D
## Zona que hace daño un rato (lluvia de flechas, meditación, fuego en el suelo) o que solo marca un sitio.
## La crea PlayerCombat3D en todos los peers; solo la copia del dueño hace daño (las demás son `visual_only`).
## Lo que le hace al enemigo lo dice `effects` (un Attack3D: lanzar, ralentizar, marcar, quemar...).

## Radio (m) y segundos que dura.
@export var radius := 3.0
@export var duration := 3.0
## Cada cuánto golpea (s). 0 = no golpea (solo marca el sitio).
@export var interval := 0.4
## Daño de cada golpe (x el daño del arma).
@export var damage_multiplier := 0.4
## Golpes por intervalo a enemigos al azar dentro (lluvia); 0 = a todos los de dentro.
@export var random_hits := 0
## Qué le hace a los enemigos (lanzar, ralentizar, marcar, quemar...).
@export var effects: Attack3D
## Al acabar, golpe a los enemigos de dentro con esta marca: daño x este valor por cada segundo que han estado
## (la meditación del toro explota al terminar). 0 = nada.
@export var burst_per_second := 0.0
@export var burst_mark: StringName = &""
## Lo que le hace el golpe final (vacío = lo mismo que `effects`). Wang: aturde al entrar y al detonar levanta.
@export var burst_effects: Attack3D
## Segundos que sigue viéndose al acabar (sin hacer daño): el fundido de sus efectos.
@export var linger := 0.0
## Sigue al personaje (giros, auras) en vez de quedarse quieta.
@export var follow_owner := false

var damage := 10.0
var crit_chance := 0.1
var crit_multiplier := 2.0
var shooter: Node3D
var visual_only := false

var _time := 0.0
var _tick := 0.0
var _inside_time: Dictionary[Hurtbox3D, float] = {}
var _ended := false


func _physics_process(delta: float) -> void:
	_time += delta
	if follow_owner and is_instance_valid(shooter):
		global_position = shooter.global_position
	if not visual_only and interval > 0.0 and not _ended:
		_tick -= delta
		if _tick <= 0.0:
			_tick = interval
			_pulse()
	if _time >= duration and not _ended:
		_ended = true
		if not visual_only and burst_per_second > 0.0:
			_burst()
	if _time >= duration + linger:
		queue_free()


func _pulse() -> void:
	var targets := query_sphere(self, global_position, radius)
	if random_hits > 0:
		targets.shuffle()
		targets = targets.slice(0, random_hits)
	for hurtbox in targets:
		_inside_time[hurtbox] = _inside_time.get(hurtbox, 0.0) + interval
		_hit(hurtbox, damage_multiplier, &"", effects)


func _burst() -> void:
	for hurtbox in query_sphere(self, global_position, radius * 1.2):
		var status := hurtbox.get_parent().get_node_or_null(^"Status") as CombatStatus3D
		if burst_mark != &"" and (status == null or not status.has_mark(burst_mark)):
			continue
		_hit(hurtbox, burst_per_second * maxf(_inside_time.get(hurtbox, 0.0), 0.5), burst_mark,
			burst_effects if burst_effects else effects)


func _hit(hurtbox: Hurtbox3D, multiplier: float, consume: StringName = &"", fx: Attack3D = null) -> void:
	var hit := HitData.roll(damage, multiplier, crit_chance, crit_multiplier).apply_attack(fx)
	var push := hurtbox.global_position - global_position
	hit.knockback = Vector2(push.x, push.z).normalized() * (fx.knockback_multiplier if fx else 1.0)
	hit.source = shooter
	hit.attack_name = &"zone"
	hit.consume_mark = consume
	hurtbox.receive_hit(hit)
	if shooter is Player3D:
		(shooter as Player3D).register_hit(hit.is_crit)


## Hurtboxes de enemigos (capa 5) dentro de una esfera.
static func query_sphere(node: Node3D, center: Vector3, sphere_radius: float) -> Array[Hurtbox3D]:
	var shape := SphereShape3D.new()
	shape.radius = sphere_radius
	return query_shape(node, shape, Transform3D(Basis(), center + Vector3(0, 1.0, 0)))


## Hurtboxes de enemigos (capa 5) que toca una forma.
static func query_shape(node: Node3D, shape: Shape3D, xform: Transform3D) -> Array[Hurtbox3D]:
	var params := PhysicsShapeQueryParameters3D.new()
	params.shape = shape
	params.transform = xform
	params.collide_with_areas = true
	params.collide_with_bodies = false
	params.collision_mask = 1 << 4
	var out: Array[Hurtbox3D] = []
	for result in node.get_world_3d().direct_space_state.intersect_shape(params, 64):
		var hurtbox := result.collider as Hurtbox3D
		if hurtbox and not out.has(hurtbox):
			out.append(hurtbox)
	return out
