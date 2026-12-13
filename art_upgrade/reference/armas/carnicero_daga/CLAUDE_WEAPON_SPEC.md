# Arma: Machete de Carnicero (Formato Daga Asesino) — Guía técnica para Claude / Blender / Godot 4

Carpeta autocontenida (`art_upgrade/reference/armas/carnicero_daga/`) con la lámina ortográfica y el icono pixel art 48×48 de un **machete / cuchilla de carnicero clásico rectangular en formato compacto de daga asesino**, con **mango negro normal** de espiga completa (*full-tang*, 3 remaches, sin guarda).

## Contenido de la carpeta

1. **[carnicero_daga_ref_sheet.png](carnicero_daga_ref_sheet.png)** (`1400×920`, fondo gris liso `#808080`):
   - **Vista frontal**, **Vista lateral** (grosor real) y **Sección mango/hoja**, a escala 1:1 (`2125 px = 1.00 m`), sin sombras ni perspectiva.
   - **5 colores planos exactos** de `palette.png`:
     - `#22201e` — Mango negro liso (cachas negras normales) y lomo ennegrecido
     - `#4a4540` — Hierro forjado oscuro (hoja rectangular de carnicero)
     - `#736b61` — Filo bruñido recto (con 1 pequeña mella)
     - `#5c321d` — Óxido / manchas oscuras en el filo delantero y talón
     - `#a07c3b` — 3 remaches rasos de latón envejecido en el mango
2. **[icon_carnicero_daga_48x48.png](icon_carnicero_daga_48x48.png)**:
   - Icono **48×48 px** pixel art nativo, fondo transparente (`alpha = 0`, incluido el orificio de gancho interior), contorno oscuro exacto de **1 px** (`#090807`).
3. **Bonus compatibilidad `A2`**: `icon_carnicero_daga_16x16.png` y `icon_carnicero_daga_16x16_x3_48x48.png`.
4. **[weapon_meta.json](weapon_meta.json)**: medidas en metros y punto de agarre en JSON.

---

## Medidas exactas para el modelo 3D (Blender → Godot `.glb`)

- **Largo total (`+Y`)**: **`0.320 m`**
  - Mango negro normal ergonómico (cachas negras lisas *full-tang*, ligera curva trasera y 3 remaches, sin guarda ni pomo ornamental): `0.000 m → 0.130 m` (`0.130 m` de largo, grosor lateral `~0.018 m`, alineado directamente con el lomo recto)
  - Hoja rectangular clásica de carnicero (lomo recto con esquina superior redondeada, filo recto paralelo con 1 pequeña mella, escotadura curva limpia hacia el mango): `0.130 m → 0.320 m` (`0.190 m` de largo × **`0.095 m`** de ancho, grosor **`0.004 m`** en cuña simple hacia el filo)
  - Orificio circular de gancho: diámetro **`0.018 m`** en la esquina superior junto al lomo
- **Punto de agarre / Origen (`0, 0, 0`)**:
  - Origen del `.glb` en el centro del mango negro (sobre el remache central): **`y = 0.065 m`** medido desde la base del mango (`-0.065 m` a la base del mango, `+0.255 m` al borde superior de la hoja).
  - **En Godot (`BoneAttachment3D`)**: alinear `+Y` a lo largo del lomo recto con el filo mirando hacia delante (`+Z` / dirección de tajo).
- **Importación del icono en Godot 4**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
