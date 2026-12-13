# Arma: Martillo Grande Cutre — Guía técnica para Claude / Blender / Godot 4

Carpeta autocontenida (`art_upgrade/reference/armas/martillo_cutre/`) con la lámina ortográfica y el icono pixel art 48×48 de un **martillo / maza grande cutre a dos manos** (bloque macizo de hierro forjado tosco y abollado, sujeto con flejes torcidos y alambre de latón a un asta gruesa de madera agrietada con dos tramos vendados).

## Contenido de la carpeta

1. **[martillo_cutre_ref_sheet.png](martillo_cutre_ref_sheet.png)** (`1400×920`, fondo gris liso `#808080`, 5 tonos planos, escala 1:1).
2. **[icon_martillo_cutre_48x48.png](icon_martillo_cutre_48x48.png)** (`48×48`, alpha transparente, contorno `1 px` `#090807`).
3. **Bonus `A2`**: `icon_martillo_cutre_16x16.png` y `icon_martillo_cutre_16x16_x3_48x48.png`.
4. **[weapon_meta.json](weapon_meta.json)**.

## Medidas exactas para el modelo 3D (Blender → Godot `.glb`)

- **Largo total (`+Y`)**: **`1.280 m`**
  - Asta de madera nudosa (`Ø 0.055 m`, contera de hierro abajo, 2 vendajes oscuros de agarre y extremo sobresaliendo `0.04 m` arriba): `0.000 m → 1.280 m`
  - Cabeza masiva de hierro abollado (cara plana golpeada + cuña trasera roma + flejes y cinta diagonal de latón): `1.020 m → 1.240 m` (`0.220 m` alto × **`0.330 m`** ancho × `0.140 m` fondo)
- **Origen (`0, 0, 0`)**: agarre de la mano principal (vendaje superior) a **`y = 0.540 m`** desde la base del asta (`-0.540 m` a la contera, `+0.740 m` al extremo superior).
- **Importación icono Godot 4**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
