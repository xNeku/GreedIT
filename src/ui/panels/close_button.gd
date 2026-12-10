class_name CloseButton
extends TextureButton
## Botón de cerrar de los paneles (la X oxidada): esconde `target`.

@export var target: Control


func _ready() -> void:
	pressed.connect(func() -> void:
		if target:
			target.hide())
	mouse_entered.connect(func() -> void: self_modulate = Color(1.4, 1.25, 1.15))
	mouse_exited.connect(func() -> void: self_modulate = Color.WHITE)
