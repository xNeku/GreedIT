# Arma: Hacha pequeña I (`hacha_pequena_1`) — Guía técnica para Claude / Sculta / Godot 4

Hacha de mano de hierro limpio (0.45 m): hoja en barba, pico trasero corto, 2 remaches en el ojo, mango ligeramente curvado de madera clara limpia con banda negra en la base.

- **Escalón**: `hierro_1`
- **Ruta lista para repo**: `art_upgrade/reference/armas/hacha_pequena_1/`

## Archivos incluidos
1. **`hacha_pequena_1_ref_sheet.png`**: lámina ortográfica 1:1 (`1400×920`, fondo `#808080`, 5 tonos planos sin sombras ni perspectiva).
2. **`icon_hacha_pequena_1_48x48.png`**: icono nativo `48×48` pixel art, alpha transparente, contorno `1 px` `#090807`, luz desde arriba-izquierda.
3. **Bonus `A2`**: `icon_hacha_pequena_1_16x16.png` y `icon_hacha_pequena_1_16x16_x3_48x48.png`.
4. **`weapon_meta.json`**: metadatos estructurados.

## Medidas exactas (metros, tamaño real 1:1)
- `total_length`: `0.45`
- `head_height`: `0.14`
- `head_width_with_spike`: `0.17`
- `eye_thickness`: `0.028`
- `haft_length`: `0.45`

## Punto de agarre / Origen (`0, 0, 0`)
- `description`: `Black band near lower end of light-wood handle`
- `distance_from_handle_bottom_m`: `0.105`
- `distance_to_top_m`: `0.345`

## Paleta plana (5 tonos + contorno)
- `#2b2d30` — `iron_dark_and_black_band`
- `#5f6266` — `iron_clean`
- `#8e9195` — `iron_edge`
- `#b9bbbb` — `edge_highlight_rivets`
- `#a8794c` — `clean_light_wood`
- `#090807` — `outline`

## Importación en Godot 4
- **Icono**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
- **Modelo 3D (Sculta / Blender `.glb`)**: respetar el origen `(0, 0, 0)` marcado con la diana roja y mantener silueta low-poly limpia legible desde cámara isométrica.
