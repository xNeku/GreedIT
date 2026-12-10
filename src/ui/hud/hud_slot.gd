class_name HudSlot
extends Control
## Hueco pequeño del HUD con un icono (el arma que llevas, el hechizo elegido). El texto de ayuda sale al pasar
## el ratón.

@onready var icon_rect: TextureRect = $Icon


func set_icon(texture: Texture2D, hint: String) -> void:
	icon_rect.texture = texture
	tooltip_text = hint
