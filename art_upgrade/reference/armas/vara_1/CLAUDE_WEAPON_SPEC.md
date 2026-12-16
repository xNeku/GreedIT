# Arma: Vara I (`vara_1`) — Guía técnica para Claude / Sculta / Godot 4

Bastón bō de madera oscura limpia (1.60 m): casquillos de hierro en ambas puntas, 2 anillos de hierro a 1/3 de cada extremo y banda negra central.

- **Escalón**: `hierro_1`
- **Ruta lista para repo**: `art_upgrade/reference/armas/vara_1/`

## Archivos incluidos
1. **`vara_1_ref_sheet.png`**: lámina ortográfica 1:1 (`1400×920`, fondo `#808080`, 5 tonos planos sin sombras ni perspectiva).
2. **`icon_vara_1_48x48.png`**: icono nativo `48×48` pixel art, alpha transparente, contorno `1 px` `#090807`, luz desde arriba-izquierda.
3. **Bonus `A2`**: `icon_vara_1_16x16.png` y `icon_vara_1_16x16_x3_48x48.png`.
4. **`weapon_meta.json`**: metadatos estructurados.

## Medidas exactas (metros, tamaño real 1:1)
- `total_length`: `1.6`
- `shaft_diameter`: `0.036`
- `cap_length`: `0.13`
- `ring_positions_m`: `[0.53, 1.07]`
- `center_band_length`: `0.28`

## Punto de agarre / Origen (`0, 0, 0`)
- `description`: `Exact center of dark-wood bō (black grip band)`
- `distance_from_bottom_m`: `0.8`
- `distance_to_top_m`: `0.8`

## Paleta plana (5 tonos + contorno)
- `#2b2d30` — `black_grip_band`
- `#5f6266` — `iron_caps_rings`
- `#8e9195` — `iron_edge`
- `#b9bbbb` — `edge_highlight_rivets`
- `#4a3120` — `clean_dark_wood`
- `#090807` — `outline`

## Importación en Godot 4
- **Icono**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
- **Modelo 3D (Sculta / Blender `.glb`)**: respetar el origen `(0, 0, 0)` marcado con la diana roja y mantener silueta low-poly limpia legible desde cámara isométrica.
