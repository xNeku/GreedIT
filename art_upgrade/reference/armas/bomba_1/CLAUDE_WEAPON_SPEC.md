# Arma: Bomba I (`bomba_1`) — Guía técnica para Claude / Sculta / Godot 4

Bomba esférica arrojadiza de hierro limpio (Ø 0.17 m): 2 bandas cruzadas con remaches, cuello de latón limpio y mecha trenzada.

- **Escalón**: `hierro_1`
- **Ruta lista para repo**: `art_upgrade/reference/armas/bomba_1/`

## Archivos incluidos
1. **`bomba_1_ref_sheet.png`**: lámina ortográfica 1:1 (`1400×920`, fondo `#808080`, 5 tonos planos sin sombras ni perspectiva).
2. **`icon_bomba_1_48x48.png`**: icono nativo `48×48` pixel art, alpha transparente, contorno `1 px` `#090807`, luz desde arriba-izquierda.
3. **Bonus `A2`**: `icon_bomba_1_16x16.png` y `icon_bomba_1_16x16_x3_48x48.png`.
4. **`weapon_meta.json`**: metadatos estructurados.

## Medidas exactas (metros, tamaño real 1:1)
- `sphere_diameter`: `0.17`
- `total_height_with_fuse`: `0.23`
- `neck_diameter`: `0.04`

## Punto de agarre / Origen (`0, 0, 0`)
- `description`: `Geometric center of iron sphere (spin & throw origin)`
- `offset_from_center_m`: `0.0`

## Paleta plana (5 tonos + contorno)
- `#2b2d30` — `iron_bands`
- `#5f6266` — `iron_sphere`
- `#8e9195` — `iron_rim`
- `#b9bbbb` — `rivet_highlight`
- `#b08d4a` — `clean_brass_neck_fuse`
- `#090807` — `outline`

## Importación en Godot 4
- **Icono**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
- **Modelo 3D (Sculta / Blender `.glb`)**: respetar el origen `(0, 0, 0)` marcado con la diana roja y mantener silueta low-poly limpia legible desde cámara isométrica.
