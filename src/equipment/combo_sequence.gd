class_name ComboSequence
extends Resource
## Secuencia de golpes de varias posturas que acaba en un remate (artista marcial, estilo juego de lucha).
## Por ejemplo [1, 1, 2, 3] = puño, puño, palma y el remate sale en vez del golpe de patada.

@export var display_name := ""
## Posturas de los golpes, en orden (1 = la primera postura). El último es el que se cambia por el remate.
@export var inputs: PackedInt32Array = []
@export var finisher: Attack3D
