class_name RarityData
extends Resource
## Una rareza de botín (común, poco común, raro, épico, legendario): su color y cómo cae y luce en el suelo.
## Cuanto más rara, más espectáculo (arco más alto, estela, haz de luz, chispas...). Todo se ajusta aquí.

@export var display_name := "Común"
## Color del nombre, del haz, de las chispas y de la luz.
@export var color := Color.WHITE
## Lo a menudo que sale frente a las demás (se suman las de todas las rarezas).
@export var weight := 50.0

@export_group("Caída")
## Altura del arco al salir del bicho (m).
@export var pop_height := 1.2
## Segundos que tarda en caer.
@export var pop_time := 0.45
## Vueltas que da en el aire.
@export var spin_turns := 1.0
## Botes al tocar el suelo.
@export_range(0, 4) var bounces := 1
## Estela de chispas mientras vuela.
@export var trail := false

@export_group("En el suelo")
## Altura a la que flota (0 = tumbado en el suelo).
@export var hover := 0.0
## Vueltas por segundo mientras flota.
@export var idle_spin := 0.0
## Haz de luz hacia el cielo (alto en m; 0 = sin haz).
@export var beam_height := 0.0
## Anillo de luz en el suelo (diámetro en m; 0 = sin anillo).
@export var ring_size := 0.0
## Luz de su color alrededor (0 = sin luz).
@export var light_energy := 0.0
## Chispas que giran a su alrededor.
@export var sparkles := false
## El nombre late (crece y encoge) para llamar la atención.
@export var label_pulse := false

@export_group("Al caer")
## Chispas que salta al tocar el suelo (0 = ninguna).
@export var burst_amount := 0
## Vibración de cámara al caer cerca de ti (0 = nada).
@export var shake := 0.0
## Sonido al caer (vacío = sin sonido).
@export var land_sound: AudioStream
