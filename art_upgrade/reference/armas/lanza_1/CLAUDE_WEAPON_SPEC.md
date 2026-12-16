# Arma: Lanza cutre (`lanza_1`) — Guía técnica para Claude / Sculta / Godot 4

Lanza arrojadiza/cuerpo a cuerpo (1.70 m): asta de madera mal desbastada, punta ancha en hoja de hierro ennegrecido atada con cuero/cordel y regatón de chapa doblada.

- **Escalón**: `mineral_cutre`
- **Ruta lista para repo**: `art_upgrade/reference/armas/lanza_1/`

## Archivos incluidos
1. **`lanza_1_ref_sheet.png`**: lámina ortográfica 1:1 (`1400×920`, fondo `#808080`, 5 tonos planos sin sombras ni perspectiva).
2. **`icon_lanza_1_48x48.png`**: icono nativo `48×48` pixel art, alpha transparente, contorno `1 px` `#090807`, luz desde arriba-izquierda.
3. **Bonus `A2`**: `icon_lanza_1_16x16.png` y `icon_lanza_1_16x16_x3_48x48.png`.
4. **`weapon_meta.json`**: metadatos estructurados.

## Medidas exactas (metros, tamaño real 1:1)
- `total_length`: `1.7`
- `head_length`: `0.34`
- `head_max_width`: `0.19`
- `head_thickness`: `0.012`
- `shaft_length`: `1.25`
- `shaft_diameter`: `0.036`
- `butt_cap_length`: `0.11`

## Punto de agarre / Origen (`0, 0, 0`)
- `description`: `Throwing/thrusting balance point (wrapped leather grip)`
- `distance_from_butt_m`: `0.82`
- `distance_to_tip_m`: `0.88`

## Paleta plana (5 tonos + contorno)
- `#22201e` — `blackened_iron`
- `#4a4540` — `forged_iron`
- `#736b61` — `burnished_edge`
- `#5c321d` — `wood_and_rust`
- `#a07c3b` — `cord_lashing`
- `#090807` — `outline`

## Importación en Godot 4
- **Icono**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
- **Modelo 3D (Sculta / Blender `.glb`)**: respetar el origen `(0, 0, 0)` marcado con la diana roja y mantener silueta low-poly limpia legible desde cámara isométrica.
