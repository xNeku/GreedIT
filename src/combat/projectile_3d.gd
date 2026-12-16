class_name Projectile3D
extends Area3D
## Proyectil 3D (virote, flecha, daga, bala, proyectil mágico, bola de fuego). Lo crea PlayerCombat3D en todos los
## peers; solo la copia del dueño hace daño (las demás son `visual_only`).
## Si tiene `explosion_scene`, al chocar o llegar a su distancia máxima explota (daño en área).
## Con `stick_time` se pega al primer enemigo, atrae a los de alrededor y explota al rato (bala imantada).
## Capa: player_attacks (4). Máscara: world (1) + enemy_hurtbox (5).

## Ha acabado (chocado, llegado o explotado) en este punto. El dueño lo usa para teletransportarse ahí.
signal finished(at: Vector3)

@export var lifetime := 1.5
@export var knockback := 5.0
## Atraviesa enemigos (si no, desaparece al primer golpe).
@export var pierce := false
## Explosión al chocar o al llegar a `max_distance` (Explosion3D).
@export var explosion_scene: PackedScene
## Gira sobre sí mismo (vueltas por segundo, eje vertical): dagas lanzadas, estrellas ninja.
@export var spin := 0.0
## Tirabuzón: vueltas por segundo sobre el eje de avance (bombas, estrellas).
@export var tumble := 0.0
@export_group("Lanzado")
## Gravedad (m/s²): con ella el proyectil hace un arco y explota al tocar el suelo (bombas). 0 = recto.
@export var fall_gravity := 0.0
## Velocidad hacia arriba al lanzarlo (m/s), para el arco.
@export var throw_up := 0.0
## Rueda por el suelo (granadas): baja a los pies del que lo lanza, frena y explota al acabar su vida o al tocar a un
## enemigo. Su máscara no debe incluir el mundo (si no, explota al tocar el suelo).
@export var roll := false
## Altura del centro al rodar (m) y frenada (m/s por segundo).
@export var roll_height := 0.2
@export var roll_friction := 7.0
@export_group("Imantada")
## Segundos pegada al enemigo antes de explotar (0 = no se pega).
@export var stick_time := 0.0
## Radio en el que atrae a los enemigos hacia ella.
@export var magnet_radius := 5.0

var direction := Vector3.FORWARD
var speed := 18.0
var damage := 10.0
var crit_chance := 0.1
var crit_multiplier := 2.0
var crit_multiplier_max := 0.0
## Distancia a la que explota / desaparece (0 = sin límite, solo `lifetime`).
var max_distance := 0.0
var shooter: Node
var visual_only := false
## Lo que le hace al enemigo (lanzar, marcar...): el ataque que lo dispara.
var attack: Attack3D

var _travelled := 0.0
var _hit: Array[Hurtbox3D] = []
var _done := false
var _stuck: Hurtbox3D
var _stuck_offset := Vector3.ZERO
var _stuck_time := 0.0
var _pull_timer := 0.0
var _vy := 0.0
var _started := false
## Punto del ratón al lanzarlo: con gravedad, el arco cae ahí (hasta `max_throw` m).
var aim_point := Vector3.INF
@export var max_throw := 12.0
## Hijo que gira al rodar (si no hay, gira el proyectil entero).
@onready var _model: Node3D = get_node_or_null(^"Model") as Node3D


func _ready() -> void:
	look_at(global_position + direction, Vector3.UP if absf(direction.y) < 0.99 else Vector3.FORWARD)
	area_entered.connect(_on_area_entered)
	body_entered.connect(func(_b: Node3D) -> void: _finish())


