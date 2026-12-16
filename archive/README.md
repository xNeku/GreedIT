# Archivo (Godot no lo carga: `.gdignore`)

`armas/`: las armas tal y como estaban antes de «Tipos de golpe 1» (diciembre 2026), con todos sus combos, cargas,
clics derechos, guardias, posturas y secuencias. El dueño pidió dejar en el juego solo el golpe inicial de cada
subfamilia y guardar lo demás porque algunas mecánicas se volverán a usar.

Para recuperar un ataque: copia su `[sub_resource]` (y los `ext_resource` que use) al `.tres` del arma en
`src/equipment/items/`. Las rutas `res://` de dentro siguen valiendo. Hacha cutre y las dagas dobles están aquí enteras.
