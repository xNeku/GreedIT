# Arma: Arco cutre (`arco_cutre`) — Guía técnica para Claude / Sculta / Godot 4

Arco corto de una pieza (1.10 m) de madera tosca con nudos, refuerzos de chapa de hierro clavada en las palas, cuerda de tripa y agarre de cuero viejo.

- **Escalón**: `mineral_cutre`
- **Ruta lista para repo**: `art_upgrade/reference/armas/arco_cutre/`

## Archivos incluidos
1. **`arco_cutre_ref_sheet.png`**: lámina ortográfica 1:1 (`1400×920`, fondo `#808080`, 5 tonos planos sin sombras ni perspectiva).
2. **`icon_arco_cutre_48x48.png`**: icono nativo `48×48` pixel art, alpha transparente, contorno `1 px` `#090807`, luz desde arriba-izquierda.
3. **Bonus `A2`**: `icon_arco_cutre_16x16.png` y `icon_arco_cutre_16x16_x3_48x48.png`.
4. **`weapon_meta.json`**: metadatos estructurados.

## Medidas exactas (metros, tamaño real 1:1)
- `total_length`: `1.1`
- `brace_height`: `0.17`
- `grip_length`: `0.18`
- `limb_max_thickness`: `0.034`

## Punto de agarre / Origen (`0, 0, 0`)
- `description`: `Center of old leather grip`
- `distance_from_lower_tip_m`: `0.55`
- `distance_to_upper_tip_m`: `0.55`

## Paleta plana (5 tonos + contorno)
- `#22201e` — `old_leather_knots`
- `#4a4540` — `nailed_iron_patches`
- `#736b61` — `gut_string`
- `#5c321d` — `rough_wood`
- `#a07c3b` — `brass_nails_wire`
- `#090807` — `outline`

## Importación en Godot 4
- **Icono**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
- **Modelo 3D (Sculta / Blender `.glb`)**: respetar el origen `(0, 0, 0)` marcado con la diana roja y mantener silueta low-poly limpia legible desde cámara isométrica.
