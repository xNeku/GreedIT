# Arma: Machete Grande de Carnicero (Formato Guerrero) — Guía técnica para Claude / Blender / Godot 4

Carpeta autocontenida (`art_upgrade/reference/armas/carnicero_guerrero/`) con la lámina ortográfica y el icono pixel art 48×48 de un **gran machete / cuchilla de carnicero clásico rectangular en formato sobredimensionado de guerrero**, con **mango negro normal largo** de espiga completa (*full-tang*, 4 remaches, sin guarda).

## Contenido de la carpeta

1. **[carnicero_guerrero_ref_sheet.png](carnicero_guerrero_ref_sheet.png)** (`1400×920`, fondo gris liso `#808080`):
   - **Vista frontal**, **Vista lateral** (grosor real) y **Sección mango/hoja**, a escala 1:1 (`810 px = 1.00 m`), sin sombras ni perspectiva.
   - **5 colores planos exactos** de `palette.png`:
     - `#22201e` — Mango negro liso largo (cachas negras normales) y lomo ennegrecido
     - `#4a4540` — Hierro forjado oscuro (gran plancha rectangular de tajador)
     - `#736b61` — Filo recto mellado (con 2 muescas de golpear hueso)
     - `#5c321d` — Óxido / manchas oscuras en el filo delantero y cuerpo
     - `#a07c3b` — 4 remaches rasos de latón envejecido en el mango
2. **[icon_carnicero_guerrero_48x48.png](icon_carnicero_guerrero_48x48.png)**:
   - Icono **48×48 px** pixel art nativo, fondo transparente (`alpha = 0`, incluido el orificio grande de gancho), contorno oscuro exacto de **1 px** (`#090807`).
3. **Bonus compatibilidad `A2`**: `icon_carnicero_guerrero_16x16.png` y `icon_carnicero_guerrero_16x16_x3_48x48.png`.
4. **[weapon_meta.json](weapon_meta.json)**: medidas en metros y punto de agarre en JSON.

---

## Medidas exactas para el modelo 3D (Blender → Godot `.glb`)

- **Largo total (`+Y`)**: **`0.840 m`**
  - Mango negro normal largo de mano y media (cachas negras lisas *full-tang*, ligera curva trasera y 4 remaches, sin guarda): `0.000 m → 0.240 m` (`0.240 m` de largo, grosor lateral `~0.032 m`, alineado directamente con el lomo recto)
  - Gran hoja rectangular de carnicero (lomo recto largo con esquina superior redondeada, filo recto paralelo con 2 mellas profundas, escotadura curva limpia hacia el mango): `0.240 m → 0.840 m` (`0.600 m` de largo × **`0.220 m`** de ancho, grosor **`0.009 m`** en cuña pesada)
  - Orificio circular grande de gancho: diámetro **`0.044 m`** en la esquina superior junto al lomo
- **Punto de agarre / Origen (`0, 0, 0`)**:
  - Origen del `.glb` en la zona superior del mango negro (mano principal): **`y = 0.155 m`** medido desde la base del mango (`-0.155 m` a la base del mango, `+0.685 m` al borde superior de la hoja).
  - **En Godot (`BoneAttachment3D`)**: alinear `+Y` a lo largo del lomo recto con el filo mellado mirando hacia el frente del tajo (`+Z`), ideal para animaciones de *cleave* pesado a una o dos manos.
- **Importación del icono en Godot 4**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
