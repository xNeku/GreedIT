# Arma: Espada I (`espada_1`) — Guía técnica para Claude / Sculta / Godot 4

Espada de 1 mano sobria de hierro limpio (0.90 m): doble filo recto con acanaladura, guarda en cruz con puntas algo caídas, mango con banda negra y pomo de disco.

- **Escalón**: `hierro_1`
- **Ruta lista para repo**: `art_upgrade/reference/armas/espada_1/`

## Archivos incluidos
1. **`espada_1_ref_sheet.png`**: lámina ortográfica 1:1 (`1400×920`, fondo `#808080`, 5 tonos planos sin sombras ni perspectiva).
2. **`icon_espada_1_48x48.png`**: icono nativo `48×48` pixel art, alpha transparente, contorno `1 px` `#090807`, luz desde arriba-izquierda.
3. **Bonus `A2`**: `icon_espada_1_16x16.png` y `icon_espada_1_16x16_x3_48x48.png`.
4. **`weapon_meta.json`**: metadatos estructurados.

## Medidas exactas (metros, tamaño real 1:1)
- `total_length`: `0.9`
- `blade_length`: `0.7`
- `blade_max_width`: `0.066`
- `blade_max_thickness`: `0.008`
- `guard_width`: `0.2`
- `guard_height`: `0.025`
- `grip_length`: `0.125`
- `pommel_diameter`: `0.05`

## Punto de agarre / Origen (`0, 0, 0`)
- `description`: `Center of black-band leather grip`
- `distance_from_pommel_bottom_m`: `0.114`
- `distance_to_blade_tip_m`: `0.786`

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
