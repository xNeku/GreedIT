# Arma: Rifle de Caza Cutre — Guía técnica para Claude / Blender / Godot 4

Carpeta autocontenida (`art_upgrade/reference/armas/rifle_caza_cutre/`) con la lámina ortográfica (vista lateral y superior) y el icono pixel art 48×48 de un **rifle / mosquete de caza cutre** (cañón oxidado de hierro viejo, culata tosca agrietada, llave y martillo rústicos, 3 abrazaderas chapuceras de latón).

## Contenido de la carpeta

1. **[rifle_caza_cutre_ref_sheet.png](rifle_caza_cutre_ref_sheet.png)** (`1400×920`, fondo gris liso `#808080`, 5 tonos planos, escala 1:1).
2. **[icon_rifle_caza_cutre_48x48.png](icon_rifle_caza_cutre_48x48.png)** (`48×48`, alpha transparente, contorno `1 px` `#090807`).
3. **Bonus `A2`**: `icon_rifle_caza_cutre_16x16.png` y `icon_rifle_caza_cutre_16x16_x3_48x48.png`.
4. **[weapon_meta.json](weapon_meta.json)**.

## Medidas exactas para el modelo 3D (Blender → Godot `.glb`)

- **Largo total (`+Z` hacia la boca del cañón)**: **`1.120 m`**
  - Culata de madera tosca con cantonera de hierro: `0.000 m → 0.420 m` (alto cantonera `0.115 m`, abrazo chapucero de latón en el cuello agrietado)
  - Cañón de hierro viejo oxidado + llave lateral + martillo + mira delantera: `0.420 m → 1.120 m` (`0.700 m` largo, `Ø 0.022 m`), sujeto al guardamanos con 2 abrazaderas torcidas de latón
- **Origen (`0, 0, 0`)**: empuñadura tras el gatillo a **`0.310 m`** desde la cantonera (`-0.310 m` atrás a la cantonera, `+0.810 m` hacia delante hasta la boca del cañón — añadir un nodo `Marker3D` `Muzzle` en `z = +0.810 m` para el fogonazo/proyectil).
- **Importación icono Godot 4**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
