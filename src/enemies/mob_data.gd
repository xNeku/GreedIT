class_name MobData
extends Resource
## Un tipo de bicho: su cuerpo, sus números y sus animaciones. Se edita en el inspector; la escena (mob.tscn) es la
## misma para todos y lee esto.

@export var display_name := "Bicho"
@export_group("Cuerpo")
## Escena del cuerpo (un Avatar3D con su esqueleto y animaciones).
@export var body_scene: PackedScene
## Tamaño (x, y, z): gordo = más ancho, corredor = más delgado...
@export var body_scale := Vector3.ONE
## Tinte del cuerpo (multiplica sus colores). De prueba hasta que haya modelos propios.
@export var tint := Color.WHITE
@export_group("Combate")
@export var max_health := 60.0
@export var damage := 10.0
## Empuje que da al golpear (m/s).
@export var knockback := 6.0
## Cuánto le empujan a él los golpes (0 = nada, 1 = normal).
@export_range(0.0, 2.0, 0.05) var knockback_taken := 1.0
## Daño mínimo de un golpe para que se tambalee y corte su ataque (0 = siempre).
@export var stagger_damage := 0.0
## Distancia a la que ataca (m).
@export var attack_range := 1.7
## Segundos entre ataques.
@export var attack_cooldown := 1.2
@export_group("Movimiento")
@export var move_speed := 4.2
## Grados por segundo que gira.
@export var turn_speed := 540.0
## Distancia a la que te ve (m).
@export var aggro_range := 26.0
## Si es > 0, se aleja si estás más cerca que esto (los que disparan).
@export var keep_distance := 0.0
@export_group("Animaciones")
@export var idle_clip := "Idle"
@export var walk_clip := "Jog_Fwd"
## Velocidad de la animación de andar (para que los pies no patinen).
@export var walk_anim_speed := 1.0
@export var attack_clip := "Melee_Hook"
@export var attack_anim_speed := 1.0
## Momento del golpe o del lanzamiento (0..1 de la animación de ataque).
@export_range(0.0, 1.0, 0.01) var attack_hit_time := 0.5
@export var hit_clip := "Hit_Chest"
@export var death_clip := "Death01"
@export_group("A distancia")
## Proyectil que lanza (vacío = cuerpo a cuerpo).
@export var projectile_scene: PackedScene
@export var projectile_speed := 14.0
@export_group("Botín")
## Experiencia que da al morir (nivel 1; sube con su nivel).
@export var xp := 10
## Lo que suelta (vacío = la tabla por defecto de LootDirector).
@export var loot: LootTable
