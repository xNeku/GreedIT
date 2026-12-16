class_name MasteryPiece
extends Button
## Un golpe del combo en el panel del Maestro de armas: en las casillas (clic = quitarlo) o en la lista de piezas
## (clic = ponerlo en la siguiente casilla libre). Las bloqueadas dicen a qué nivel se abren.

## Índice del golpe en el combo del arma (-1 = casilla vacía).
var index := -1
## Posición en las casillas (solo en las casillas).
var at := -1


func setup(text_now: String, tip: String, enabled: bool) -> void:
	text = text_now
	tooltip_text = tip
	disabled = not enabled
