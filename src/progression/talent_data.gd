class_name TalentData
extends Resource
## Un nodo del árbol de Legado (talentos). Cada punto (rango) suma las estadísticas de abajo.
## Los de ahora son de EJEMPLO: el diseño de verdad lo hace el dueño (GDD §4).

## Estadísticas que entiende el jugador (`Player3D.stat()`); los nombres son los de las variables de abajo.
const STATS: Array[StringName] = [&"max_health", &"health_regen", &"max_mana", &"mana_regen", &"max_stamina",
	&"stamina_regen_pct", &"damage_pct", &"attack_speed_pct", &"crit_chance", &"knockback_pct", &"move_speed_pct",
	&"spell_damage_pct", &"spell_cost_pct", &"dodge_cost_pct"]

## Cómo se escribe cada estadística en el panel (%s = el número ya formateado).
const STAT_TEXT := {
	&"max_health": "+%s de vida",
	&"health_regen": "+%s de vida por segundo",
	&"max_mana": "+%s de maná",
	&"mana_regen": "+%s de maná por segundo",
	&"max_stamina": "+%s de estamina",
	&"stamina_regen_pct": "%s recuperación de estamina",
	&"damage_pct": "%s de daño de las armas",
	&"attack_speed_pct": "%s de velocidad de ataque",
	&"crit_chance": "%s de probabilidad de crítico",
	&"knockback_pct": "%s de empuje",
	&"move_speed_pct": "%s de velocidad",
	&"spell_damage_pct": "%s de daño de hechizos",
	&"spell_cost_pct": "%s de coste de hechizos",
	&"dodge_cost_pct": "%s de estamina al esquivar",
}

@export var id: StringName = &""
@export var display_name := ""
## Texto de ambiente (las estadísticas se escriben solas debajo).
@export_multiline var description := ""
@export var icon: Texture2D
@export_range(1, 10) var max_rank := 1
## Talento clave: marco redondo y más grande.
@export var capstone := false

@export_group("Posición en la rama")
## Fila (0 = arriba). Para abrir una fila hacen falta `TalentTree.points_per_row` puntos por fila en la rama.
@export var row := 0
## Columna: 0 izquierda, 1 centro, 2 derecha.
@export_range(0, 2) var column := 1

@export_group("Requisitos")
## Talentos que tienen que estar al máximo antes (se dibuja la línea que los une).
@export var requires: Array[TalentData] = []
## Puntos que pide en OTRAS ramas (p. ej. {"vida": 3}): así se conectan las 4 ramas entre sí.
@export var other_tree_points: Dictionary[StringName, int] = {}

@export_group("Estadísticas por rango")
@export var max_health := 0.0
@export var health_regen := 0.0
@export var max_mana := 0.0
@export var mana_regen := 0.0
@export var max_stamina := 0.0
## Porcentajes en tanto por uno (0.1 = +10 %).
@export var stamina_regen_pct := 0.0
@export var damage_pct := 0.0
@export var attack_speed_pct := 0.0
@export var crit_chance := 0.0
@export var knockback_pct := 0.0
@export var move_speed_pct := 0.0
@export var spell_damage_pct := 0.0
@export var spell_cost_pct := 0.0
@export var dodge_cost_pct := 0.0


## Líneas de texto con lo que dan `ranks` puntos (p. ej. "+20 de vida").
func stat_lines(ranks: int) -> PackedStringArray:
	var lines := PackedStringArray()
	for key in STATS:
		var value: float = get(key) * ranks
		if is_zero_approx(value):
			continue
		var number: String
		if String(key).ends_with("_pct") or key == &"crit_chance":
			number = "%+d %%" % roundi(value * 100.0)
		else:
			number = ("%d" % roundi(value)) if is_equal_approx(value, roundf(value)) else ("%.1f" % value)
		lines.append(STAT_TEXT[key] % number)
	return lines
