class_name MagicAura3D
extends Node3D
## Aura de magia pegada a un personaje mientras dura un bufo (Lord of Thunder) o el arma imbuida (Queen of Thunder).
## La pone y la quita Player3D en todos los peers (`Player3D.auras`). Sus piezas (dibujos en bucle, chispazos,
## arcos por el cuerpo) se editan en su escena; al quitarla se apagan con su fundido y se borra.

## Sigue a la mano del arma (el imbuido) en vez de quedarse en el cuerpo.
@export var follow_hand := false
## Segundos que tarda en apagarse al quitarla.
@export var fade_time := 0.3

## La mano que sigue (la pone Player3D).
var hand: Node3D


func _ready() -> void:
	set_process(follow_hand)


func _process(_delta: float) -> void:
	if is_instance_valid(hand):
		global_position = hand.global_position


## Se apaga (dibujos con su fundido, partículas sin soltar más, arcos fuera) y se borra.
func stop() -> void:
	for node in find_children("*", "", true, false):
		if node is MagicSprite3D:
			(node as MagicSprite3D).stop()
		elif node is CPUParticles3D:
			(node as CPUParticles3D).emitting = false
		elif node is LightningArc3D:
			node.queue_free()
	get_tree().create_timer(fade_time, false).timeout.connect(queue_free)
