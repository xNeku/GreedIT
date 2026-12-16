# Arma: Granada I (`granada_1`) — Guía técnica para Claude / Sculta / Godot 4

Granada ovalada de hierro limpio (0.12 m): cuerpo con gajos marcados en cuadrícula, tapa superior con palanca lateral y anilla de latón.

- **Escalón**: `hierro_1`
- **Ruta lista para repo**: `art_upgrade/reference/armas/granada_1/`

## Archivos incluidos
1. **`granada_1_ref_sheet.png`**: lámina ortográfica 1:1 (`1400×920`, fondo `#808080`, 5 tonos planos sin sombras ni perspectiva).
2. **`icon_granada_1_48x48.png`**: icono nativo `48×48` pixel art, alpha transparente, contorno `1 px` `#090807`, luz desde arriba-izquierda.
3. **Bonus `A2`**: `icon_granada_1_16x16.png` y `icon_granada_1_16x16_x3_48x48.png`.
4. **`weapon_meta.json`**: metadatos estructurados.

## Medidas exactas (metros, tamaño real 1:1)
- `total_height`: `0.12`
- `body_height`: `0.094`
- `body_diameter`: `0.064`

## Punto de agarre / Origen (`0, 0, 0`)
- `description`: `Center of iron oval grenade body (roll & throw origin)`
- `offset_from_center_m`: `0.0`

## Paleta plana (5 tonos + contorno)
- `#2b2d30` — `iron_grooves`
- `#5f6266` — `iron_body`
- `#8e9195` — `iron_lever_cap`
- `#b9bbbb` — `lever_highlight`
- `#b08d4a` — `clean_brass_ring`
- `#090807` — `outline`

## Importación en Godot 4
- **Icono**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
- **Modelo 3D (Sculta / Blender `.glb`)**: respetar el origen `(0, 0, 0)` marcado con la diana roja y mantener silueta low-poly limpia legible desde cámara isométrica.
