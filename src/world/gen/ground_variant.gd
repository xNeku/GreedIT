class_name GroundVariant
extends Resource
## Una versión del suelo de un bioma (laboratorio de suelos: "Sendero de tierra", "Bosque verde", "Hojarasca"...).
## Las versiones de un bioma NO se eligen: conviven como subzonas que se mezclan entre sí.
## El suelo se pinta por capas: fondo, mancha 2, mancha 1 y camino. Cada capa tiene su dibujo (un patrón gris de
## tools/gen_ground.py que guarda índices) y su rampa de 5 colores de oscuro a claro (aquí, en sRGB).

enum Joint { NOTHING, PATCH_1, BASE_LIGHT }
enum Loose { NONE, LEAVES, PEBBLES }
enum Cover { BASE = 0, PATCH_1 = 2 }

@export var display_name := ""
## Cuánto ocupa dentro de su bioma (relativo a las otras versiones).
@export_range(0.0, 5.0, 0.1) var weight := 1.0

@export_group("Capas")
@export var base_pattern: Texture2D
@export var base_ramp := PackedColorArray()
@export var patch_2_pattern: Texture2D
@export var patch_2_ramp := PackedColorArray()
@export var patch_1_pattern: Texture2D
@export var patch_1_ramp := PackedColorArray()
@export var path_pattern: Texture2D
@export var path_ramp := PackedColorArray()

@export_group("Manchas")
## Cuánto hay de la mancha 1 (hierba, musgo, barro cuarteado...).
@export_range(0.0, 1.0, 0.01) var patch_1_amount := 0.3
## Tamaño de las manchas (m).
@export_range(1.0, 8.0, 0.1) var patch_size := 3.5
## Cuánto hay de la mancha 2 (grava, hielo, piedrecitas...).
@export_range(0.0, 1.0, 0.01) var patch_2_amount := 0.3
## Variación de tono a manchas grandes.
@export_range(0.0, 1.0, 0.01) var variation := 0.5

@export_group("Camino")
## Anchura del camino (m). 0 = esta versión no lleva caminos.
@export_range(0.0, 5.0, 0.1) var path_width := 2.4
## Borde de grava del camino (m).
@export_range(0.0, 1.5, 0.05) var path_fringe := 0.4
## Qué sale entre las piedras del camino.
@export var joint: Joint = Joint.PATCH_1
## Cuánto (0..1) de las juntas se rellena.
@export_range(0.0, 1.0, 0.01) var joint_amount := 0.3

@export_group("Bordes")
## Borde mordido de las manchas.
@export_range(0.0, 1.0, 0.01) var rough := 0.55
## Borde punteado (tramado).
@export_range(0.0, 1.0, 0.01) var dither := 0.5
## Relieve de las manchas (franja oscura hacia la cámara): 0, 1 o 2 tonos.
@export_range(0, 2) var rim := 1
## Altura de cada capa para ese relieve (fondo, mancha 2, mancha 1, camino).
@export var layer_heights := Vector4(0, 0, 1, 0.5)

@export_group("Sueltos")
## Cosas sueltas por el suelo.
@export var loose: Loose = Loose.LEAVES
@export var loose_ramp := PackedColorArray()
@export_range(0.0, 1.0, 0.01) var loose_amount := 0.3

@export_group("Montañas")
## Con qué capa se cubren las montañas (sin pared de roca a la vista).
@export var mountain_cover: Cover = Cover.BASE

@export_group("Matas")
## Sobre qué capa salen matas de hierba (-1 = ninguna, 0 = fondo, 2 = mancha 1).
@export_range(-1, 3) var tuft_layer := 2
@export var tuft_ramp := PackedColorArray()
@export_range(0.0, 1.0, 0.01) var tuft_amount := 0.35

@export_group("Árboles")
## Qué árboles salen (se elige uno al azar según su peso).
@export var trees: Array[TreeData] = []
## Peso de cada árbol de la lista en esta versión (en el mismo orden). Vacío = el peso de cada TreeData.
@export var tree_weights := PackedFloat32Array()
## Árboles por m² (0,02 = unos 20 por trozo de 32 m).
@export_range(0.0, 0.1, 0.001) var tree_density := 0.02
## Separación mínima entre árboles (m).
@export_range(0.5, 6.0, 0.1) var tree_spacing := 2.3
## Los árboles van en grupos con claros: 0 = repartidos, 1 = muy agrupados.
@export_range(0.0, 1.0, 0.01) var tree_clumping := 0.38


## Las capas en orden (fondo, mancha 2, mancha 1, camino).
func patterns() -> Array[Texture2D]:
	return [base_pattern, patch_2_pattern, patch_1_pattern, path_pattern]


func ramps() -> Array[PackedColorArray]:
	return [base_ramp, patch_2_ramp, patch_1_ramp, path_ramp, loose_ramp]


## Peso del árbol número `i` de la lista en esta versión.
func tree_weight(i: int) -> float:
	return tree_weights[i] if i < tree_weights.size() else trees[i].weight
