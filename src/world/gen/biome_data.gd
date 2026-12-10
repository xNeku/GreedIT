class_name BiomeData
extends Resource
## Un bioma del generador de mundo: cuánto ocupa, dónde suele salir, su suelo y qué decoración lleva.
## Se edita en el inspector. El suelo, las matas y los árboles salen de sus versiones (GroundVariant), sacadas del
## laboratorio de suelos; `decorations` es para modelos hechos a mano (aún ninguno).

enum Climate { ANY, NORTH, MID, SOUTH }

@export var id := &""
@export var display_name := ""
## Cuánto ocupa del mapa (relativo a los demás biomas).
@export_range(0.0, 5.0, 0.1) var weight := 1.0
## Dónde sale si el mundo tiene clima lógico (nieve al norte, desierto al sur...).
@export var climate: Climate = Climate.ANY
## Rocoso: salen picos sueltos que no se pueden cruzar.
@export var rocky := false
@export_group("Suelo")
## Versiones del suelo: conviven como subzonas que se mezclan entre sí.
@export var ground: Array[GroundVariant] = []
## Tamaño de esas subzonas (m).
@export_range(20.0, 400.0, 5.0) var ground_zone_size := 90.0
## Lleva caminos (el desierto y el infierno no).
@export var has_roads := true
## Color del bioma en el mapa (M).
@export var ground_color := Color(0.44, 0.57, 0.28)
@export_group("Decoración")
## Modelos hechos a mano (aún ninguno: los árboles salen de las versiones del suelo).
@export var decorations: Array[DecorationData] = []
