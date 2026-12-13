# Arma: Arco de Madera — Guía técnica para Claude / Blender / Godot 4

Carpeta autocontenida (`art_upgrade/reference/armas/arco_madera/`) con la lámina ortográfica y el icono pixel art 48×48 de un **arco rústico de madera** (pala tallada en perfil en D con nudos naturales, agarre central envuelto en cuero oscuro, ataduras de cáñamo y cuerda tensada).

## Contenido de la carpeta

1. **[arco_madera_ref_sheet.png](arco_madera_ref_sheet.png)** (`1400×920`, fondo gris liso `#808080`, 5 tonos planos, escala 1:1).
2. **[icon_arco_madera_48x48.png](icon_arco_madera_48x48.png)** (`48×48`, alpha transparente, contorno `1 px` `#090807`).
3. **Bonus `A2`**: `icon_arco_madera_16x16.png` y `icon_arco_madera_16x16_x3_48x48.png`.
4. **[weapon_meta.json](weapon_meta.json)**.

## Medidas exactas para el modelo 3D (Blender → Godot `.glb`)

- **Largo total (`+Y`)**: **`1.350 m`**
  - Pala curva de madera (sección en D): `0.032 m` ancho × `0.026 m` grosor en el centro, afinándose hacia los extremos (`~0.014 m`)
  - Fistmele / distancia agarre→cuerda: **`0.190 m`** (profundidad total arco + cuerda `0.220 m`)
  - Agarre central de cuero + ataduras de cáñamo: `0.210 m` centrado en el arco
- **Origen (`0, 0, 0`)**: centro exacto del agarre de cuero a **`y = 0.675 m`** desde la punta inferior (en Godot `BoneAttachment3D` de mano izquierda, el lomo del arco mira hacia `+Z` / objetivo y la cuerda hacia `-Z`).
- **Importación icono Godot 4**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
