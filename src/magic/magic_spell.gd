class_name MagicSpell
extends Resource
## Un hechizo de mago (teclas 1, 2, 3, 4): un ataque (Attack3D) con nombre, texto y enfriamiento.
## Los ejecuta `PlayerMagic3D` con el motor de combate (animación, proyectiles, zonas...).

@export var display_name := ""
@export_multiline var description := ""
@export var cooldown := 6.0
@export var attack: Attack3D
## Mantener la tecla carga el hechizo y al soltar sale (más fuerte cuanto más cargado).
@export var charge := false
## Se enciende y se apaga (gasta `toggle_mana` por segundo mientras está encendido).
@export var toggle := false
@export var toggle_mana := 2.0
## Lo que hace mientras está encendido (`toggle`): etiqueta que se pone a todos tus golpes.
@export var toggle_tag: StringName = &""
