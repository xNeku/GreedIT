class_name FamilyData
extends Resource
## Una familia de armas (diseño del dueño en Notion, «Familias de armas»): Ligeras, Pesadas, Rango, Marcial...
## Cada familia sube de nivel con el uso (golpes y bajas con cualquier arma suya) y cada nivel abre una casilla de
## combo más y desbloquea piezas (los golpes del combo del arma) y extras (mantener, clic derecho avanzado, posturas).
## El jugador coloca las piezas en sus casillas en el panel del Maestro de armas (K): no hay combos recomendados.

@export var id: StringName = &""
@export var display_name := ""
@export_multiline var description := ""
@export var icon: Texture2D

@export_group("Experiencia")
## Experiencia por cada golpe que acierta un arma de la familia.
@export var xp_per_hit := 1
## Experiencia por cada baja con un arma de la familia.
@export var xp_per_kill := 8
## Experiencia para pasar de nivel 0 a 1; cada nivel pide `xp_growth` veces más.
@export var xp_base := 40
@export var xp_growth := 1.6
@export var max_level := 10

@export_group("Casillas y desbloqueos")
## Casillas de combo como mucho (el nivel 0 da 1; cada nivel, una más).
@export var max_slots := 6
## Nivel que abre el clic izquierdo mantenido (cargar, ráfaga, canalizar, carrerilla).
@export var hold_level := 2
## Nivel que abre los extras del clic derecho (mantener, contraataque, segundo clic, en el aire).
@export var alt_extra_level := 3
## Nivel que abre el especial cada tantos golpes (la plancha del rifle).
@export var nth_level := 3
## Nivel que abre las posturas (teclas 1, 2, 3).
@export var stance_level := 2
## Nivel que abre las secuencias entre posturas (remates).
@export var sequence_level := 4


## Experiencia que pide el nivel `level` para subir al siguiente.
func xp_to_next(level: int) -> int:
	return roundi(xp_base * pow(xp_growth, level))


## Casillas de combo a ese nivel.
func slots_at(level: int) -> int:
	return mini(1 + level, max_slots)