func _physics_process(delta: float) -> void:
	if not _started:
		_start_throw()
	var turner: Node3D = _model if _model else self
	if spin != 0.0:
		turner.rotate_object_local(Vector3.UP, TAU * spin * delta)
	if tumble != 0.0:
		turner.rotate_object_local(Vector3.FORWARD, TAU * tumble * delta)
	if _stuck:
		_tick_stuck(delta)
		return
	if roll:
		speed = maxf(0.0, speed - roll_friction * delta)
		if _model:
			_model.rotate(Vector3.RIGHT, -speed / maxf(roll_height, 0.05) * delta)
	if fall_gravity > 0.0:
		_vy -= fall_gravity * delta
		global_position.y += _vy * delta
	var step := speed * delta
	global_position += direction * step
	_travelled += step
	lifetime -= delta
	if lifetime <= 0.0 or (max_distance > 0.0 and _travelled >= max_distance):
		_finish()


## Primer frame (ya está colocado): arco hacia el ratón o bajar al suelo para rodar.
func _start_throw() -> void:
	_started = true
	_vy = throw_up
	if roll and shooter is Node3D:
		global_position.y = (shooter as Node3D).global_position.y + roll_height
	if fall_gravity > 0.0 and aim_point != Vector3.INF and speed > 0.0:
		var flat := clampf(Vector2(aim_point.x - global_position.x, aim_point.z - global_position.z).length(), 1.5, max_throw)
		var t := flat / speed
		_vy = (aim_point.y + 0.1 - global_position.y + 0.5 * fall_gravity * t * t) / t


func _on_area_entered(area: Area3D) -> void:
	var hurtbox := area as Hurtbox3D
	if hurtbox == null or _hit.has(hurtbox) or _done or _stuck:
		return
	_hit.append(hurtbox)
	if stick_time > 0.0:
		_stuck = hurtbox
		_stuck_offset = global_position - hurtbox.global_position
		_deal(hurtbox, 0.4)
		return
	if explosion_scene:
		_finish()
		return
	_deal(hurtbox, 1.0)
	if not pierce:
		_finish()


func _deal(hurtbox: Hurtbox3D, multiplier: float) -> void:
	if visual_only:
		return
	var crit_mult := crit_multiplier
	if crit_multiplier_max > crit_multiplier:
		crit_mult = randf_range(crit_multiplier, crit_multiplier_max)
	var hit := HitData.roll(damage, multiplier, crit_chance, crit_mult).apply_attack(attack)
	if attack and attack.crit_on_mark != &"":
		var status := hurtbox.get_parent().get_node_or_null(^"Status") as CombatStatus3D
		if status and status.has_mark(attack.crit_on_mark) and not hit.is_crit:
			hit.is_crit = true
			hit.amount = roundi(hit.amount * crit_mult)
			hit.consume_mark = attack.crit_on_mark
	hit.knockback = Vector2(direction.x, direction.z).normalized() * knockback
	hit.source = shooter
	hit.attack_name = &"projectile"
	hurtbox.receive_hit(hit)
	if shooter is Player3D:
		(shooter as Player3D).register_hit(hit.is_crit)
		(shooter as Player3D).combat.on_hit_landed(hurtbox, hit)


## Pegada a un enemigo: lo sigue, atrae a los de alrededor y explota al acabar.
func _tick_stuck(delta: float) -> void:
	if not is_instance_valid(_stuck) or not _stuck.monitorable:
		_finish()
		return
	global_position = _stuck.global_position + _stuck_offset
	_stuck_time += delta
	_pull_timer -= delta
	if _pull_timer <= 0.0 and not visual_only:
		_pull_timer = 0.25
		for other in DamageZone3D.query_sphere(self, _stuck.global_position, magnet_radius):
			if other == _stuck:
				continue
			var hit := HitData.new() # sin daño: solo los atrae
			hit.pull_to = _stuck.global_position
			hit.source = shooter
			other.receive_hit(hit)
	if _stuck_time >= stick_time:
		_finish()


func _finish() -> void:
	if _done:
		return
	_done = true
	finished.emit(global_position)
	if explosion_scene:
		var explosion := explosion_scene.instantiate() as Explosion3D
		explosion.damage = damage
		explosion.crit_chance = crit_chance
		explosion.crit_multiplier = crit_multiplier
		explosion.knockback = knockback
		explosion.shooter = shooter
		explosion.deal_damage = not visual_only
		get_parent().add_child(explosion)
		explosion.global_position = global_position
	queue_free()
