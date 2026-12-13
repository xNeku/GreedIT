# Arma: Espada de Madera — Guía técnica para Claude / Blender / Godot 4

Carpeta autocontenida (`art_upgrade/reference/armas/espada_madera/`) con la lámina ortográfica y el icono pixel art 48×48 de una **espada de madera de entrenamiento / inicial** (tabla tallada con vetas y muescas, guarda clavada y atada con cuerda de cáñamo, mango vendado en tela sucia y pomo tosco de madera).

## Contenido de la carpeta

1. **[espada_madera_ref_sheet.png](espada_madera_ref_sheet.png)** (`1400×920`, fondo gris liso `#808080`, 5 tonos planos, escala 1:1).
2. **[icon_espada_madera_48x48.png](icon_espada_madera_48x48.png)** (`48×48`, alpha transparente, contorno `1 px` `#090807`).
3. **Bonus `A2`**: `icon_espada_madera_16x16.png` y `icon_espada_madera_16x16_x3_48x48.png`.
4. **[weapon_meta.json](weapon_meta.json)**.

## Medidas exactas para el modelo 3D (Blender → Godot `.glb`)

- **Largo total (`+Y`)**: **`0.820 m`**
  - Pomo de madera: `0.000 m → 0.030 m`
  - Mango vendado en tela: `0.030 m → 0.165 m` (`0.135 m`)
  - Guarda de madera atada con cáñamo + clavo: `0.165 m → 0.200 m` (`0.035 m` alto × **`0.190 m`** ancho)
  - Hoja de tabla tallada con muescas: `0.200 m → 0.820 m` (`0.620 m` largo × `0.082 m` ancho × `0.018 m` grosor)
- **Origen (`0, 0, 0`)**: centro del mango vendado a **`y = 0.098 m`** desde la base del pomo (`-0.098 m` al pomo, `+0.722 m` a la punta).
- **Importación icono Godot 4**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
