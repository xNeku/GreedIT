class_name Spell3DData
extends ItemData
## Hechizo 3D (clic de la rueda): gasta maná y hace un gesto (`cast`, un Attack3D con su proyectil).

@export_group("Coste")
@export var mana_cost := 20.0
@export var cooldown := 0.5

@export_group("Daño")
@export var base_damage := 18.0
@export_range(0.0, 1.0) var crit_chance := 0.1
@export var crit_multiplier := 1.8
## Alcance máximo (metros): el proyectil explota en el punto del ratón o al chocar.
@export var max_range := 14.0

@export_group("Lanzamiento")
@export var cast: Attack3D
@export var projectile_speed := 16.0

@export_group("Bufo o imbuir (Q, E)")
## Segundos que dura el bufo o el arma imbuida (solo los de Q y E; los de la rueda no lo usan).
@export var duration := 0.0
## Cada crítico tuyo lo alarga tantos segundos (Lord of Thunder), hasta `max_duration`.
@export var crit_extends := 0.0
@export var max_duration := 20.0
## Mientras dura: más velocidad de movimiento y de ataque (0,2 = un 20 %) y más probabilidad de crítico.
@export var buff_move_speed_pct := 0.0
@export var buff_attack_speed_pct := 0.0
@export var buff_crit_chance := 0.0
## Imbuir (Queen of Thunder): cada golpe del arma rebota a tantos enemigos más (a `bounce_range` m uno de otro)
## con este daño (x el del golpe).
@export var bounces := 0
@export var bounce_damage_pct := 0.35
@export var bounce_range := 6.0
## El rayo de cada rebote (LightningArc3D) y el contacto en cada enemigo.
@export var bounce_arc: PackedScene
@export var bounce_impact: PackedScene
## Efecto pegado al personaje mientras dura (MagicAura3D, en todos los peers).
@export var aura_scene: PackedScene
## Color de la estela del arma mientras dura (transparente = la del arma).
@export var trail_color := Color(0, 0, 0, 0)
## Material de la estela mientras dura (vacío = la de siempre). P. ej. `trail_lightning_material.tres`: el dibujo
## del rayo (R12) coloreado con `trail_color`.
@export var trail_material: Material
