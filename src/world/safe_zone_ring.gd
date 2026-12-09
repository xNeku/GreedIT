class_name SafeZoneRing
extends MeshInstance3D
## Línea en el suelo que marca el borde de la zona segura de la base (de dentro no salen bichos).
## Sigue el relieve del terreno; se monta cuando el mundo ya está generado (`build`).

## Ancho de la línea (m).
@export var width := 0.5
## Altura sobre el suelo (para que no parpadee con el terreno).
@export var lift := 0.06
@export var segments := 160


func build(land: WorldStreamer, radius: float) -> void:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for i in segments:
		var a0 := TAU * i / segments
		var a1 := TAU * (i + 1) / segments
		var points: Array[Vector3] = []
		for a: float in [a0, a1]:
			for r: float in [radius - width * 0.5, radius + width * 0.5]:
				var x := cos(a) * r
				var z := sin(a) * r
				points.append(Vector3(x, land.height_at(x, z) + lift, z))
		st.add_vertex(points[0])
		st.add_vertex(points[2])
		st.add_vertex(points[1])
		st.add_vertex(points[1])
		st.add_vertex(points[2])
		st.add_vertex(points[3])
	mesh = st.commit()
