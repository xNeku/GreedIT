# Arma: Espadón Grande Cutre — Guía técnica para Claude / Blender / Godot 4

Carpeta autocontenida (`art_upgrade/reference/armas/espadon_cutre/`) con la lámina ortográfica y el icono pixel art 48×48 de un **espadón grande cutre a dos manos** (plancha ancha de hierro oxidado con mellas profundas y punta despuntada, guarda doblada y remendada con latón sucio, mango largo con cuero roto y espiga expuesta, pomo tosco martillado).

## Contenido de la carpeta

1. **[espadon_cutre_ref_sheet.png](espadon_cutre_ref_sheet.png)** (`1400×920`, fondo gris liso `#808080`, 5 tonos planos, escala 1:1).
2. **[icon_espadon_cutre_48x48.png](icon_espadon_cutre_48x48.png)** (`48×48`, alpha transparente, contorno `1 px` `#090807`).
3. **Bonus `A2`**: `icon_espadon_cutre_16x16.png` y `icon_espadon_cutre_16x16_x3_48x48.png`.
4. **[weapon_meta.json](weapon_meta.json)**.

## Medidas exactas para el modelo 3D (Blender → Godot `.glb`)

- **Largo total (`+Y`)**: **`1.420 m`**
  - Pomo tosco de hierro/latón: `0.000 m → 0.050 m`
  - Empuñadura larga 2 manos (cuero raído + tramo de espiga expuesta + anilla de latón): `0.050 m → 0.340 m` (`0.290 m`)
  - Guarda de hierro doblada + parche de latón: `0.340 m → 0.380 m` (`0.040 m` alto × **`0.310 m`** ancho)
  - Gran hoja oxidada y mellada (4 mellas marcadas + punta despuntada): `0.380 m → 1.420 m` (`1.040 m` largo × `0.190 m` ancho máx. × `0.012 m` grosor)
- **Origen (`0, 0, 0`)**: mano principal en la zona superior del mango 2M a **`y = 0.250 m`** desde la base del pomo (`-0.250 m` al pomo, `+1.170 m` a la punta).
- **Importación icono Godot 4**: `Filter = Nearest`, `Mipmaps = Off`, `Compress = Lossless`.
