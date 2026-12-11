# Efectos visuales (VFX)

- `binbun/`: packs gratis de **BinbunVFX Vol. 2** (Binbun3D, https://bun3d.com), licencia **CC0** (sin atribución
  obligatoria; se agradece mencionarle). Hechos para Godot: cada efecto es una escena con su `AnimationPlayer`
  ("main") y un script `VFXControllerBB` (`play()`, `stop()`, colores y emisión en el inspector).
  - `ElementalMagicFX/effects/`: fuego al lanzar (`cast`), proyectil (`projectile`) y área en el suelo (`area`).
  - `ElectricFX/effects/`: bola de rayo (`ball`) e impacto de rayo (`zap`).
  - `StatusFX/effects/`: estado "congelado" (`status/vfx_status_shatter.tscn`, se pone como hijo del personaje) y su
    material para el cuerpo (`overlay/shatter_overlay.tres`, va en `material_overlay` de sus mallas).
  - `shared/`: scripts comunes y escenas de demo.
  Están **de prueba**: el dueño decide cuáles se usan. Su luz (OmniLight) sale el doble de fuerte que la nuestra
  (ver `DayNightCycle.light_scale`): al usarlos, bajarla a la mitad.

- `rayo/`: la magia de rayo, de Gemini (lote 7 del arte v2, `art_upgrade/RAYO.md`): dibujos en 5 grises sobre transparente,
  en su rejilla (tramos de rayo 128x24 en 4 filas, rayo del cielo 4x 48x192, calcos del suelo, auras 4x 48x84...). Los
  colorea el juego (`src/magic/fx/shaders/magic_sprite.gdshader`). Los originales de Gemini están en `art_upgrade/incoming/`.
