# Fantasy Races (Quaternius), versión gratis

Orco, orca, elfo y elfa para los bichos de prueba (`src/enemies/bodies/`). Mismo esqueleto que el resto de
personajes de Quaternius: al importar se les pone `assets/models/retarget/ual_bone_map.tres` y les valen todas las
animaciones del juego.

- **Licencia: Quaternius Asset License (QAL) v1.0**, NO es CC0 (ver `License_Standard.txt`). Se pueden usar y
  modificar en el juego (también comercial, sin atribución), pero no se pueden revender ni repartir como pack de
  assets sueltos.
- Los `.glb` están **aligerados** con `tools/slim_glb.py`: solo la textura de color, reducida a 512 px (el material
  del juego no usa relieve ni brillo). Para rehacerlos desde el zip original:
  `python3 tools/slim_glb.py "<zip>/Exports/GLB (Godot-Unreal)/Orc_Male.glb" "Orc_Male.glb" --size 512`
- `Textures/`: las otras dos variantes de color de cada raza (512 px). Se usan con un material de piel
  (`src/enemies/bodies/<raza>_skin.tres`).
