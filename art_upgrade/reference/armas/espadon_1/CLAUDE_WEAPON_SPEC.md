# Arma: Espadón I (`espadon_1`) — Guía técnica para Claude / Sculta / Godot 4

Espadón 2 manos de hierro limpio (1.50 m): hoja larga y ancha con recazo forrado en cuero negro sobre guarda ancha recta, mango largo y pomo en pera.

- **Escalón**: `hierro_1`
- **Ruta lista para repo**: `art_upgrade/reference/armas/espadon_1/`

## Archivos incluidos
1. **`espadon_1_ref_sheet.png`**: lámina ortográfica 1:1 (`1400×920`, fondo `#808080`, 5 tonos planos sin sombras ni perspectiva).
2. **`icon_espadon_1_48x48.png`**: icono nativo `48×48` pixel art, alpha transparente, contorno `1 px` `#090807`, luz desde arriba-izquierda.
3. **Bonus `A2`**: `icon_espadon_1_16x16.png` y `icon_espadon_1_16x16_x3_48x48.png`.
4. **`weapon_meta.json`**: metadatos estructurados.

## Medidas exactas (metros, tamaño real 1:1)
- `total_length`: `1.5`
- `blade_length`: `1.12`
- `ricasso_length`: `0.14`
- `blade_max_width`: `0.14`
- `blade_max_thickness`: `0.011`
- `guard_width`: `0.34`
- `guard_height`: `0.03`
- `grip_length`: `0.29`
- `pommel_height`: `0.06`

## Punto de agarre / Origen (`0, 0, 0`)
- `description`: `Upper hand grip on 2H handle (second hand on pommel or black-leather ricasso)`
- `distance_from_pommel_bottom_m`: `0.247`
- `distance_to_blade_tip_m`: `1.253`

## Paleta plana (5 tonos + contorno)
- `#2b2d30` — `iron_dark`
- `#5f6266` — `iron_clean`
- `#8e9195` — `iron_edge`
- `#b9bbbb` — `edge_highlight`
- `#1f1c1b` — `black_leather_ricasso_grip`
- `#090807` — `outline`

## Importación en Godot 4
- **Icono**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
- **Modelo 3D (Sculta / Blender `.glb`)**: respetar el origen `(0, 0, 0)` marcado con la diana roja y mantener silueta low-poly limpia legible desde cámara isométrica.
