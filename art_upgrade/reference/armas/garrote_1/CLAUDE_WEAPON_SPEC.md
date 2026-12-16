# Arma: Garrote I (`garrote_1`) — Guía técnica para Claude / Sculta / Godot 4

Maza compacta de hierro limpio (0.70 m): cabeza con 6 aletas verticales, mango de hierro forrado en cuero negro con anillo de latón limpio.

- **Escalón**: `hierro_1`
- **Ruta lista para repo**: `art_upgrade/reference/armas/garrote_1/`

## Archivos incluidos
1. **`garrote_1_ref_sheet.png`**: lámina ortográfica 1:1 (`1400×920`, fondo `#808080`, 5 tonos planos sin sombras ni perspectiva).
2. **`icon_garrote_1_48x48.png`**: icono nativo `48×48` pixel art, alpha transparente, contorno `1 px` `#090807`, luz desde arriba-izquierda.
3. **Bonus `A2`**: `icon_garrote_1_16x16.png` y `icon_garrote_1_16x16_x3_48x48.png`.
4. **`weapon_meta.json`**: metadatos estructurados.

## Medidas exactas (metros, tamaño real 1:1)
- `total_length`: `0.7`
- `head_height`: `0.19`
- `head_diameter`: `0.15`
- `flange_count`: `6`
- `grip_length`: `0.21`

## Punto de agarre / Origen (`0, 0, 0`)
- `description`: `Center of black leather grip below brass ring`
- `distance_from_pommel_bottom_m`: `0.135`
- `distance_to_top_m`: `0.565`

## Paleta plana (5 tonos + contorno)
- `#2b2d30` — `black_leather_and_core`
- `#5f6266` — `iron_clean`
- `#8e9195` — `iron_flanges`
- `#b9bbbb` — `flange_highlight`
- `#b08d4a` — `clean_brass_ring`
- `#090807` — `outline`

## Importación en Godot 4
- **Icono**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
- **Modelo 3D (Sculta / Blender `.glb`)**: respetar el origen `(0, 0, 0)` marcado con la diana roja y mantener silueta low-poly limpia legible desde cámara isométrica.
