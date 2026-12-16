# Arma: Daga I (`daga_1`) — Guía técnica para Claude / Sculta / Godot 4

Daga de hierro limpio medio dentada (0.34 m): filo liso derecho, dientes de sierra en la mitad inferior izquierda, punta de aguja, guarda recta, banda negra en espiral y pomo en gota.

- **Escalón**: `hierro_1`
- **Ruta lista para repo**: `art_upgrade/reference/armas/daga_1/`

## Archivos incluidos
1. **`daga_1_ref_sheet.png`**: lámina ortográfica 1:1 (`1400×920`, fondo `#808080`, 5 tonos planos sin sombras ni perspectiva).
2. **`icon_daga_1_48x48.png`**: icono nativo `48×48` pixel art, alpha transparente, contorno `1 px` `#090807`, luz desde arriba-izquierda.
3. **Bonus `A2`**: `icon_daga_1_16x16.png` y `icon_daga_1_16x16_x3_48x48.png`.
4. **`weapon_meta.json`**: metadatos estructurados.

## Medidas exactas (metros, tamaño real 1:1)
- `total_length`: `0.34`
- `blade_length`: `0.22`
- `blade_max_width`: `0.028`
- `blade_max_thickness`: `0.005`
- `guard_width`: `0.072`
- `guard_height`: `0.014`
- `grip_length`: `0.084`
- `pommel_height`: `0.022`

## Punto de agarre / Origen (`0, 0, 0`)
- `description`: `Center of spiral black-band grip`
- `distance_from_pommel_bottom_m`: `0.064`
- `distance_to_blade_tip_m`: `0.276`

## Paleta plana (5 tonos + contorno)
- `#2b2d30` — `iron_dark`
- `#5f6266` — `iron_clean`
- `#8e9195` — `iron_edge`
- `#b9bbbb` — `edge_highlight`
- `#1f1c1b` — `black_leather_band`
- `#090807` — `outline`

## Importación en Godot 4
- **Icono**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
- **Modelo 3D (Sculta / Blender `.glb`)**: respetar el origen `(0, 0, 0)` marcado con la diana roja y mantener silueta low-poly limpia legible desde cámara isométrica.
