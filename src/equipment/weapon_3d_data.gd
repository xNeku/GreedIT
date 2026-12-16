class_name Weapon3DData
extends EquipmentData
## Arma 3D: su modelo (`scene`) y sus ataques (Attack3D). Todo se edita en el inspector del `.tres`.
##
## Controles:
##   clic izq. pulsado   -> `combo` (se encadena pulsando otra vez)
##   clic izq. mantenido -> `hold_mode`: CHARGE = carga y al soltar `heavy`; REPEAT = ráfaga del combo;
##                          CHANNEL = tras el primer golpe sigue con `heavy` mientras mantengas; SPRINT = carrerilla
##   clic der.           -> `alt` (o la cadena `alt_combo`); mantenido -> carga y al soltar `alt_hold`
##                          `alt_counter`: si va justo después de un clic izquierdo (contraataque)
##                          `alt_recast`: segundo clic derecho si hay marca puesta (teletransporte a la marca)
##                          `guard`: el clic derecho pone la guardia; desde ella, clic izq. = `guard_release`,
##                          clic der. = `guard_shout`
##   atacar en el aire   -> `air` (y `alt_air` con el clic derecho)
##   1 / 2 / 3           -> `stances`: cambia de postura (cada una es otro Weapon3DData con sus ataques)

enum Kind { MELEE, RANGED, MAGIC }
enum HoldMode { NONE, CHARGE, REPEAT, CHANNEL, SPRINT }

@export var kind: Kind = Kind.MELEE
## Familia (Ligeras, Pesadas, Rango, Marcial): su nivel abre casillas de combo y extras. Sin familia = todo abierto.
@export var family: FamilyData
## Arma de la otra mano (dagas dobles...). Se equipa a la vez.
@export var offhand_scene: PackedScene
## Si se puede llevar escudo en la otra mano (armas de una mano sin arma secundaria).
@export var allows_shield := false
## Animación en reposo con esta arma.
@export var idle_clip := "Idle"
## Animación al correr con esta arma (vacío = la normal).
@export var run_clip := ""
## Chuleta de controles que enseña el HUD.
@export_multiline var moves_hint := ""
## Color de la estela del arma y de los fantasmas de sus embestidas (alfa = fuerza; 0 = sin estela).
@export var trail_color := Color(1.0, 0.95, 0.85, 0.85)

@export_group("Daño")
@export var base_damage := 10.0
@export_range(0.0, 1.0) var crit_chance := 0.1
@export var crit_multiplier := 2.0
## Si es mayor que `crit_multiplier`, el crítico multiplica al azar entre los dos (disparos a la cabeza x2..x4).
@export var crit_multiplier_max := 0.0
## Alcance y anchura de la zona de golpe delante del personaje (metros).
@export var reach := 1.8
@export var width := 1.8
@export var knockback := 6.0

@export_group("Clic izquierdo")
@export var combo: Array[Attack3D] = []
## Segundos tras un golpe en los que el combo sigue.
@export var combo_window := 0.6
@export var hold_mode: HoldMode = HoldMode.CHARGE
## Segundos manteniendo para que cuente como "mantener".
@export var hold_threshold := 0.2
## Ataque al soltar la carga (CHARGE) o el que se canaliza (CHANNEL).
@export var heavy: Attack3D
## Segundos para la carga completa y daño extra con carga completa.
@export var max_charge_time := 0.9
@export var max_charge_multiplier := 2.5
## Velocidad extra de la ráfaga (HoldMode.REPEAT).
@export var repeat_speed_scale := 1.4
## Cada tantos ataques del combo sale `nth_attack` en su lugar (el rifle se tira en plancha cada 4 tiros). 0 = no.
@export var nth_every := 0
@export var nth_attack: Attack3D

@export_group("Clic derecho")
@export var alt: Attack3D
## Cadena de clics derechos (patadas del arco). Si tiene algo, sustituye a `alt`.
@export var alt_combo: Array[Attack3D] = []
## Al mantener y soltar el clic derecho (vacío = mantener no hace nada especial).
@export var alt_hold: Attack3D
@export var alt_cooldown := 0.6
## Clic derecho justo después de un clic izquierdo: cancela el golpe y contraataca.
@export var alt_counter: Attack3D
## Segundo clic derecho mientras hay marca (en un enemigo, `alt_recast.needs_mark`; o un sitio marcado).
@export var alt_recast: Attack3D
## Clic derecho en el aire.
@export var alt_air: Attack3D

@export_group("Guardia (clic derecho)")
## Si existe, el clic derecho pone esta guardia (se queda quieto en la pose) en vez de `alt`.
@export var guard: Attack3D
## Daño que se quita en guardia (0.5 = la mitad).
@export_range(0.0, 1.0) var guard_reduction := 0.5
## Estamina por segundo en guardia.
@export var guard_stamina := 12.0
## Furia que da cada punto de daño recibido en guardia (la furia va de 0 a 1).
@export var fury_per_damage := 0.02
## Salir de la guardia con el clic izquierdo (más fuerte con más furia) o con el derecho (grito).
@export var guard_release: Attack3D
@export var guard_full_release: Attack3D
@export var guard_shout: Attack3D
## Segundos del grito con la furia llena (con menos, la parte que toque).
@export var shout_time := 8.0

@export_group("En el aire")
@export var air: Attack3D

@export_group("Posturas (1, 2, 3)")
## Posturas: cada una es otro Weapon3DData con sus ataques (y su modelo, si cambia). Vacío = sin posturas.
@export var stances: Array[Weapon3DData] = []
## Segundos entre cambios de postura.
@export var stance_cooldown := 5.0
## Secuencias de golpes de distintas posturas que acaban en un remate (artista marcial).
@export var sequences: Array[ComboSequence] = []
## Daño extra por cada golpe seguido con la misma postura (se reinicia al cambiar) y su tope.
@export var same_stance_bonus := 0.0
@export var same_stance_max := 0.0

@export_group("Mecánicas del arma")
## Velocidad de ataque extra por cada golpe seguido y su tope (berserker).
@export var speed_per_hit := 0.0
@export var speed_max := 0.0
## Alcance extra por cada golpe del combo y su tope (mono: la vara se alarga).
@export var reach_per_hit := 0.0
@export var reach_max := 0.0
## Daño que se quita por cada control (aturdir, lanzar) que haces, su tope y cuánto dura (toro).
@export var resist_per_cc := 0.0
@export var resist_max := 0.0
@export var resist_time := 4.0
## Probabilidad de lanzar al aire y de repetir el golpe, que sube con cada golpe seguido (serpiente).
@export var proc_per_hit := 0.0
@export var proc_max := 0.0
## Carrerilla (SPRINT): velocidad extra al mantener y sin frenar al atacar.
@export var sprint_speed := 1.5
## Calor (lanzallamas): segundos sin poder disparar al sobrecalentarse y lo que se enfría por segundo.
@export var overheat_time := 2.5
@export var cooling := 0.5

@export_group("Proyectiles")
@export var projectile_scene: PackedScene
@export var projectile_speed := 18.0


## Lista de todos los conjuntos de ataques: el arma (0) y sus posturas (1, 2, 3...).
func movesets() -> Array[Weapon3DData]:
	var out: Array[Weapon3DData] = [self]
	out.append_array(stances)
	return out
