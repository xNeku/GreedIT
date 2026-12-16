# Arma: Hacha I (`hacha_1`) — Guía técnica para Claude / Sculta / Godot 4

Hacha a 2 manos de hierro limpio (1.10 m): cabeza grande en media luna con agujero decorativo, mango largo de madera clara con banda negra y contera de hierro.

- **Escalón**: `hierro_1`
- **Ruta lista para repo**: `art_upgrade/reference/armas/hacha_1/`

## Archivos incluidos
1. **`hacha_1_ref_sheet.png`**: lámina ortográfica 1:1 (`1400×920`, fondo `#808080`, 5 tonos planos sin sombras ni perspectiva).
2. **`icon_hacha_1_48x48.png`**: icono nativo `48×48` pixel art, alpha transparente, contorno `1 px` `#090807`, luz desde arriba-izquierda.
3. **Bonus `A2`**: `icon_hacha_1_16x16.png` y `icon_hacha_1_16x16_x3_48x48.png`.
4. **`weapon_meta.json`**: metadatos estructurados.

## Medidas exactas (metros, tamaño real 1:1)
- `total_length`: `1.1`
- `head_height`: `0.4`
- `head_width`: `0.36`
- `decorative_hole_diameter`: `0.078`
- `shaft_diameter`: `0.045`

## Punto de agarre / Origen (`0, 0, 0`)
- `description`: `Main hand grip on black band of 2H light-wood shaft`
- `distance_from_butt_m`: `0.41`
- `distance_to_top_m`: `0.69`

## Paleta plana (5 tonos + contorno)
- `#2b2d30` — `iron_dark_and_black_band`
- `#5f6266` — `iron_clean_crescent`
- `#8e9195` — `iron_edge`
- `#b9bbbb` — `edge_highlight`
- `#a8794c` — `clean_light_wood`
- `#090807` — `outline`

## Importación en Godot 4
- **Icono**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
- **Modelo 3D (Sculta / Blender `.glb`)**: respetar el origen `(0, 0, 0)` marcado con la diana roja y mantener silueta low-poly limpia legible desde cámara isométrica.
