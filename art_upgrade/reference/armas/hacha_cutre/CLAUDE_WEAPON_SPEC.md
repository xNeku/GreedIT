# Arma: Hacha Cutre — Guía técnica para Claude / Blender / Godot 4

Carpeta autocontenida (`art_upgrade/reference/armas/hacha_cutre/`) con la lámina ortográfica y el icono pixel art 48×48 de un **hacha cutre de una mano** (cabeza barbada de hierro oxidado con 2 mellas feas, atada con alambre/collarín de latón bajo el ojo, mango nudoso de madera ligeramente curvado con vendaje oscuro).

## Contenido de la carpeta

1. **[hacha_cutre_ref_sheet.png](hacha_cutre_ref_sheet.png)** (`1400×920`, fondo gris liso `#808080`, 5 tonos planos, escala 1:1).
2. **[icon_hacha_cutre_48x48.png](icon_hacha_cutre_48x48.png)** (`48×48`, alpha transparente, contorno `1 px` `#090807`).
3. **Bonus `A2`**: `icon_hacha_cutre_16x16.png` y `icon_hacha_cutre_16x16_x3_48x48.png`.
4. **[weapon_meta.json](weapon_meta.json)**.

## Medidas exactas para el modelo 3D (Blender → Godot `.glb`)

- **Largo total (`+Y`)**: **`0.680 m`**
  - Mango de madera nudoso con ligera curva ergonómica y vendaje oscuro inferior: `0.000 m → 0.680 m`
  - Cabeza barbada de hierro oxidado + collarín de alambre de latón: `0.450 m → 0.660 m` (`0.210 m` alto × `0.210 m` alcance total × `0.042 m` grosor de ojo afinándose hacia el filo curvo mellado)
- **Origen (`0, 0, 0`)**: centro del vendaje inferior a **`y = 0.180 m`** desde la base del mango (`-0.180 m` a la base, `+0.500 m` al extremo superior).
- **Importación icono Godot 4**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
