class_name Attack3D
extends Resource
## Un ataque de un arma 3D (o el gesto de un hechizo): qué animación pone, cuándo golpea, cómo se mueve el personaje,
## qué le hace al enemigo, si dispara, si deja una zona... Va dentro del `.tres` del arma (Weapon3DData) y se edita
## en el inspector. Lo ejecuta PlayerCombat3D.

enum Leap {
	NONE, ## no salta
	TO_TARGET, ## salta hacia el ratón (salto aplastante)
	BACKWARD, ## salto atrás (alejándose del ratón)
}
enum Shape {
	FRONT, ## caja delante (alcance y anchura del arma)
	AREA, ## círculo alrededor (giros, novas, aterrizajes)
	LINE, ## línea larga delante (estocadas, rayos)
	CONE, ## cono delante (lanzallamas, abanicos)
}
enum DashDirection {
	AIM, ## hacia el ratón
	MOVE, ## hacia donde te mueves (si no te mueves, hacia el ratón)
	BACK, ## hacia atrás (alejándose del ratón)
	MOVE_OR_BACK, ## hacia donde te mueves (si no te mueves, hacia atrás: para huir disparando)
}
enum Teleport {
	NONE,
	BEHIND_MARKED, ## a la espalda del enemigo marcado más cerca del ratón (`needs_mark`)
	ZONE_MARK, ## al sitio que marcaste antes (`zone_mark` del arma)
	PROJECTILE, ## a donde acaba el proyectil que lanza este ataque
}
enum ZoneAt {
	SELF, ## a tus pies
	AIM, ## bajo el ratón
	FRONT, ## delante de ti
}

## Nombre en el panel del Maestro de armas (vacío = «Golpe N»).
@export var display_name := ""
@export_group("Maestría")
## Nivel de familia que lo desbloquea como pieza de combo (-1 = su posición en el combo: el 1.º a nivel 0...).
@export var unlock_level := -1
## Casillas que ocupa en el combo.
@export_range(1, 3) var slot_cost := 1

@export_group("Animación")
## Animación del modelo. Vacía = sigue la que esté (golpes al aterrizar).
@export var clip := ""
## Animación de vuelta a la guardia al acabar si no encadenas otro ni te mueves ("Sword_Regular_A_Rec"). Vacío = nada.
@export var recovery_clip := ""
## Velocidad de la animación (las de muestra van tranquilas; >1 = más ARPG).
@export var speed := 1.6
## Trozo de la animación que se usa (0..1): para usar solo una parte de una animación larga.
@export_range(0.0, 1.0) var clip_start := 0.0
@export_range(0.0, 1.0) var clip_end := 1.0
## Momento del golpe (0..1 del trozo) y cuánto dura la ventana de golpe.
@export_range(0.0, 1.0) var hit_time := 0.4
@export_range(0.0, 1.0) var hit_window := 0.18
## Golpes dentro de la ventana (ráfagas, contraataques de varios golpes).
@export var hits := 1
## Pausa antes de empezar (s): el personaje prepara el golpe (armas pesadas). La animación va a cámara lenta.
@export var windup := 0.0
## Velocidad de movimiento mientras dura (x la normal).
@export var move_multiplier := 0.2
## Vueltas sobre sí mismo durante el ataque (giros; negativo = al otro lado). Se suma a la animación.
@export var spin_turns := 0.0
## Volteretas (eje lateral; positivo = hacia delante, negativo = hacia atrás, el back flip). Se suma a la animación.
@export var flip_turns := 0.0

@export_group("Zona de golpe")
@export var shape: Shape = Shape.FRONT
## Multiplica el alcance del arma (FRONT y LINE).
@export var reach_scale := 1.0
## Radio (AREA) o largo (CONE).
@export var area_radius := 2.6
## Apertura del cono (grados).
@export var cone_degrees := 70.0
## Obsoleto: igual que `shape = AREA` (lo usan los .tres antiguos).
@export var area := false:
	set(value):
		area = value
		if value:
			shape = Shape.AREA

@export_group("Daño")
@export var damage_multiplier := 1.0
@export var knockback_multiplier := 1.0
## Vibración de cámara al golpear (0 = la de siempre).
@export var shake := 0.0
## Parte del daño hecho que te cura.
@export_range(0.0, 1.0) var lifesteal := 0.0
## Probabilidad extra de crítico de este ataque.
@export_range(0.0, 1.0) var crit_bonus := 0.0

@export_group("Qué le hace al enemigo")
## Lo lanza al aire (m/s hacia arriba).
@export var launch := 0.0
## Segundos que se queda flotando arriba.
@export var hang_time := 0.0
## Segundos aturdido.
@export var stun := 0.0
## Probabilidad de que aturda (1 = siempre; el rayo aturde a veces).
@export_range(0.0, 1.0) var stun_chance := 1.0
## Segundos electrocutado: solo se ve (el aura de rayo de `combat_status.tscn`).
@export var shock := 0.0
## Si está en el aire lo estampa contra el suelo (y se queda aturdido).
@export var slam := false
## Atrae a los enemigos tocados hasta este punto delante de ti (m; 0 = no). Para agruparlos.
@export var pull_to := 0.0
## Sangrado y quemadura: daño por segundo y segundos.
@export var bleed := 0.0
@export var burn := 0.0
@export var dot_time := 3.0
## Segundos en que recibe más daño (resistencias rotas).
@export var vulnerable := 0.0
## Segundos ralentizado.
@export var slow := 0.0
## Marca que le deja (otros ataques la usan).
@export var mark: StringName = &""
## Si el enemigo tiene esta marca: crítico seguro y la marca se gasta.
@export var crit_on_mark: StringName = &""
## Al empezar, hace explotar a los enemigos cercanos con este estado (`burn`: los que se queman).
@export var detonate: StringName = &""
@export var detonate_radius := 7.0

