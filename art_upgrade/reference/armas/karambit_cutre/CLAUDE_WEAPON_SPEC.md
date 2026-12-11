# Arma: Karambit Cutre (Daga Curva Oxidada) — Guía técnica para Claude / Blender / Godot 4

Carpeta autocontenida (`art_upgrade/reference/armas/`) con la lámina ortográfica y el icono pixel art 48×48 de un **karambit pobre, oxidado y chapucero** (arma inicial / loot común de bandido).

## Contenido de la carpeta

1. **[karambit_cutre_ref_sheet.png](karambit_cutre_ref_sheet.png)** (`1400×920`, fondo gris liso `#808080`):
   - **Vista frontal**, **Vista lateral** (grosor real) y **Sección collarín/hoja**, a escala 1:1 (`2400 px = 1.00 m`), sin sombras ni perspectiva.
   - **5 colores planos exactos** de `palette.png`:
     - `#22201e` — Hierro tosco ennegrecido (lomo sin pulir y espiga expuesta)
     - `#4a4540` — Hierro forjado viejo (hoja curva y aro)
     - `#736b61` — Filo interior mal afilado (con 2 mellas visibles)
     - `#5c321d` — Óxido abundante en hoja y aro + tiras irregulares de trapo/cuero en el mango
     - `#a07c3b` — Collarín torcido de latón sucio con remache de hierro + alambre inferior
2. **[icon_karambit_cutre_48x48.png](icon_karambit_cutre_48x48.png)**:
   - Icono **48×48 px** pixel art nativo, fondo transparente (`alpha = 0`, incluido el agujero interior del aro), contorno oscuro exacto de **1 px** (`#090807`).
3. **Bonus compatibilidad `A2`**: `icon_karambit_cutre_16x16.png` y `icon_karambit_cutre_16x16_x3_48x48.png`.
4. **[weapon_meta.json](weapon_meta.json)**: medidas en metros y punto de agarre en JSON.

---

## Medidas exactas para el modelo 3D (Blender → Godot `.glb`)

- **Largo total (`+Y`)**: **`0.280 m`**
  - Aro trasero de hierro martillado: `0.000 m → 0.040 m` (diámetro exterior `~0.039 m`, hueco interior **`0.024 m`**, grosor `0.008 m`)
  - Mango envuelto con trapo/cuero desigual: `0.040 m → 0.130 m` (`0.090 m` de largo, grosor irregular `~0.016 m`, tira suelta pequeña colgando en el lateral)
  - Collarín de latón torcido (sin guarda): `y ≈ 0.125 m → 0.136 m` (`0.028 m × 0.012 m`, con remache central de hierro)
  - Hoja curva en garra (un solo filo interior): `0.130 m → 0.280 m` (`0.150 m` de altura, grosor `0.005 m` en el lomo afinándose en cuña hacia el filo cóncavo mellado, punta ganchuda hacia `+X`)
- **Punto de agarre / Origen (`0, 0, 0`)**:
  - Origen del `.glb` en el centro del mango: **`y = 0.085 m`** medido desde la base del aro (`-0.085 m` al fondo del aro, `+0.195 m` a la cúspide de la curva).
  - **En Godot (`BoneAttachment3D`)**:
    - Agarre normal (daga/hoz hacia delante): hoja apuntando hacia `+Y` con el filo cóncavo hacia el frente (`+Z`/`+X` según tu rig).
    - Agarre *reverse grip* clásico de karambit (garra saliendo por debajo del puño, índice en el aro): rotar `180°` en el eje lateral del socket de la mano.
- **Importación del icono en Godot 4**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
