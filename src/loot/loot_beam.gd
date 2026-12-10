class_name LootBeam
extends Node3D
## Haz de luz hacia el cielo y anillo en el suelo de un objeto raro. `LootDrop` le pone su color y tamaño al caer.
## El aspecto (forma, bandas, brillo) está en `loot_beam.gdshader` y `loot_ring.gdshader`.

@onready var beam: MeshInstance3D = $Beam
@onready var ring: MeshInstance3D = $Ring


func setup(color: Color, height: float, ring_size: float) -> void:
	for mesh: MeshInstance3D in [beam, ring]:
		var material := (mesh.material_override as ShaderMaterial).duplicate() as ShaderMaterial
		material.set_shader_parameter(&"color", color)
		mesh.material_override = material
	beam.visible = height > 0.0
	ring.visible = ring_size > 0.0
	var tween := create_tween().set_parallel()
	if beam.visible:
		_set_beam_height(0.05)
		tween.tween_method(_set_beam_height, 0.05, height, 0.35).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	if ring.visible:
		ring.scale = Vector3.ONE * 0.1
		tween.tween_property(ring, "scale", Vector3.ONE * ring_size, 0.3).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)


func _set_beam_height(height: float) -> void:
	beam.scale = Vector3(1.0, height, 1.0)
	beam.position.y = height * 0.5
