# Arma: Vara de madera (`vara_madera`) — Guía técnica para Claude / Sculta / Godot 4

Bastón bō recto de madera (1.60 m), ligeramente más grueso en el centro, 3 vendas (centro y extremos), puntas redondeadas oscurecidas.

- **Escalón**: `madera`
- **Ruta lista para repo**: `art_upgrade/reference/armas/vara_madera/`

## Archivos incluidos
1. **`vara_madera_ref_sheet.png`**: lámina ortográfica 1:1 (`1400×920`, fondo `#808080`, 5 tonos planos sin sombras ni perspectiva).
2. **`icon_vara_madera_48x48.png`**: icono nativo `48×48` pixel art, alpha transparente, contorno `1 px` `#090807`, luz desde arriba-izquierda.
3. **Bonus `A2`**: `icon_vara_madera_16x16.png` y `icon_vara_madera_16x16_x3_48x48.png`.
4. **`weapon_meta.json`**: metadatos estructurados.

## Medidas exactas (metros, tamaño real 1:1)
- `total_length`: `1.6`
- `center_diameter`: `0.036`
- `tip_diameter`: `0.026`
- `center_wrap_length`: `0.3`
- `end_wrap_length`: `0.1`

## Punto de agarre / Origen (`0, 0, 0`)
- `description`: `Exact center of bō staff (center cloth grip)`
- `distance_from_bottom_m`: `0.8`
- `distance_to_top_m`: `0.8`

## Paleta plana (5 tonos + contorno)
- `#2a190e` — `wood_dark_tips`
- `#5b3a20` — `wood_stave`
- `#81572f` — `wood_bevel`
- `#a07c3b` — `hemp_cord`
- `#736b61` — `cloth_wraps`
- `#090807` — `outline`

## Importación en Godot 4
- **Icono**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
- **Modelo 3D (Sculta / Blender `.glb`)**: respetar el origen `(0, 0, 0)` marcado con la diana roja y mantener silueta low-poly limpia legible desde cámara isométrica.