@export_group("Movimiento")
## Avance hacia delante al empezar (m/s, se frena solo). Da peso a los golpes.
@export var lunge := 0.0
## Carrerilla: recorre `dash_distance` metros en `dash_time` s durante la ventana de golpe (golpea a su paso).
@export var dash_distance := 0.0
@export var dash_time := 0.2
@export var dash_direction: DashDirection = DashDirection.AIM
## Invulnerable mientras dura el ataque (esquivas ofensivas, efecto fantasma).
@export var invulnerable := false
## Salto hacia arriba al empezar (m/s): subir hacia enemigos en el aire, volteretas.
@export var hop := 0.0
## Se queda flotando en el aire mientras ataca (giros aéreos).
@export var hover := false
## Retroceso del personaje al golpear (m/s hacia atrás): tiros de rifle.
@export var recoil := 0.0
@export var leap: Leap = Leap.NONE
@export var leap_distance := 7.0
## Segundos en el aire del salto.
@export var leap_time := 0.55
## Ataque en el aire: cae en picado.
@export var plunge := false
## Ataque que se hace al aterrizar (tras un salto, una caída en picado o un teletransporte).
@export var land_attack: Attack3D
@export var teleport: Teleport = Teleport.NONE
## Marca que busca BEHIND_MARKED (y que hace falta para poder usar el ataque). Con proyectiles: uno a cada enemigo
## con esta marca (las dagas gemelas).
@export var needs_mark: StringName = &""

@export_group("Coste")
@export var stamina_cost := 0.0
@export var mana_cost := 0.0

@export_group("Mantener (canalizar)")
## Mientras se mantiene el botón el ataque sigue: golpea cada `channel_interval` s (ráfagas, rayos, lanzallamas).
@export var channel := false
@export var channel_interval := 0.15
## Gasto por segundo mientras canaliza.
@export var channel_stamina := 0.0
@export var channel_mana := 0.0
## Calor por segundo (lanzallamas): al llegar a 1 se sobrecalienta.
@export var channel_heat := 0.0
## Cada segundo canalizando va así de más rápido (x por segundo, 0 = siempre igual).
@export var channel_accel := 0.0
## Ataque al soltar (explosiones al dejar de canalizar).
@export var release_attack: Attack3D

@export_group("Proyectiles")
## Proyectiles que dispara en el momento del golpe (0 = cuerpo a cuerpo).
@export var projectiles := 0
## Abanico total (grados) cuando hay varios.
@export var spread_degrees := 30.0
## Proyectil propio de este ataque (vacío = el del arma).
@export var projectile_scene: PackedScene
## Tamaño del proyectil (ataques cargados).
@export var projectile_scale := 1.0
## Multiplica la velocidad del proyectil.
@export var projectile_speed_scale := 1.0
## Distancia máxima (0 = hasta que se acabe su vida).
@export var projectile_range := 0.0
## Disparo hacia arriba (flechas al cielo).
@export var shoot_up := false

@export_group("Zona")
## Zona de daño que deja (DamageZone3D: lluvia de flechas, meditación, fuego en el suelo, marca de sitio).
@export var zone_scene: PackedScene
@export var zone_at: ZoneAt = ZoneAt.SELF
## Deja zonas por el camino mientras se mueve (rastro de fuego); cada cuántos metros.
@export var trail_every := 0.0
## Deja una zona en cada golpe (canalizado: en cada tic), no solo en el primero (tormenta de rayos).
@export var zone_each_hit := false
## Desvío al azar (m) del sitio de cada zona.
@export var zone_scatter := 0.0

@export_group("Cadena de rayos")
## Enemigos que toca la cadena (0 = no es cadena). El primero es el más cercano al ratón (a `chain_reach` m de ti
## como mucho) y salta al más cercano que no haya tocado (a `chain_range` m), hasta este número.
@export var chain_targets := 0
@export var chain_reach := 11.0
@export var chain_range := 5.5
## Daño de cada salto (x el del anterior).
@export var chain_falloff := 0.85
## El rayo entre puntos (LightningArc3D) y el contacto en cada enemigo.
@export var chain_arc: PackedScene
@export var chain_impact: PackedScene

@export_group("Efecto")
## Efecto visual (onda, remolino, polvo...).
@export var fx_scene: PackedScene
## Sale en el momento del golpe (si no, al empezar).
@export var fx_on_hit := false
## Va pegado al personaje (remolinos) o se queda en el suelo (ondas, aterrizajes).
@export var fx_attached := false
## Efecto en las dos manos mientras dura el ataque (la bola de rayo al lanzar o canalizar).
@export var hand_fx: PackedScene


## Dispara proyectiles.
func is_ranged() -> bool:
	return projectiles > 0
