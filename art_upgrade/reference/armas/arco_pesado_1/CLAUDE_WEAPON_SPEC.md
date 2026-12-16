# Arma: Arco pesado I (`arco_pesado_1`) — Guía técnica para Claude / Sculta / Godot 4

Arco largo pesado (1.70 m): palas gruesas con 3 refuerzos de hierro por pala, pletina de apoyo para flecha y agarre ancho de cuero negro.

- **Escalón**: `hierro_1`
- **Ruta lista para repo**: `art_upgrade/reference/armas/arco_pesado_1/`

## Archivos incluidos
1. **`arco_pesado_1_ref_sheet.png`**: lámina ortográfica 1:1 (`1400×920`, fondo `#808080`, 5 tonos planos sin sombras ni perspectiva).
2. **`icon_arco_pesado_1_48x48.png`**: icono nativo `48×48` pixel art, alpha transparente, contorno `1 px` `#090807`, luz desde arriba-izquierda.
3. **Bonus `A2`**: `icon_arco_pesado_1_16x16.png` y `icon_arco_pesado_1_16x16_x3_48x48.png`.
4. **`weapon_meta.json`**: metadatos estructurados.

## Medidas exactas (metros, tamaño real 1:1)
- `total_length`: `1.7`
- `brace_height`: `0.26`
- `grip_length`: `0.28`
- `reinforcements_per_limb`: `3`

## Punto de agarre / Origen (`0, 0, 0`)
- `description`: `Center of wide black-leather grip directly below arrow-rest shelf`
- `distance_from_lower_tip_m`: `0.85`
- `distance_to_upper_tip_m`: `0.85`

## Paleta plana (5 tonos + contorno)
- `#2b2d30` — `iron_reinforcements`
- `#5f6266` — `iron_limbs`
- `#8e9195` — `iron_spine_shelf`
- `#b9bbbb` — `string_rivets`
- `#1f1c1b` — `black_leather_grip`
- `#090807` — `outline`

## Importación en Godot 4
- **Icono**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
- **Modelo 3D (Sculta / Blender `.glb`)**: respetar el origen `(0, 0, 0)` marcado con la diana roja y mantener silueta low-poly limpia legible desde cámara isométrica.
