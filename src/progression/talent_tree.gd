class_name TalentTree
extends Resource
## Una rama del árbol de Legado (Fuerza, Agilidad, Vida, Magia): sus talentos, color y fondo.

@export var id: StringName = &""
@export var display_name := ""
## Color de la rama (cabecera, líneas encendidas, brillo de los nodos).
@export var color := Color(0.8, 0.3, 0.2)
## Silueta de árbol del fondo (se tiñe con `color`).
@export var background: Texture2D
## Puntos gastados en la rama que pide cada fila (fila 2 = 2 × esto).
@export var points_per_row := 3
@export var talents: Array[TalentData] = []
