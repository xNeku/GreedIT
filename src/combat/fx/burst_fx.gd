class_name BurstFX
extends Node3D
## Efecto de usar y tirar hecho de partículas: al entrar enciende todas sus CPUParticles3D (de un disparo),
## reproduce la animación `play` si tiene AnimationPlayer y se borra a los `lifetime` segundos.
## Para orientarlo (chispas que salen hacia donde va el golpe) basta con girar el nodo: las partículas salen hacia
## su -Z.

## Segundos hasta borrarse (lo que dure la partícula más larga).
@export var lifetime := 0.6
## Escala de todo el efecto (golpes más fuertes = más grande).
@export var power := 1.0


func _ready() -> void:
	_start.call_deferred() # cuando ya esté colocado y girado (spawn lo hace justo después de añadirlo)


func _start() -> void:
	if not is_equal_approx(power, 1.0):
		scale *= power
	for node in find_children("*", "CPUParticles3D", true, false):
		var particles := node as CPUParticles3D
		particles.restart()
		particles.emitting = true
	var player := get_node_or_null(^"AnimationPlayer") as AnimationPlayer
	if player:
		player.play(&"play")
	get_tree().create_timer(lifetime, false).timeout.connect(queue_free)


## Crea un efecto en el mundo, en `at`, mirando hacia `toward` (dirección; cero = sin girar).
static func spawn(scene: PackedScene, parent: Node, at: Vector3, toward := Vector3.ZERO, scale_by := 1.0) -> Node3D:
	if scene == null or parent == null:
		return null
	var fx := scene.instantiate() as Node3D
	if fx is BurstFX:
		(fx as BurstFX).power *= scale_by
	parent.add_child(fx)
	fx.global_position = at
	if toward.length_squared() > 0.0001:
		var up := Vector3.UP if absf(toward.normalized().y) < 0.98 else Vector3.FORWARD
		fx.look_at(at + toward, up)
	return fx
