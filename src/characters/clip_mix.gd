class_name ClipMix
extends Resource
## Animación nueva hecha juntando dos que ya tenemos: todo el cuerpo de `base` y, para los huesos de `bones`
## (normalmente las piernas), un trozo de `other` estirado para que encaje en un momento de `base`.
## Ejemplo: el directo de boxeo con las piernas de un paso de la caminata = apuñalada dando un paso.
## La crea `Avatar3D` al empezar (`clip_mixes`) y se usa por su `name` como cualquier otra animación.

## Nombre de la animación nueva (el que se pone en `Attack3D.clip`).
@export var name := ""
## Animación que pone el cuerpo (y la duración).
@export var base := ""
## Animación de la que se sacan los huesos de `bones`.
@export var other := ""
## Huesos que se toman de `other` (nombres del humanoide de Godot).
@export var bones: PackedStringArray = ["LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "LeftToes",
	"RightUpperLeg", "RightLowerLeg", "RightFoot", "RightToes"]
## Giro extra de algunos huesos durante toda la animación (hueso -> grados en X, Y, Z, en su espacio local). P. ej.
## "WeaponR" gira el arma dentro de la mano para que la hoja apunte hacia delante en una apuñalada.
@export var bone_turns := {}
@export_group("Trozo de la otra")
## Segundos de `other` donde empieza y acaba el trozo.
@export var other_from := 0.0
@export var other_to := 0.0
@export_group("Dónde va en la base")
## Segundos de `base` donde se pone ese trozo (antes se queda en su primera pose, después en la última).
@export var at_from := 0.0
@export var at_to := 0.0
## Fotogramas por segundo al copiar el trozo.
@export var fps := 30.0


## Devuelve la animación nueva (o null si falta alguna de las dos).
func build(player: AnimationPlayer) -> Animation:
	if not player.has_animation(base) or not player.has_animation(other):
		push_warning("ClipMix %s: no están %s o %s" % [name, base, other])
		return null
	var src := player.get_animation(other)
	var anim := player.get_animation(base).duplicate(true) as Animation
	anim.loop_mode = Animation.LOOP_NONE
	for bone in bones:
		var from := _bone_track(src, bone, Animation.TYPE_ROTATION_3D)
		if from < 0:
			continue
		var path := src.track_get_path(from)
		var old := _bone_track(anim, bone, Animation.TYPE_ROTATION_3D)
		if old >= 0:
			anim.remove_track(old)
		var to := anim.add_track(Animation.TYPE_ROTATION_3D)
		anim.track_set_path(to, path)
		var span := maxf(at_to - at_from, 0.001)
		var steps := maxi(int(ceil(span * fps)), 1)
		if at_from > 0.0:
			anim.rotation_track_insert_key(to, 0.0, src.rotation_track_interpolate(from, other_from))
		for i in steps + 1:
			var k := float(i) / steps
			anim.rotation_track_insert_key(to, at_from + span * k,
				src.rotation_track_interpolate(from, lerpf(other_from, other_to, k)))
		if at_to < anim.length:
			anim.rotation_track_insert_key(to, anim.length, src.rotation_track_interpolate(from, other_to))
	for bone: String in bone_turns:
		var track := _bone_track(anim, bone, Animation.TYPE_ROTATION_3D)
		if track < 0:
			continue
		var deg: Vector3 = bone_turns[bone]
		var turn := Quaternion.from_euler(deg * PI / 180.0)
		for key in anim.track_get_key_count(track):
			var q: Quaternion = anim.track_get_key_value(track, key)
			anim.track_set_key_value(track, key, q * turn)
	return anim


func _bone_track(anim: Animation, bone: String, type: Animation.TrackType) -> int:
	for i in anim.get_track_count():
		if anim.track_get_type(i) == type and str(anim.track_get_path(i)).get_slice(":", 1) == bone:
			return i
	return -1
