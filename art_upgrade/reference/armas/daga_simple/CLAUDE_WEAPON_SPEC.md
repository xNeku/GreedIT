# Arma: Daga Simple — Guía técnica para Claude / Blender / Godot 4

Carpeta autocontenida (`art_upgrade/reference/armas/`) con la lámina ortográfica para modelado 3D low-poly y los iconos pixel art listos para inventario/HUD.

## Contenido de la carpeta

1. **[daga_simple_ref_sheet.png](daga_simple_ref_sheet.png)** (`1400×920`, fondo gris liso `#808080`):
   - **Vista frontal**, **Vista lateral** (grosor real) y **Vista superior de la guarda**, todas a la misma escala 1:1 (`1800 px = 1.00 m`), sin sombras ni perspectiva.
   - **5 colores planos exactos** de `palette.png`:
     - `#22201e` — Hierro ennegrecido (acanaladura / núcleo oscuro)
     - `#4a4540` — Hierro forjado (cuerpo principal de la hoja)
     - `#736b61` — Filo bruñido (bisel exterior)
     - `#5c321d` — Óxido (manchas cerca del recazo y mitad de hoja) / cuero oscuro del mango
     - `#a07c3b` — Latón envejecido (guarda cruzada, anillos y pomo)
2. **[icon_daga_simple_48x48.png](icon_daga_simple_48x48.png)**:
   - Icono **48×48 px** pixel art nativo, fondo transparente (`alpha = 0`), contorno oscuro exacto de **1 px** (`#090807`), luz desde arriba-izquierda, coherente 1:1 con la lámina de referencia.
3. **Bonus compatibilidad `A2`**:
   - `icon_daga_simple_16x16.png` y `icon_daga_simple_16x16_x3_48x48.png` (versión chunky 16×16 escalada ×3 a 48×48 por si Claude quiere compararla con los iconos originales del `style_board.png`).
4. **[weapon_meta.json](weapon_meta.json)**: medidas exactas en metros y punto de agarre legible por script.

---

## Medidas exactas para el modelo 3D (Blender → Godot `.glb`)

- **Largo total (`+Y`)**: **`0.380 m`**
  - Pomo de latón: `0.000 m → 0.020 m` (ancho `0.026 m`, grosor `0.022 m`)
  - Empuñadura de cuero: `0.020 m → 0.110 m` (`0.090 m` de largo, sección ovalada `0.019 m × 0.015 m`)
  - Guarda cruzada de latón: `0.110 m → 0.130 m` (`0.020 m` de alto, ancho `0.095 m`, grosor `0.024 m`)
  - Hoja de doble filo: `0.130 m → 0.380 m` (`0.250 m` de largo, ancho máx. `0.048 m`, grosor máx. `0.006 m` en la base afinándose a `0.001 m` en la punta, sección en rombo con acanaladura central)
- **Punto de agarre / Origen (`0, 0, 0`)**:
  - Situar el origen del `.glb` en el centro exacto de la empuñadura: **`y = 0.065 m`** medido desde la base del pomo (`-0.065 m` hacia el pomo, `+0.315 m` hacia la punta de la hoja).
  - En Godot (`BoneAttachment3D` en mano derecha): hoja apuntando hacia `+Y` (o al eje estándar de tus armas), filo paralelo al plano del golpe.
- **Importación del icono en Godot 4**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
