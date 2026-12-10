class_name TreeData
extends Resource
## Un tipo de árbol (o cactus) hecho por código (TreeBuilder): forma low poly + dibujo pixel art + rampas de color.

enum Kind { OAK, PINE, DEAD, SAGUARO, PRICKLY_PEAR, BARREL }

@export var kind: Kind = Kind.OAK
## Cuántas veces sale respecto a los otros árboles de su versión del suelo.
@export_range(0.0, 10.0, 0.1) var weight := 1.0
## Tamaño (1 = como en el laboratorio).
@export_range(0.3, 3.0, 0.01) var size := 1.0
## Rampa de la madera (5 colores de oscuro a claro).
@export var wood_ramp := PackedColorArray()
## Rampa del follaje: hojas, agujas o el verde del cactus.
@export var foliage_ramp := PackedColorArray()
## Nieve encima (lo que mira hacia arriba).
@export var snow := false
@export var snow_color := Color("f2f6fb")
## Radio del tronco que no deja pasar (m, a tamaño 1). 0 = se atraviesa.
@export var block_radius := 0.3
