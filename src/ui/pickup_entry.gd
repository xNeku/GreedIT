extends Label
## Una línea de `PickupFeed`: entra deslizando y se desvanece a los pocos segundos.

## Segundos que se ve antes de desvanecerse.
@export var hold_time := 3.5
@export var fade_time := 0.8


func _ready() -> void:
	modulate.a = 0.0
	var tween := create_tween()
	tween.tween_property(self, "modulate:a", 1.0, 0.15)
	tween.tween_interval(hold_time)
	tween.tween_property(self, "modulate:a", 0.0, fade_time)
	tween.tween_callback(queue_free)
