# Arma: Estrella ninja I (`estrella_ninja_1`) — Guía técnica para Claude / Sculta / Godot 4

Shuriken plano de 4 puntas (0.12 m, 5 mm grosor) con agujero central, hierro ennegrecido con filos bruñidos y 1 punta mellada.

- **Escalón**: `mineral_cutre`
- **Ruta lista para repo**: `art_upgrade/reference/armas/estrella_ninja_1/`

## Archivos incluidos
1. **`estrella_ninja_1_ref_sheet.png`**: lámina ortográfica 1:1 (`1400×920`, fondo `#808080`, 5 tonos planos sin sombras ni perspectiva).
2. **`icon_estrella_ninja_1_48x48.png`**: icono nativo `48×48` pixel art, alpha transparente, contorno `1 px` `#090807`, luz desde arriba-izquierda.
3. **Bonus `A2`**: `icon_estrella_ninja_1_16x16.png` y `icon_estrella_ninja_1_16x16_x3_48x48.png`.
4. **`weapon_meta.json`**: metadatos estructurados.

## Medidas exactas (metros, tamaño real 1:1)
- `diameter_tip_to_tip`: `0.12`
- `thickness`: `0.005`
- `center_hole_diameter`: `0.015`

## Punto de agarre / Origen (`0, 0, 0`)
- `description`: `Center of shuriken hole (spin axis & throw origin)`
- `offset_from_center_m`: `0.0`

## Paleta plana (5 tonos + contorno)
- `#22201e` — `blackened_iron`
- `#4a4540` — `forged_iron`
- `#736b61` — `burnished_tips`
- `#5c321d` — `rust`
- `#a07c3b` — `dirty_brass_ring`
- `#090807` — `outline`

## Importación en Godot 4
- **Icono**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
- **Modelo 3D (Sculta / Blender `.glb`)**: respetar el origen `(0, 0, 0)` marcado con la diana roja y mantener silueta low-poly limpia legible desde cámara isométrica.
