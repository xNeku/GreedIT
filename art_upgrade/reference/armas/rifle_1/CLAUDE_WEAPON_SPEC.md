# Arma: Rifle I (`rifle_1`) — Guía técnica para Claude / Sculta / Godot 4

Rifle de cerrojo limpio sin óxido (1.10 m): cañón largo de hierro con abrazaderas limpias, culata recta de madera clara, cerrojo con manilla en bola y guardamonte.

- **Escalón**: `hierro_1`
- **Ruta lista para repo**: `art_upgrade/reference/armas/rifle_1/`

## Archivos incluidos
1. **`rifle_1_ref_sheet.png`**: lámina ortográfica 1:1 (`1400×920`, fondo `#808080`, 5 tonos planos sin sombras ni perspectiva).
2. **`icon_rifle_1_48x48.png`**: icono nativo `48×48` pixel art, alpha transparente, contorno `1 px` `#090807`, luz desde arriba-izquierda.
3. **Bonus `A2`**: `icon_rifle_1_16x16.png` y `icon_rifle_1_16x16_x3_48x48.png`.
4. **`weapon_meta.json`**: metadatos estructurados.

## Medidas exactas (metros, tamaño real 1:1)
- `total_length`: `1.1`
- `stock_length`: `0.41`
- `barrel_length`: `0.69`
- `barrel_diameter`: `0.022`

## Punto de agarre / Origen (`0, 0, 0`)
- `description`: `Pistol-grip wrist behind trigger (add Muzzle Marker3D at +0.782 m forward)`
- `distance_from_butt_m`: `0.318`
- `distance_to_muzzle_m`: `0.782`

## Paleta plana (5 tonos + contorno)
- `#2b2d30` — `iron_bands_receiver`
- `#5f6266` — `iron_barrel`
- `#8e9195` — `iron_bolt_edge`
- `#b9bbbb` — `bolt_knob_highlight`
- `#a8794c` — `clean_light_wood`
- `#090807` — `outline`

## Importación en Godot 4
- **Icono**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
- **Modelo 3D (Sculta / Blender `.glb`)**: respetar el origen `(0, 0, 0)` marcado con la diana roja y mantener silueta low-poly limpia legible desde cámara isométrica.
