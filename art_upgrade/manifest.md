# Manifest de generación (arte v2)

Lo genera `tools/build_manifest.py` desde `tools/manifest_data.py`: **no lo edites a mano** (cambia los datos y vuelve a ejecutarlo). Los estados viven en `status.json`. Instrucciones para Gemini: `GEMINI.md`.

Rutas de las referencias: relativas a `art_upgrade/`, salvo las que empiezan por `assets/` (raíz del proyecto). Las de `incoming/` son resultados anteriores de Gemini (anclas y fotogramas clave).

**Estado:** pendiente 106 · generado 0 · aprobado 0 · repetir 0 · total 106

## Resumen

| Id | Archivo que deja Gemini en `incoming/` | Qué es | Lote | Estado |
|---|---|---|---|---|
| A1 | `hud_orb_socket_v2.png` | Marco de los orbes de vida y maná (ancla del HUD) | 0 | pendiente |
| A2 | `icon_dagger_v2.png` | Icono de la daga (ancla de iconos) | 0 | pendiente |
| A3 | `fx_star4_v2.png` | Destello de 4 puntas (ancla de partículas) | 0 | pendiente |
| A4 | `mob_brute_skin_v2.png` | Piel del Bruto: orco (ancla de bichos) | 0 | pendiente |
| H01 | `hud_gem_v2.png` | Gema del orbe (se tiñe roja o azul en el juego) | 1 | pendiente |
| H02 | `hud_gem_setting_v2.png` | Engarce de latón de la gema | 1 | pendiente |
| H03 | `hud_bar_frame_v2.png` | Marco de las barras de combo y estamina | 1 | pendiente |
| H04 | `hud_tube_frame_v2.png` | Tubo de la experiencia (vertical, a la izquierda de la pantalla) | 1 | pendiente |
| H05 | `hud_slot_v2.png` | Hueco de objeto (HUD, bolsa y equipo) | 1 | pendiente |
| H06 | `hud_box_frame_v2.png` | Caja de hierro (puente entre los orbes y cajas pequeñas) | 1 | pendiente |
| H07 | `hud_slot_glow_v2.png` | Brillo del borde del hueco (se tiñe con el color de la rareza) | 1 | pendiente |
| P01 | `fx_spark_v2.png` | Chispa alargada (sale volando del golpe) | 2 | pendiente |
| P02 | `fx_star6_v2.png` | Estallido de 6 puntas (muertes, carga completa) | 2 | pendiente |
| P03 | `fx_ring_v2.png` | Anillo de onda (golpes, bloqueos, teletransporte) | 2 | pendiente |
| P04 | `fx_smoke_v2.png` | Humo y polvo (4 variantes) | 2 | pendiente |
| P05 | `fx_shard_v2.png` | Esquirlas y piedras (4 variantes) | 2 | pendiente |
| P06 | `fx_drop_v2.png` | Gota (sangrado, líquidos) | 2 | pendiente |
| P07 | `fx_glint_v2.png` | Destello pequeño en cruz (motas, brillos del botín) | 2 | pendiente |
| P08 | `fx_glow_v2.png` | Bola de luz (núcleos de proyectiles, almas, ascuas) | 2 | pendiente |
| P09 | `fx_slash_v2.png` | Tajo en media luna (golpes de espada) | 2 | pendiente |
| P10 | `fx_rune_v2.png` | Círculo de runas (zonas en el suelo, marca encima del enemigo) | 2 | pendiente |
| P11k | `fx_flame_key_v2.png` | Llama: fotograma clave | 2 | pendiente |
| P11 | `fx_flame_v2.png` | Llama en bucle (4 fotogramas) | 2 | pendiente |
| E01k | `fx_impact_key_v2.png` | Impacto de golpe: fotograma clave | 3 | pendiente |
| E02k | `fx_death_key_v2.png` | Muerte del enemigo (humo y almas): fotograma clave | 3 | pendiente |
| E03k | `fx_explosion_key_v2.png` | Explosión (bola de fuego, magias): fotograma clave | 3 | pendiente |
| E04k | `fx_dust_key_v2.png` | Polvo al caer y al esquivar: fotograma clave | 3 | pendiente |
| E01 | `fx_impact_v2.png` | Impacto de golpe (4 fotogramas) | 3 | pendiente |
| E02 | `fx_death_v2.png` | Muerte del enemigo (6 fotogramas) | 3 | pendiente |
| E03 | `fx_explosion_v2.png` | Explosión (6 fotogramas) | 3 | pendiente |
| E04 | `fx_dust_v2.png` | Polvo (4 fotogramas) | 3 | pendiente |
| E05 | `fx_ground_crack_v2.png` | Grieta en el suelo (golpes al suelo) | 3 | pendiente |
| E06 | `fx_ground_ring_v2.png` | Onda en el suelo (golpes de área, botín, subir de nivel) | 3 | pendiente |
| E07 | `fx_trail_v2.png` | Textura de la estela del arma | 3 | pendiente |
| E08 | `fx_loot_beam_v2.png` | Haz de luz del botín | 3 | pendiente |
| N01 | `dmg_digits_v2.png` | Números de daño (golpe normal y curación) | 4 | pendiente |
| N02 | `dmg_digits_crit_v2.png` | Números de daño de crítico (más grandes) | 4 | pendiente |
| D01 | `icon_daggers_v2.png` | Icono de las dagas gemelas | 5 | pendiente |
| D02 | `dagger_design_v2.png` | Lámina de diseño de la daga (para el modelo 3D) | 5 | pendiente |
| M01 | `mob_fatso_skin_v2.png` | Piel del Gordo: orca roja | 6 | pendiente |
| M02 | `mob_runner_skin_v2.png` | Piel del Corredor: elfa oscura | 6 | pendiente |
| M03 | `mob_shooter_skin_v2.png` | Piel del Tirador: elfo morado | 6 | pendiente |
| R00 | `rayo_concept_v2.png` | Concepto del rayo en el juego (decide color y aspecto) | 7 | pendiente |
| R01k | `fx_bolt_tile_key_v2.png` | Tramo de rayo: fotograma clave | 7 | pendiente |
| R01 | `fx_bolt_tile_v2.png` | Tramo de rayo: 4 variantes (rayos en cadena, del cielo, círculo y arco) | 7 | pendiente |
| R02 | `fx_arc_tile_v2.png` | Arco fino: 4 variantes (rebotes del arma, arcos por el cuerpo) | 7 | pendiente |
| R03k | `fx_strike_key_v2.png` | Rayo del cielo: fotograma clave | 7 | pendiente |
| R03 | `fx_strike_v2.png` | Rayo del cielo: 4 fotogramas (clic derecho) | 7 | pendiente |
| R04 | `fx_strike_mark_v2.png` | Marca del rayo en el suelo | 7 | pendiente |
| R05 | `fx_wang_sigil_v2.png` | Wang: círculo eléctrico en el suelo | 7 | pendiente |
| R06 | `fx_crackle_v2.png` | Chispazos: 12 variantes (aura, enemigos electrocutados, arma, mano) | 7 | pendiente |
| R07k | `fx_voltaje_key_v2.png` | Voltaje (barrido de rayos): fotograma clave | 7 | pendiente |
| R07 | `fx_voltaje_v2.png` | Voltaje: 4 fotogramas | 7 | pendiente |
| R08k | `fx_hand_orb_key_v2.png` | Bola de rayo en la mano: fotograma clave | 7 | pendiente |
| R08 | `fx_hand_orb_v2.png` | Bola de rayo en la mano: 4 fotogramas en bucle | 7 | pendiente |
| R09 | `fx_aura_lord_v2.png` | Aura de Lord of Thunder (bufo): 4 fotogramas en bucle | 7 | pendiente |
| R10 | `fx_aura_shocked_v2.png` | Enemigo electrocutado: 4 fotogramas en bucle | 7 | pendiente |
| R11 | `fx_zap_contact_v2.png` | Chispazo de contacto: 4 fotogramas (donde el rayo toca) | 7 | pendiente |
| R12 | `fx_trail_lightning_v2.png` | Estela del arma imbuida de rayo (Queen of Thunder) | 7 | pendiente |
| I01 | `icon_spell_lord_thunder_v2.png` | Icono: Lord of Thunder (bufo) | 7 | pendiente |
| I02 | `icon_spell_queen_thunder_v2.png` | Icono: Queen of Thunder (imbuir el arma) | 7 | pendiente |
| I03 | `icon_spell_chain_v2.png` | Icono: Cadena de rayos (clic izquierdo) | 7 | pendiente |
| I04 | `icon_spell_storm_v2.png` | Icono: Rayos del cielo (clic derecho) | 7 | pendiente |
| I05 | `icon_spell_wang_v2.png` | Icono: Wang (círculo eléctrico) | 7 | pendiente |
| I06 | `icon_spell_voltaje_v2.png` | Icono: Voltaje (barrido de rayos) | 7 | pendiente |
| F00 | `fuego_concept_v2.png` | Concepto de la magia de fuego en el juego (decide color y aspecto) | 8 | pendiente |
| F01k | `fx_flame_jet_key_v2.png` | Llamarada (clic izquierdo): fotograma clave | 8 | pendiente |
| F01 | `fx_flame_jet_v2.png` | Llamarada: 4 fotogramas en bucle | 8 | pendiente |
| F02k | `fx_fireball_key_v2.png` | Bola de fuego (clic derecho): fotograma clave | 8 | pendiente |
| F02 | `fx_fireball_v2.png` | Bola de fuego: 4 fotogramas en bucle | 8 | pendiente |
| F03 | `fx_eruption_v2.png` | Ascuas: llama que sale del suelo (4 fotogramas) | 8 | pendiente |
| F04 | `fx_scorch_v2.png` | Suelo quemado (ascuas, rastro de fuego, explosiones) | 8 | pendiente |
| F05 | `fx_furnace_v2.png` | Horno: círculo de calor en el suelo | 8 | pendiente |
| F06 | `fx_aura_fire_lord_v2.png` | Aura de Lord of Fire (bufo): 4 fotogramas en bucle | 8 | pendiente |
| F07 | `fx_aura_burning_v2.png` | Enemigo ardiendo (estado quemado): 4 fotogramas en bucle | 8 | pendiente |
| F08 | `fx_calcine_v2.png` | Calcinar: estallido (4 fotogramas) | 8 | pendiente |
| F09 | `fx_trail_fire_v2.png` | Estela del arma imbuida de fuego (Queen of Fire) | 8 | pendiente |
| F10 | `fx_embers_v2.png` | Ascuas y ceniza: 12 variantes | 8 | pendiente |
| F11k | `fx_hand_fire_key_v2.png` | Fuego en la mano: fotograma clave | 8 | pendiente |
| F11 | `fx_hand_fire_v2.png` | Fuego en la mano: 4 fotogramas en bucle | 8 | pendiente |
| FI01 | `icon_spell_fire_lord_v2.png` | Icono: Lord of Fire (bufo) | 8 | pendiente |
| FI02 | `icon_spell_fire_queen_v2.png` | Icono: Queen of Fire (imbuir el arma) | 8 | pendiente |
| FI03 | `icon_spell_flame_jet_v2.png` | Icono: Llamarada (clic izquierdo) | 8 | pendiente |
| FI04 | `icon_spell_fireball_v2.png` | Icono: Bola de fuego (clic derecho) | 8 | pendiente |
| FI05 | `icon_spell_embers_v2.png` | Icono: Ascuas (llamas del suelo) | 8 | pendiente |
| FI06 | `icon_spell_furnace_v2.png` | Icono: Horno (zona de calor) | 8 | pendiente |
| G00 | `hielo_concept_v2.png` | Concepto de la magia de hielo en el juego (decide color y aspecto) | 9 | pendiente |
| G01 | `fx_icicle_v2.png` | Estalactita (clic izquierdo e imbuición): 4 variantes | 9 | pendiente |
| G02 | `fx_ice_shatter_v2.png` | Hielo que se rompe: 4 fotogramas (impacto de la estalactita) | 9 | pendiente |
| G03k | `fx_ice_beam_key_v2.png` | Rayo de hielo: tramo, fotograma clave | 9 | pendiente |
| G03 | `fx_ice_beam_v2.png` | Rayo de hielo: 4 variantes del tramo | 9 | pendiente |
| G04 | `fx_ice_charge_v2.png` | Carga del rayo de hielo (en la mano): 4 fotogramas en bucle | 9 | pendiente |
| G05 | `fx_frost_v2.png` | Escarcha en el suelo (ventisca, zona lenta del salto) | 9 | pendiente |
| G06 | `fx_blizzard_v2.png` | Ventisca (clic derecho): remolino, 4 fotogramas en bucle | 9 | pendiente |
| G07 | `fx_snow_v2.png` | Copos, cristales y esquirlas: 12 variantes | 9 | pendiente |
| G08 | `fx_frozen_v2.png` | Enemigo congelado: bloque de hielo | 9 | pendiente |
| G09 | `fx_frozen_shatter_v2.png` | Bloque de hielo que estalla: 4 fotogramas | 9 | pendiente |
| G10 | `fx_aura_ice_lord_v2.png` | Aura de Ice Lord (bufo): 4 fotogramas en bucle | 9 | pendiente |
| G11 | `fx_trail_ice_v2.png` | Estela de hielo (arma imbuida y deslizamiento) | 9 | pendiente |
| G12 | `fx_ice_surface_v2.png` | Superficie de hielo (súbditos de hielo y congelados) | 9 | pendiente |
| GI01 | `icon_spell_ice_lord_v2.png` | Icono: Ice Lord (bufo) | 9 | pendiente |
| GI02 | `icon_spell_ice_queen_v2.png` | Icono: Ice Queen (imbuir el arma) | 9 | pendiente |
| GI03 | `icon_spell_icicles_v2.png` | Icono: Estalactitas (clic izquierdo) | 9 | pendiente |
| GI04 | `icon_spell_blizzard_v2.png` | Icono: Ventisca (clic derecho) | 9 | pendiente |
| GI05 | `icon_spell_ice_minds_v2.png` | Icono: Mentes de hielo (súbditos) | 9 | pendiente |
| GI06 | `icon_spell_ice_beam_v2.png` | Icono: Rayo de hielo (cargado) | 9 | pendiente |

## Cómo se piden las imágenes (límites del modelo)

- **Lienzo grande y píxeles gordos**: cada prompt dice la rejilla del dibujo (p. ej. 32x32) y el tamaño de cada bloque; el postproceso lo reduce al tamaño exacto. Nunca se pide el tamaño final.
- **Fondo plano magenta `#FF00FF`** en todo lo que lleva transparencia: se quita con llave de color.
- **Partículas = sprites sueltos en 5 grises** (`#323232 #646464 #969696 #c8c8c8 #fafafa`): el shader de partículas los recolorea con la rampa de cada efecto (fuego, rayo, oro, veneno...). Un dibujo, todos los colores; el movimiento lo siguen haciendo las CPUParticles3D.
- **Efectos grandes = fotograma clave primero** y luego la tira (2x2 o 3x2) con el clave adjunto: así los fotogramas salen coherentes.
- **Calcos de suelo** (grietas, ondas, runas) vistos desde arriba: el juego los tumba en el suelo.
- **Estelas y fantasmas** siguen siendo código; solo se pide una textura de trazo.
- **Bichos**: se repinta la textura de cada modelo 3D (Fantasy Races) sin mover las islas del UV.

## Lote 0: anclas de estilo (primero; el resto las usa de referencia)

### A1 · `hud_orb_socket_v2.png` · Marco de los orbes de vida y maná (ancla del HUD) (ANCLA)

- **Estado:** pendiente
- **Original:** `assets/ui/kit/orb_socket.png`
- **Va a:** `assets_v2/ui/kit/orb_socket.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 96x96 píxeles a bloques de 10
- **Postproceso:** 96x96, modo `ui`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/screens/ui/hud_console_crop.png`, `reference/upscaled/orb_socket_x8.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw the round iron socket that frames a health/mana orb in the HUD: a thick circular ring of riveted, blackened iron (outer radius 46 art pixels, the ring about 10 art pixels wide) with a thin brass lip on the inside edge, eight round rivets evenly spaced around it, small forged details or engraved notches between the rivets and a little rust. The inside of the ring (a circle of radius 34 art pixels in the exact center) is EMPTY and filled with the magenta background, because the liquid of the orb is drawn there by the game. At the very top of the ring leave a small flat seat (about 13 art pixels wide) where a gem is mounted later. Pixel art drawn on an exact 96x96 art-pixel grid and shown enlarged: every art pixel is one solid square block of 10x10 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; iron ramp #151413 #22201e #33302c #4a4540 #6c655c; rust #24140e #3d2215 #5c321d #7d4527; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66; dark inset #060605 #0a0909 #0e0d0c #131110. Shade with these 5-tone ramps from dark to light and use a 2x2 checkerboard dither between two neighbouring tones on larger areas. Light comes from the top-left: bright bevel on top-left edges, darker bottom-right edges. A 1-art-pixel #090807 outline around the outer silhouette. Rust appears as a few small patches, mostly in recessed areas. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Keep the identity of the attached current HUD (style board and enlarged original), but make it richer and more hand-crafted.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Mismo hierro, óxido, latón y luz que el ancla del HUD
- [ ] El agujero del centro es un círculo de 68 px de diámetro (radio 34) centrado: el líquido del orbe encaja sin huecos ni solapes
- [ ] El aro cabe en 96x96 (radio exterior ≤ 46)
- [ ] Se lee como hierro forjado, no como plástico ni piedra

### A2 · `icon_dagger_v2.png` · Icono de la daga (ancla de iconos) (ANCLA)

- **Estado:** pendiente
- **Original:** `assets/ui/icons/dagger.png`
- **Va a:** `assets_v2/ui/icons/dagger.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56 (el juego lo pone a 48x48, x3)
- **Postproceso:** 48x48, modo `icon`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/upscaled/fireball_x16.png`, `reference/upscaled/shield_round_x16.png`, `reference/upscaled/dagger_x16.png`, `reference/upscaled/t_agilidad_dagger_x48.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw an inventory icon of a single steel dagger: a short double-edged blade with a central fuller line, a small brass crossguard, a wrapped dark leather grip and a round brass pommel. The dagger lies diagonally from bottom-left (pommel) to top-right (blade tip), centered, using about 14 of the 16 art pixels in each direction. Crisp highlight along the upper edge of the blade, the lower edge one tone darker. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; steel #1a1918 #2d2a27 #4a4540 #736b61 #aaa194 plus the highlight #d5e6f4; leather/wood #1e120a #3a2414 #5b3a20 #81572f #ad8150; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66. 5-tone ramps, light from the top-left, a 1-art-pixel #090807 outline around the whole silhouette, no anti-aliasing against the background. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Same family as the attached item icons (fireball, shield): same outline, same 5-tone shading, same chunky pixel size; much cleaner and more readable than the attached current dagger icon (a blurry 3D render).
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] 16x16 exactos (x3 = 48x48), en diagonal abajo-izquierda → arriba-derecha
- [ ] Se reconoce como daga a 48x48 en el hueco de la bolsa
- [ ] Contorno #090807 de 1 px alrededor
- [ ] ≤ 14 colores, todos de la paleta

### A3 · `fx_star4_v2.png` · Destello de 4 puntas (ancla de partículas) (ANCLA)

- **Estado:** pendiente
- **Original:** `forma STAR de src/combat/fx/shaders/fx_sprite_*.gdshader (hit_spark, hit_crit, charge_full, block_spark…)`
- **Va a:** `assets_v2/fx/fx_star4.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 32x32 píxeles a bloques de 28
- **Postproceso:** 32x32, modo `index`
- **Por qué así:** Sprite suelto: lo ponen las CPUParticles3D que ya existen (cuadrado que mira a la cámara) con el color de su rampa; un dibujo sirve para dorado, azul, rojo… y el tramado queda igual que ahora.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `reference/fx/sword_2.2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a single four-pointed impact flash (a sharp sparkle star), used as the core flash when a weapon hits. Four long thin rays (up, down, left, right) tapering to one-pixel tips, the vertical and horizontal rays about 30 art pixels from tip to tip, a small diamond-shaped white-hot core, and short secondary rays on the diagonals only 4-6 art pixels long. Perfectly symmetric. Pixel art drawn on an exact 32x32 art-pixel grid and shown enlarged: every art pixel is one solid square block of 28x28 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Simétrica en los 4 ejes
- [ ] Las puntas acaban en 1 px
- [ ] El centro es #fafafa y los extremos #323232

### A4 · `mob_brute_skin_v2.png` · Piel del Bruto: orco (ancla de bichos) (ANCLA)

- **Estado:** pendiente
- **Original:** `assets/models/quaternius/Fantasy Races[Standard]/Orc_Male_T_Orc_Male_BaseColor_1.png`
- **Va a:** `assets_v2/models/quaternius/Fantasy Races[Standard]/Textures/brute_skin_v2.png`
- **Pedir:** lienzo 1:1 (1024x1024), repintando la plantilla adjunta (misma composición)
- **Postproceso:** 512x512, modo `skin`
- **Por qué así:** Opción A de STYLE.md §8 (elegida): se repinta la textura del modelo 3D y le valen todas las animaciones; los bichos siguen siendo 3D.
- **Adjuntar:** `reference/templates/brute_skin_template.png`, `reference/screens/mobs/mobs_closeup.png`, `reference/style_board.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Repaint the attached template texture as the skin of a BRUTE, a hulking orc raider: keep the green orc skin of the template but give it darker green shadows and lighter highlights on the muscles, a few pale scars, crude red war paint (a stripe across the eyes and a hand print on the chest), dark leather bracers on the forearms, a wide studded leather belt, ragged brown fur-trimmed trousers over the legs and wrapped leather boots. This image is a UV texture atlas: it is wrapped onto a 3D character model, so EVERY island (head, torso, arms, hands, legs, feet) must stay in exactly the same place, size and outline as in the attached template. Do not move, rotate, resize or redraw the layout; only repaint the surface inside each island. The dark empty gaps between islands stay dark. Keep the face features (eyes, nose, mouth, ears) exactly where they are in the template. Paint it like a hand-made low-resolution game texture: large flat areas of color, 4-5 tones per material, simple bold shapes, crisp edges between materials (skin, cloth, leather, metal), no photographic detail, no fine noise, no lettering. It is seen about 60 pixels tall in the game, so details must be big. Clothing is painted ON the body (there is no separate cloth mesh): cover the template's plain underwear areas with the outfit described. Output: the full square texture, same framing as the template, no background, no text, no labels, no watermark.
```

**Criterios de aceptación:**

- [ ] Las islas (cara, torso, brazos, manos, piernas) están donde en la plantilla (se comprueba superponiendo las dos al 50 %)
- [ ] Puesta en el modelo no hay costuras raras en hombros, cuello ni cintura (captura en el juego)
- [ ] A ~60 px de alto se distingue de los otros bichos y del héroe
- [ ] Colores planos de pocos tonos (al reducir a 32 colores no se pierde nada importante)

## Lote 1: HUD

### H01 · `hud_gem_v2.png` · Gema del orbe (se tiñe roja o azul en el juego)

- **Estado:** pendiente
- **Original:** `assets/ui/kit/gem.png`
- **Va a:** `assets_v2/ui/kit/gem.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 11x11 píxeles a bloques de 80
- **Postproceso:** 11x11, modo `ui`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/screens/ui/hud_console_crop.png`, `incoming/hud_orb_socket_v2.png`, `reference/upscaled/gem_x69.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a small cut gemstone in a diamond (rhombus) shape, faceted, seen from the front. Draw it in NEUTRAL GREYS ONLY (#707070 #a8a8a8 #e0e0e0 #ffffff plus the #090807 outline), because the game tints it red or blue: this is the only HUD piece that ignores the iron palette. Pixel art drawn on an exact 11x11 art-pixel grid and shown enlarged: every art pixel is one solid square block of 80x80 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; iron ramp #151413 #22201e #33302c #4a4540 #6c655c; rust #24140e #3d2215 #5c321d #7d4527; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66; dark inset #060605 #0a0909 #0e0d0c #131110. Shade with these 5-tone ramps from dark to light and use a 2x2 checkerboard dither between two neighbouring tones on larger areas. Light comes from the top-left: bright bevel on top-left edges, darker bottom-right edges. A 1-art-pixel #090807 outline around the outer silhouette. Rust appears as a few small patches, mostly in recessed areas. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the attached style board and the attached approved HUD anchor exactly (same iron, same rust, same rivets, same lighting).
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Mismo hierro, óxido, latón y luz que el ancla del HUD
- [ ] Gris neutro (al teñirlo de rojo o azul queda bien)
- [ ] Rombo de 11x11 con contorno

### H02 · `hud_gem_setting_v2.png` · Engarce de latón de la gema

- **Estado:** pendiente
- **Original:** `assets/ui/kit/gem_setting.png`
- **Va a:** `assets_v2/ui/kit/gem_setting.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 15x15 píxeles a bloques de 64
- **Postproceso:** 15x15, modo `ui`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/screens/ui/hud_console_crop.png`, `incoming/hud_orb_socket_v2.png`, `reference/upscaled/gem_setting_x51.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a small brass claw setting that holds a diamond-shaped gem on top of the orb frame: a brass rhombus rim with four tiny prongs, the center (a 9x9 diamond) left empty in magenta for the gem. Pixel art drawn on an exact 15x15 art-pixel grid and shown enlarged: every art pixel is one solid square block of 64x64 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; iron ramp #151413 #22201e #33302c #4a4540 #6c655c; rust #24140e #3d2215 #5c321d #7d4527; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66; dark inset #060605 #0a0909 #0e0d0c #131110. Shade with these 5-tone ramps from dark to light and use a 2x2 checkerboard dither between two neighbouring tones on larger areas. Light comes from the top-left: bright bevel on top-left edges, darker bottom-right edges. A 1-art-pixel #090807 outline around the outer silhouette. Rust appears as a few small patches, mostly in recessed areas. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the attached style board and the attached approved HUD anchor exactly (same iron, same rust, same rivets, same lighting).
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Mismo hierro, óxido, latón y luz que el ancla del HUD
- [ ] El hueco de la gema (rombo de 9x9) queda vacío y centrado

### H03 · `hud_bar_frame_v2.png` · Marco de las barras de combo y estamina

- **Estado:** pendiente
- **Original:** `assets/ui/kit/bar_frame.png`
- **Va a:** `assets_v2/ui/kit/bar_frame.png`
- **Pedir:** lienzo 16:9 (1344x768); dibujo de 32x14 píxeles a bloques de 28
- **Postproceso:** 32x14, modo `ui`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/screens/ui/hud_console_crop.png`, `incoming/hud_orb_socket_v2.png`, `reference/upscaled/bar_frame_x24.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a short horizontal iron frame for a resource bar: an iron rim 2-3 art pixels thick with a riveted end cap on the left and on the right (each cap 8 art pixels wide), and a dark recessed channel inside (rows 5 to 8, columns 8 to 23) where the liquid of the bar is drawn by the game: that inner channel must be flat #0a0909 dark inset, no details. The middle part must be plain and repeatable because it is stretched. Pixel art drawn on an exact 32x14 art-pixel grid and shown enlarged: every art pixel is one solid square block of 28x28 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; iron ramp #151413 #22201e #33302c #4a4540 #6c655c; rust #24140e #3d2215 #5c321d #7d4527; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66; dark inset #060605 #0a0909 #0e0d0c #131110. Shade with these 5-tone ramps from dark to light and use a 2x2 checkerboard dither between two neighbouring tones on larger areas. Light comes from the top-left: bright bevel on top-left edges, darker bottom-right edges. A 1-art-pixel #090807 outline around the outer silhouette. Rust appears as a few small patches, mostly in recessed areas. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the attached style board and the attached approved HUD anchor exactly (same iron, same rust, same rivets, same lighting).
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Mismo hierro, óxido, latón y luz que el ancla del HUD
- [ ] El canal interior es liso y oscuro (el líquido de la barra se dibuja encima)
- [ ] Se puede estirar en 9 trozos con márgenes 8/5/8/5 px (las esquinas no se deforman y el centro y los lados se repiten sin cortes)

### H04 · `hud_tube_frame_v2.png` · Tubo de la experiencia (vertical, a la izquierda de la pantalla)

- **Estado:** pendiente
- **Original:** `assets/ui/kit/tube_frame.png`
- **Va a:** `assets_v2/ui/kit/tube_frame.png`
- **Pedir:** lienzo 9:16 (768x1344); dibujo de 20x64 píxeles a bloques de 20
- **Postproceso:** 20x64, modo `ui`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/screens/ui/hud_console_crop.png`, `incoming/hud_orb_socket_v2.png`, `reference/upscaled/tube_frame_x12.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a tall vertical glass-tube holder made of iron, like a reliquary or a spear shaft: two thin iron side rails (4 art pixels wide each) running top to bottom with small rivets, a forged cap at the top and at the bottom (the top 18 and bottom 18 art pixels) ending in a spear-like point, and the space between the rails (10 art pixels wide) EMPTY in magenta because the purple liquid is drawn there by the game. The middle section must be plain and repeatable because it is stretched vertically. Pixel art drawn on an exact 20x64 art-pixel grid and shown enlarged: every art pixel is one solid square block of 20x20 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; iron ramp #151413 #22201e #33302c #4a4540 #6c655c; rust #24140e #3d2215 #5c321d #7d4527; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66; dark inset #060605 #0a0909 #0e0d0c #131110. Shade with these 5-tone ramps from dark to light and use a 2x2 checkerboard dither between two neighbouring tones on larger areas. Light comes from the top-left: bright bevel on top-left edges, darker bottom-right edges. A 1-art-pixel #090807 outline around the outer silhouette. Rust appears as a few small patches, mostly in recessed areas. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the attached style board and the attached approved HUD anchor exactly (same iron, same rust, same rivets, same lighting).
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Mismo hierro, óxido, latón y luz que el ancla del HUD
- [ ] Entre los raíles queda hueco (10 px de ancho) para el líquido
- [ ] El tramo del medio se repite en vertical sin cortes
- [ ] Se puede estirar en 9 trozos con márgenes 0/18/0/18 px (las esquinas no se deforman y el centro y los lados se repiten sin cortes)

### H05 · `hud_slot_v2.png` · Hueco de objeto (HUD, bolsa y equipo)

- **Estado:** pendiente
- **Original:** `assets/ui/kit/slot.png`
- **Va a:** `assets_v2/ui/kit/slot.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 24x24 píxeles a bloques de 40
- **Postproceso:** 24x24, modo `ui`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/screens/ui/hud_console_crop.png`, `incoming/hud_orb_socket_v2.png`, `reference/upscaled/slot_x32.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a square item slot: a thin iron rim 3-4 art pixels wide with tiny corner rivets around a deep, dark recessed square (from art pixel 4 inward), darker at the top-left inner edge (inner shadow) and very slightly lighter at the bottom-right inner edge. The recess must be almost flat because item icons sit on it. Pixel art drawn on an exact 24x24 art-pixel grid and shown enlarged: every art pixel is one solid square block of 40x40 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; iron ramp #151413 #22201e #33302c #4a4540 #6c655c; rust #24140e #3d2215 #5c321d #7d4527; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66; dark inset #060605 #0a0909 #0e0d0c #131110. Shade with these 5-tone ramps from dark to light and use a 2x2 checkerboard dither between two neighbouring tones on larger areas. Light comes from the top-left: bright bevel on top-left edges, darker bottom-right edges. A 1-art-pixel #090807 outline around the outer silhouette. Rust appears as a few small patches, mostly in recessed areas. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the attached style board and the attached approved HUD anchor exactly (same iron, same rust, same rivets, same lighting).
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Mismo hierro, óxido, latón y luz que el ancla del HUD
- [ ] El hueco interior es oscuro y casi liso (los iconos se leen encima)
- [ ] Se puede estirar en 9 trozos con márgenes 6/6/6/6 px (las esquinas no se deforman y el centro y los lados se repiten sin cortes)

### H06 · `hud_box_frame_v2.png` · Caja de hierro (puente entre los orbes y cajas pequeñas)

- **Estado:** pendiente
- **Original:** `assets/ui/kit/box_frame.png`
- **Va a:** `assets_v2/ui/kit/box_frame.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 32x32 píxeles a bloques de 28
- **Postproceso:** 32x32, modo `ui`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/screens/ui/hud_console_crop.png`, `incoming/hud_orb_socket_v2.png`, `reference/upscaled/box_frame_x24.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a square riveted iron box frame: an iron border 6-8 art pixels thick with a rivet in each corner and a dark panel background inside (#100f0e/#151312 with a subtle dither). This frame is stretched to make the bridge between the two orbs, so the edges between the corners must be plain and repeatable. Pixel art drawn on an exact 32x32 art-pixel grid and shown enlarged: every art pixel is one solid square block of 28x28 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; iron ramp #151413 #22201e #33302c #4a4540 #6c655c; rust #24140e #3d2215 #5c321d #7d4527; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66; dark inset #060605 #0a0909 #0e0d0c #131110. Shade with these 5-tone ramps from dark to light and use a 2x2 checkerboard dither between two neighbouring tones on larger areas. Light comes from the top-left: bright bevel on top-left edges, darker bottom-right edges. A 1-art-pixel #090807 outline around the outer silhouette. Rust appears as a few small patches, mostly in recessed areas. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the attached style board and the attached approved HUD anchor exactly (same iron, same rust, same rivets, same lighting).
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Mismo hierro, óxido, latón y luz que el ancla del HUD
- [ ] Bordes repetibles en horizontal y vertical
- [ ] Se puede estirar en 9 trozos con márgenes 8/8/8/8 px (las esquinas no se deforman y el centro y los lados se repiten sin cortes)

### H07 · `hud_slot_glow_v2.png` · Brillo del borde del hueco (se tiñe con el color de la rareza)

- **Estado:** pendiente
- **Original:** `assets/ui/kit/slot_glow.png`
- **Va a:** `assets_v2/ui/kit/slot_glow.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 24x24 píxeles a bloques de 40
- **Postproceso:** 24x24, modo `ui`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/screens/ui/hud_console_crop.png`, `incoming/hud_orb_socket_v2.png`, `reference/upscaled/slot_glow_x32.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw only a square glowing rim for an item slot, 2 art pixels thick, in PURE WHITE and light grey (#ffffff, #d0d0d0) with small brighter corner sparks, everything else magenta: the game tints it with the rarity color (green, blue, purple, orange). This piece ignores the iron palette. Pixel art drawn on an exact 24x24 art-pixel grid and shown enlarged: every art pixel is one solid square block of 40x40 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; iron ramp #151413 #22201e #33302c #4a4540 #6c655c; rust #24140e #3d2215 #5c321d #7d4527; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66; dark inset #060605 #0a0909 #0e0d0c #131110. Shade with these 5-tone ramps from dark to light and use a 2x2 checkerboard dither between two neighbouring tones on larger areas. Light comes from the top-left: bright bevel on top-left edges, darker bottom-right edges. A 1-art-pixel #090807 outline around the outer silhouette. Rust appears as a few small patches, mostly in recessed areas. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the attached style board and the attached approved HUD anchor exactly (same iron, same rust, same rivets, same lighting).
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Mismo hierro, óxido, latón y luz que el ancla del HUD
- [ ] Solo blanco y gris claro (se tiñe)
- [ ] Mismo marco que el hueco H05 (encajan uno sobre otro)
- [ ] Se puede estirar en 9 trozos con márgenes 6/6/6/6 px (las esquinas no se deforman y el centro y los lados se repiten sin cortes)

## Lote 2: partículas (sprites sueltos en grises)

### P01 · `fx_spark_v2.png` · Chispa alargada (sale volando del golpe)

- **Estado:** pendiente
- **Original:** `forma de src/combat/fx/shaders/fx_streak*.gdshader (chispas de hit_spark, hit_crit, block_spark…)`
- **Va a:** `assets_v2/fx/fx_spark.png`
- **Pedir:** lienzo 9:16 (768x1344); dibujo de 8x32 píxeles a bloques de 40
- **Postproceso:** 8x32, modo `index`
- **Por qué así:** Sprite suelto en grises: lo usan las CPUParticles3D actuales (cuadrado que mira a la cámara) y el shader lo colorea con la rampa del efecto. Un dibujo vale para todos los colores; el movimiento sigue en Godot, que es más limpio que animarlo a mano. Se estira en la dirección de la velocidad.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a single elongated spark streak pointing straight UP: a bright white-hot head at the top (2-3 art pixels wide) and a tail that gets thinner and darker downward to a 1-pixel tip. Vertical and symmetric left to right. Pixel art drawn on an exact 8x32 art-pixel grid and shown enlarged: every art pixel is one solid square block of 40x40 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Apunta hacia arriba
- [ ] Cabeza clara arriba, cola fina y oscura abajo

### P02 · `fx_star6_v2.png` · Estallido de 6 puntas (muertes, carga completa)

- **Estado:** pendiente
- **Original:** `forma STAR con rays = 6 (hit_kill)`
- **Va a:** `assets_v2/fx/fx_star6.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 32x32 píxeles a bloques de 28
- **Postproceso:** 32x32, modo `index`
- **Por qué así:** Sprite suelto en grises: lo usan las CPUParticles3D actuales (cuadrado que mira a la cámara) y el shader lo colorea con la rampa del efecto. Un dibujo vale para todos los colores; el movimiento sigue en Godot, que es más limpio que animarlo a mano.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a six-pointed burst flash, like the attached four-pointed anchor but with six rays at 60 degrees (two of them vertical), the rays a bit shorter and thicker, the core a small white-hot hexagon. Pixel art drawn on an exact 32x32 art-pixel grid and shown enlarged: every art pixel is one solid square block of 28x28 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Seis rayos iguales a 60°
- [ ] Mismo grosor de línea que el ancla A3

### P03 · `fx_ring_v2.png` · Anillo de onda (golpes, bloqueos, teletransporte)

- **Estado:** pendiente
- **Original:** `forma RING`
- **Va a:** `assets_v2/fx/fx_ring.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 32x32 píxeles a bloques de 28
- **Postproceso:** 32x32, modo `index`
- **Por qué así:** Sprite suelto en grises: lo usan las CPUParticles3D actuales (cuadrado que mira a la cámara) y el shader lo colorea con la rampa del efecto. Un dibujo vale para todos los colores; el movimiento sigue en Godot, que es más limpio que animarlo a mano. Crece con la curva de escala de la partícula.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a thin circular shockwave ring, 2-3 art pixels thick, radius 14 art pixels, brighter on the top-left and slightly broken (two or three tiny gaps and a few loose pixels) so it feels energetic, not a perfect geometric circle. The inside is empty magenta. Pixel art drawn on an exact 32x32 art-pixel grid and shown enlarged: every art pixel is one solid square block of 28x28 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Hueco por dentro
- [ ] Grosor 2-3 px

### P04 · `fx_smoke_v2.png` · Humo y polvo (4 variantes)

- **Estado:** pendiente
- **Original:** `forma SMOKE (hit_kill, slam, polvo del jugador)`
- **Va a:** `assets_v2/fx/fx_smoke.png`
- **Pedir:** lienzo 1:1 (1024x1024); rejilla 2x2 de celdas de 32x32 píxeles a bloques de 14
- **Postproceso:** 128x32, modo `index`; rejilla 2x2 de 4 fotogramas de 32x32 → tira horizontal
- **Por qué así:** Sprite suelto en grises: lo usan las CPUParticles3D actuales (cuadrado que mira a la cámara) y el shader lo colorea con la rampa del efecto. Un dibujo vale para todos los colores; el movimiento sigue en Godot, que es más limpio que animarlo a mano. Cuatro variantes para que el humo no se vea repetido; cada partícula coge una al azar.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw FOUR different small puffs of smoke/dust, each a rounded cloud made of 3-5 overlapping round lumps, lit from the top-left (lighter top-left lumps, darker bottom-right). They are 4 variants of the same kind of puff (not an animation), placed in a 2x2 grid of equal 32x32 cells. 4 separate variants (not an animation) laid out as a 2-column x 2-row grid of equal cells, read left to right, top to bottom. Each cell is 32x32 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). Pixel art drawn on an exact 64x64 art-pixel grid and shown enlarged: every art pixel is one solid square block of 14x14 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Cuatro nubes distintas, del mismo estilo y tamaño parecido
- [ ] Bordes redondeados en escalera, sin suavizar
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### P05 · `fx_shard_v2.png` · Esquirlas y piedras (4 variantes)

- **Estado:** pendiente
- **Original:** `forma SHARD (hit_crit, slam, estados lento/vulnerable)`
- **Va a:** `assets_v2/fx/fx_shard.png`
- **Pedir:** lienzo 1:1 (1024x1024); rejilla 2x2 de celdas de 16x16 píxeles a bloques de 28
- **Postproceso:** 64x16, modo `index`; rejilla 2x2 de 4 fotogramas de 16x16 → tira horizontal
- **Por qué así:** Sprite suelto en grises: lo usan las CPUParticles3D actuales (cuadrado que mira a la cámara) y el shader lo colorea con la rampa del efecto. Un dibujo vale para todos los colores; el movimiento sigue en Godot, que es más limpio que animarlo a mano. Giran en el aire con angular_velocity.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw FOUR different small sharp shards (broken crystal / rock chips), each an irregular angular polygon with one bright facet and one darker facet, in a 2x2 grid of equal 16x16 cells. Variants, not an animation. 4 separate variants (not an animation) laid out as a 2-column x 2-row grid of equal cells, read left to right, top to bottom. Each cell is 16x16 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). Pixel art drawn on an exact 32x32 art-pixel grid and shown enlarged: every art pixel is one solid square block of 28x28 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Cuatro formas angulosas distintas
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### P06 · `fx_drop_v2.png` · Gota (sangrado, líquidos)

- **Estado:** pendiente
- **Original:** `forma DROP (estado sangrando)`
- **Va a:** `assets_v2/fx/fx_drop.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56
- **Postproceso:** 16x16, modo `index`
- **Por qué así:** Sprite suelto en grises: lo usan las CPUParticles3D actuales (cuadrado que mira a la cámara) y el shader lo colorea con la rampa del efecto. Un dibujo vale para todos los colores; el movimiento sigue en Godot, que es más limpio que animarlo a mano.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a single falling liquid drop: round at the bottom, pointed at the top, with a small bright highlight on the upper-left of the round part. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Punta arriba, redonda abajo

### P07 · `fx_glint_v2.png` · Destello pequeño en cruz (motas, brillos del botín)

- **Estado:** pendiente
- **Original:** `forma CROSS (teleport_burst, charge_full, motas de zonas)`
- **Va a:** `assets_v2/fx/fx_glint.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56
- **Postproceso:** 16x16, modo `index`
- **Por qué así:** Sprite suelto en grises: lo usan las CPUParticles3D actuales (cuadrado que mira a la cámara) y el shader lo colorea con la rampa del efecto. Un dibujo vale para todos los colores; el movimiento sigue en Godot, que es más limpio que animarlo a mano.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a tiny plus-shaped twinkle: a 1-pixel-thin vertical and horizontal line crossing at a 2x2 white-hot center, arms 6-7 art pixels long fading to the darkest grey at the tips. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Brazos de 1 px
- [ ] Centro de 2x2

### P08 · `fx_glow_v2.png` · Bola de luz (núcleos de proyectiles, almas, ascuas)

- **Estado:** pendiente
- **Original:** `forma GLOW (núcleos de bala, orbes, almas de hit_kill)`
- **Va a:** `assets_v2/fx/fx_glow.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56
- **Postproceso:** 16x16, modo `index`
- **Por qué así:** Sprite suelto en grises: lo usan las CPUParticles3D actuales (cuadrado que mira a la cámara) y el shader lo colorea con la rampa del efecto. Un dibujo vale para todos los colores; el movimiento sigue en Godot, que es más limpio que animarlo a mano.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a small round ball of light: a white-hot round core of about 6 art pixels across, surrounded by concentric dithered rings stepping down through the greys to the darkest at the edge (radius 7 art pixels). Round and symmetric. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Redonda y simétrica
- [ ] Anillos tramados, no degradado

### P09 · `fx_slash_v2.png` · Tajo en media luna (golpes de espada)

- **Estado:** pendiente
- **Original:** `forma SLASH`
- **Va a:** `assets_v2/fx/fx_slash.png`
- **Pedir:** lienzo 16:9 (1344x768); dibujo de 64x32 píxeles a bloques de 20
- **Postproceso:** 64x32, modo `index`
- **Por qué así:** Sprite suelto en grises: lo usan las CPUParticles3D actuales (cuadrado que mira a la cámara) y el shader lo colorea con la rampa del efecto. Un dibujo vale para todos los colores; el movimiento sigue en Godot, que es más limpio que animarlo a mano.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a single crescent-shaped sword slash arc, opening downward, like the trail of a blade swung from left to right: thick and white-hot in the middle of the arc (5-6 art pixels), tapering to sharp 1-pixel points at both ends, with a few broken pixels on the outer edge suggesting speed. Pixel art drawn on an exact 64x32 art-pixel grid and shown enlarged: every art pixel is one solid square block of 20x20 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Media luna simétrica, puntas de 1 px

### P10 · `fx_rune_v2.png` · Círculo de runas (zonas en el suelo, marca encima del enemigo)

- **Estado:** pendiente
- **Original:** `forma RUNE (zonas: lluvia de flechas, meditación, marca; estado marcado)`
- **Va a:** `assets_v2/fx/fx_rune.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 64x64 píxeles a bloques de 14
- **Postproceso:** 64x64, modo `index`
- **Por qué así:** Sprite suelto en grises: lo usan las CPUParticles3D actuales (cuadrado que mira a la cámara) y el shader lo colorea con la rampa del efecto. Un dibujo vale para todos los colores; el movimiento sigue en Godot, que es más limpio que animarlo a mano. Se usa plano en el suelo (zonas) y de cara (marca sobre el enemigo).
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a magic rune circle: an outer ring and an inner ring (2 art pixels thick each) with eight small angular runic glyphs between them, a simple six-pointed star inscribed in the inner ring, brightest on the rings. Seen from directly above, lying flat on the ground (top-down, perfectly circular / symmetric, no perspective): the game squashes it into the isometric view by itself. Pixel art drawn on an exact 64x64 art-pixel grid and shown enlarged: every art pixel is one solid square block of 14x14 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Ocho runas distintas y legibles a 64x64
- [ ] Simetría radial

### P11k · `fx_flame_key_v2.png` · Llama: fotograma clave

- **Estado:** pendiente
- **Original:** `shader fx_fire.gdshader (estado quemado, lanzallamas, proyectiles de fuego)`
- **Va a:** `assets_v2/fx/fx_flame_key.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 32x32 píxeles a bloques de 28
- **Postproceso:** 32x32, modo `index`
- **Por qué así:** Fotograma clave primero (los modelos de imagen no mantienen el estilo entre fotogramas si se piden a la vez).
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a single small flame, the key pose of a looping fire animation: a teardrop-shaped tongue of fire leaning slightly, with a white-hot base, two smaller side tongues and one loose ember above it. Pixel art drawn on an exact 32x32 art-pixel grid and shown enlarged: every art pixel is one solid square block of 28x28 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Forma de llama clara a 32x32

### P11 · `fx_flame_v2.png` · Llama en bucle (4 fotogramas)

- **Estado:** pendiente
- **Original:** `shader fx_fire.gdshader`
- **Va a:** `assets_v2/fx/fx_flame.png`
- **Pedir:** lienzo 1:1 (1024x1024); rejilla 2x2 de celdas de 32x32 píxeles a bloques de 14
- **Postproceso:** 128x32, modo `index`; rejilla 2x2 de 4 fotogramas de 32x32 → tira horizontal
- **Por qué así:** Tira en bucle: la llama dibujada a mano se mueve mejor que la fórmula; cada partícula de fuego la reproduce con su vida.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `incoming/fx_flame_key_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 4-frame LOOPING flame animation based on the attached keyframe: the flame flickers (tongues sway left and right, stretch and shrink, embers detach), frame 4 flows back smoothly into frame 1. A 4-frame animation laid out as a 2-column x 2-row grid of equal cells, read left to right, top to bottom. Each cell is 32x32 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). Pixel art drawn on an exact 64x64 art-pixel grid and shown enlarged: every art pixel is one solid square block of 14x14 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor. The attached keyframe is the brightest, biggest moment of this animation: reuse its exact shapes, pixel size and style, and build the other frames from it (growing in, then breaking apart and fading out by shrinking and getting darker).
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Hace bucle sin salto entre el 4 y el 1
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

## Lote 3: efectos grandes (tiras y calcos)

### E01k · `fx_impact_key_v2.png` · Impacto de golpe: fotograma clave

- **Estado:** pendiente
- **Original:** `hit_spark / hit_crit (estrella + chispas + anillo)`
- **Va a:** `assets_v2/fx/fx_impact_key.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 64x64 píxeles a bloques de 14
- **Postproceso:** 64x64, modo `index`
- **Por qué así:** Fotograma clave primero (la tira sale coherente si se dibuja a partir de él).
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw the single brightest moment of a melee weapon IMPACT: a jagged starburst of 6-8 sharp uneven spikes radiating from a white-hot core, with a broken shockwave ring around it and 4-6 loose sparks flying out. Pixel art drawn on an exact 64x64 art-pixel grid and shown enlarged: every art pixel is one solid square block of 14x14 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Se lee como un golpe seco y rápido

### E02k · `fx_death_key_v2.png` · Muerte del enemigo (humo y almas): fotograma clave

- **Estado:** pendiente
- **Original:** `hit_kill (humo, almas, chispas)`
- **Va a:** `assets_v2/fx/fx_death_key.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 64x64 píxeles a bloques de 14
- **Postproceso:** 64x64, modo `index`
- **Por qué así:** Fotograma clave primero (la tira sale coherente si se dibuja a partir de él).
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw the peak moment of an enemy DEATH burst: a round puff of dark smoke with a bright six-pointed flash in the center and three or four small wisp-like souls rising out of it. Pixel art drawn on an exact 64x64 art-pixel grid and shown enlarged: every art pixel is one solid square block of 14x14 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Se distingue de un golpe normal (más grande y con humo)

### E03k · `fx_explosion_key_v2.png` · Explosión (bola de fuego, magias): fotograma clave

- **Estado:** pendiente
- **Original:** `fireball_explosion.tscn, fire_area_explosion.tscn`
- **Va a:** `assets_v2/fx/fx_explosion_key.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 96x96 píxeles a bloques de 10
- **Postproceso:** 96x96, modo `index`
- **Por qué así:** Fotograma clave primero (la tira sale coherente si se dibuja a partir de él).
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw the peak moment of a magical EXPLOSION: a big round fireball blast with bulging lumpy edges, a white-hot center, a ring of debris and short flames shooting outward. Pixel art drawn on an exact 96x96 art-pixel grid and shown enlarged: every art pixel is one solid square block of 10x10 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Llena la celda en el pico sin cortarse

### E04k · `fx_dust_key_v2.png` · Polvo al caer y al esquivar: fotograma clave

- **Estado:** pendiente
- **Original:** `Dust (player_3d.tscn), launch_burst, slam`
- **Va a:** `assets_v2/fx/fx_dust_key.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 64x64 píxeles a bloques de 14
- **Postproceso:** 64x64, modo `index`
- **Por qué así:** Fotograma clave primero (la tira sale coherente si se dibuja a partir de él).
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw the peak moment of a DUST CLOUD kicked up when a character lands: a wide low cloud spreading sideways along the ground, lumpy top, flat bottom, a few pebbles flying. Pixel art drawn on an exact 64x64 art-pixel grid and shown enlarged: every art pixel is one solid square block of 14x14 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Ancho y bajo (pegado al suelo)

### E01 · `fx_impact_v2.png` · Impacto de golpe (4 fotogramas)

- **Estado:** pendiente
- **Original:** `hit_spark / hit_crit`
- **Va a:** `assets_v2/fx/fx_impact.png`
- **Pedir:** lienzo 1:1 (1024x1024); rejilla 2x2 de celdas de 64x64 píxeles a bloques de 7
- **Postproceso:** 256x64, modo `index`; rejilla 2x2 de 4 fotogramas de 64x64 → tira horizontal
- **Por qué así:** Tira de fotogramas: en los momentos grandes compensa una animación dibujada. Primero el fotograma clave y luego la tira con él de referencia; se reproduce sobre un cuadrado que mira a la cámara y se colorea con la rampa del efecto.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `incoming/fx_impact_key_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 4-frame IMPACT animation based on the attached keyframe: frame 1 a small bright core flash, frame 2 the full starburst (the keyframe), frame 3 the spikes breaking into sparks and the ring expanding, frame 4 only a few dim sparks and ring fragments. A 4-frame animation laid out as a 2-column x 2-row grid of equal cells, read left to right, top to bottom. Each cell is 64x64 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). Pixel art drawn on an exact 128x128 art-pixel grid and shown enlarged: every art pixel is one solid square block of 7x7 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor. The attached keyframe is the brightest, biggest moment of this animation: reuse its exact shapes, pixel size and style, and build the other frames from it (growing in, then breaking apart and fading out by shrinking and getting darker).
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] El fotograma del pico es igual que el clave aprobado
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### E02 · `fx_death_v2.png` · Muerte del enemigo (6 fotogramas)

- **Estado:** pendiente
- **Original:** `hit_kill`
- **Va a:** `assets_v2/fx/fx_death.png`
- **Pedir:** lienzo 3:2 (1536x1024); rejilla 3x2 de celdas de 64x64 píxeles a bloques de 7
- **Postproceso:** 384x64, modo `index`; rejilla 3x2 de 6 fotogramas de 64x64 → tira horizontal
- **Por qué así:** Tira de fotogramas: en los momentos grandes compensa una animación dibujada. Primero el fotograma clave y luego la tira con él de referencia; se reproduce sobre un cuadrado que mira a la cámara y se colorea con la rampa del efecto.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `incoming/fx_death_key_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 6-frame DEATH animation based on the attached keyframe: flash, smoke expands, smoke billows up and the souls rise, smoke breaks into small puffs, puffs fade, last frame only a couple of tiny wisps. A 6-frame animation laid out as a 3-column x 2-row grid of equal cells, read left to right, top to bottom. Each cell is 64x64 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). Pixel art drawn on an exact 192x128 art-pixel grid and shown enlarged: every art pixel is one solid square block of 7x7 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor. The attached keyframe is the brightest, biggest moment of this animation: reuse its exact shapes, pixel size and style, and build the other frames from it (growing in, then breaking apart and fading out by shrinking and getting darker).
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] El fotograma del pico es igual que el clave aprobado
- [ ] Los 6 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### E03 · `fx_explosion_v2.png` · Explosión (6 fotogramas)

- **Estado:** pendiente
- **Original:** `fireball_explosion.tscn`
- **Va a:** `assets_v2/fx/fx_explosion.png`
- **Pedir:** lienzo 3:2 (1536x1024); rejilla 3x2 de celdas de 96x96 píxeles a bloques de 5
- **Postproceso:** 576x96, modo `index`; rejilla 3x2 de 6 fotogramas de 96x96 → tira horizontal
- **Por qué así:** Tira de fotogramas: en los momentos grandes compensa una animación dibujada. Primero el fotograma clave y luego la tira con él de referencia; se reproduce sobre un cuadrado que mira a la cámara y se colorea con la rampa del efecto.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `incoming/fx_explosion_key_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 6-frame EXPLOSION animation based on the attached keyframe: tiny bright core, rapid swelling, full blast (the keyframe), blast breaking into lumps of smoke, smoke dissipating, a few last embers. A 6-frame animation laid out as a 3-column x 2-row grid of equal cells, read left to right, top to bottom. Each cell is 96x96 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). Pixel art drawn on an exact 288x192 art-pixel grid and shown enlarged: every art pixel is one solid square block of 5x5 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor. The attached keyframe is the brightest, biggest moment of this animation: reuse its exact shapes, pixel size and style, and build the other frames from it (growing in, then breaking apart and fading out by shrinking and getting darker).
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] El fotograma del pico es igual que el clave aprobado
- [ ] Los 6 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### E04 · `fx_dust_v2.png` · Polvo (4 fotogramas)

- **Estado:** pendiente
- **Original:** `Dust, launch_burst, slam`
- **Va a:** `assets_v2/fx/fx_dust.png`
- **Pedir:** lienzo 1:1 (1024x1024); rejilla 2x2 de celdas de 64x64 píxeles a bloques de 7
- **Postproceso:** 256x64, modo `index`; rejilla 2x2 de 4 fotogramas de 64x64 → tira horizontal
- **Por qué así:** Tira de fotogramas: en los momentos grandes compensa una animación dibujada. Primero el fotograma clave y luego la tira con él de referencia; se reproduce sobre un cuadrado que mira a la cámara y se colorea con la rampa del efecto.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `incoming/fx_dust_key_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 4-frame DUST animation based on the attached keyframe: a small burst at the feet, the wide low cloud (the keyframe), the cloud thinning and drifting outward, a few last specks. A 4-frame animation laid out as a 2-column x 2-row grid of equal cells, read left to right, top to bottom. Each cell is 64x64 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). Pixel art drawn on an exact 128x128 art-pixel grid and shown enlarged: every art pixel is one solid square block of 7x7 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor. The attached keyframe is the brightest, biggest moment of this animation: reuse its exact shapes, pixel size and style, and build the other frames from it (growing in, then breaking apart and fading out by shrinking and getting darker).
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] El fotograma del pico es igual que el clave aprobado
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### E05 · `fx_ground_crack_v2.png` · Grieta en el suelo (golpes al suelo)

- **Estado:** pendiente
- **Original:** `shader fx_crack.gdshader (slam.tscn)`
- **Va a:** `assets_v2/fx/fx_ground_crack.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 128x128 píxeles a bloques de 7
- **Postproceso:** 128x128, modo `index`
- **Por qué así:** Calco en el suelo: se pone plano y el juego lo inclina; los grises dicen cuándo aparece cada trozo, así la grieta crece desde el centro sin tener que dibujar fotogramas.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a ground CRACK pattern from a heavy impact: a small shattered crater in the center and 7-9 jagged crack lines radiating outward, branching once or twice, 1-2 art pixels thick. Use the greys as TIME, not as light: the center is #fafafa and every crack gets darker the farther it is from the center, down to #323232 at the tips (the game reveals the crack from bright to dark, so it grows outward). Seen from directly above, lying flat on the ground (top-down, perfectly circular / symmetric, no perspective): the game squashes it into the isometric view by itself. Pixel art drawn on an exact 128x128 art-pixel grid and shown enlarged: every art pixel is one solid square block of 7x7 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Del centro a las puntas va de claro a oscuro de forma continua
- [ ] Las grietas no tocan el borde

### E06 · `fx_ground_ring_v2.png` · Onda en el suelo (golpes de área, botín, subir de nivel)

- **Estado:** pendiente
- **Original:** `anillos planos de slam.tscn, loot_ring.gdshader, level_up_fx.tscn`
- **Va a:** `assets_v2/fx/fx_ground_ring.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 128x128 píxeles a bloques de 7
- **Postproceso:** 128x128, modo `index`
- **Por qué así:** Calco en el suelo: crece con la escala de la partícula.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a flat shockwave ring on the ground: a ring 3-4 art pixels thick at radius 58 art pixels, its leading outer edge white-hot and the inner edge breaking up into dust specks and small dashes toward the center, which is empty magenta. Seen from directly above, lying flat on the ground (top-down, perfectly circular / symmetric, no perspective): the game squashes it into the isometric view by itself. Pixel art drawn on an exact 128x128 art-pixel grid and shown enlarged: every art pixel is one solid square block of 7x7 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Círculo perfecto visto desde arriba
- [ ] Centro vacío

### E07 · `fx_trail_v2.png` · Textura de la estela del arma

- **Estado:** pendiente
- **Original:** `src/combat/fx/shaders/fx_trail.gdshader`
- **Va a:** `assets_v2/fx/fx_trail.png`
- **Pedir:** lienzo 21:9 (1536x658); dibujo de 128x16 píxeles a bloques de 11
- **Postproceso:** 128x16, modo `index`
- **Por qué así:** Las estelas se estiran con el movimiento, así que siguen siendo código; la textura solo les da trazo de mano.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a horizontal texture strip for a weapon swing trail: the RIGHT end is the newest part (white-hot, full height of 16 art pixels), and toward the LEFT it thins, darkens and breaks into separate streaks and loose pixels until it vanishes at the left end. The top edge (the blade tip side) is brighter than the bottom. Pixel art drawn on an exact 128x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 11x11 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Derecha clara y llena, izquierda rota y oscura
- [ ] Se lee bien estirada x4 en horizontal

### E08 · `fx_loot_beam_v2.png` · Haz de luz del botín

- **Estado:** pendiente
- **Original:** `src/loot/fx/loot_beam.gdshader`
- **Va a:** `assets_v2/fx/fx_loot_beam.png`
- **Pedir:** lienzo 9:16 (768x1344); dibujo de 16x128 píxeles a bloques de 10
- **Postproceso:** 16x128, modo `index`
- **Por qué así:** Textura sobre el haz actual (que se tiñe con el color de la rareza).
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a vertical pillar of light for dropped loot: bright and full at the BOTTOM (where it touches the ground, 14 art pixels wide) and narrowing and breaking into dashes and specks toward the top, a white-hot center line running up the middle. Pixel art drawn on an exact 16x128 art-pixel grid and shown enlarged: every art pixel is one solid square block of 10x10 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Abajo ancho y claro, arriba fino y roto

## Lote 4: números de daño

### N01 · `dmg_digits_v2.png` · Números de daño (golpe normal y curación)

- **Estado:** pendiente
- **Original:** `src/combat/damage_label_3d.tscn (fuente por defecto de Godot)`
- **Va a:** `assets_v2/ui/fonts/dmg_digits.png`
- **Pedir:** lienzo 1:1 (1024x1024); rejilla 4x3 de celdas de 12x16 píxeles a bloques de 21
- **Postproceso:** 144x16, modo `digits`; rejilla 4x3 de 12 fotogramas de 12x16 → tira horizontal
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/screens/ui/hud_console_crop.png`, `incoming/hud_orb_socket_v2.png`, `reference/fx/greatsword_3.4.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a set of 12 chunky pixel-art glyphs for floating damage numbers in this exact order: 0 1 2 3 4 5 6 7 8 9 ! +, laid out in a 4-column x 3-row grid of equal cells (first row 0 1 2 3, second 4 5 6 7, third 8 9 ! +). Each glyph is bold and heavy, filled with LIGHT GREYS (#ffffff on top, #e8e8e8 and #c8c8c8 toward the bottom, a 1-pixel #ffffff highlight on the top-left of each stroke) and surrounded by a thick DARK OUTLINE in #170d12, 2 art pixels wide all around, so it reads over green grass. The game tints the light part (white for normal hits, gold for critical hits, green for healing). All glyphs share the same height and baseline and the same stroke width, in the style of the attached HUD (dark-fantasy, slightly chiselled corners). Each cell is 12x16 art pixels (glyph about 9x13 including the outline, centered on the baseline). Pixel art drawn on an exact 48x48 art-pixel grid and shown enlarged: every art pixel is one solid square block of 21x21 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Los 12 signos en el orden pedido, misma altura y línea base
- [ ] Se leen a 1x sobre la hierba (captura de prueba en el juego)
- [ ] Contorno oscuro de 2 px cerrado

### N02 · `dmg_digits_crit_v2.png` · Números de daño de crítico (más grandes)

- **Estado:** pendiente
- **Original:** `src/combat/damage_label_3d.tscn (crítico: x1,4 y '!')`
- **Va a:** `assets_v2/ui/fonts/dmg_digits_crit.png`
- **Pedir:** lienzo 1:1 (1024x1024); rejilla 4x3 de celdas de 16x20 píxeles a bloques de 16
- **Postproceso:** 192x20, modo `digits`; rejilla 4x3 de 12 fotogramas de 16x20 → tira horizontal
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/screens/ui/hud_console_crop.png`, `incoming/dmg_digits_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a set of 12 chunky pixel-art glyphs for floating damage numbers in this exact order: 0 1 2 3 4 5 6 7 8 9 ! +, laid out in a 4-column x 3-row grid of equal cells (first row 0 1 2 3, second 4 5 6 7, third 8 9 ! +). Each glyph is bold and heavy, filled with LIGHT GREYS (#ffffff on top, #e8e8e8 and #c8c8c8 toward the bottom, a 1-pixel #ffffff highlight on the top-left of each stroke) and surrounded by a thick DARK OUTLINE in #170d12, 2 art pixels wide all around, so it reads over green grass. The game tints the light part (white for normal hits, gold for critical hits, green for healing). All glyphs share the same height and baseline and the same stroke width, in the style of the attached HUD (dark-fantasy, slightly chiselled corners). These are the CRITICAL HIT version: bigger and more aggressive, with slightly slanted strokes and a small sharp notch on each glyph, like the attached normal set but more dramatic. Each cell is 16x20 art pixels (glyph about 13x17 including the outline). Pixel art drawn on an exact 64x60 art-pixel grid and shown enlarged: every art pixel is one solid square block of 16x16 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Misma familia que N01 pero más grande y agresiva
- [ ] Los 12 signos en el orden pedido

## Lote 5: dagas

### D01 · `icon_daggers_v2.png` · Icono de las dagas gemelas

- **Estado:** pendiente
- **Original:** `assets/ui/icons/daggers.png`
- **Va a:** `assets_v2/ui/icons/daggers.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56
- **Postproceso:** 48x48, modo `icon`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/upscaled/fireball_x16.png`, `reference/upscaled/shield_round_x16.png`, `incoming/icon_dagger_v2.png`, `reference/upscaled/daggers_x16.png`, `reference/upscaled/t_agilidad_crossed_daggers_x48.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw an inventory icon of TWO identical daggers crossed in an X, both exactly like the attached approved dagger icon (same blade, crossguard, grip and pommel, same colors), one pointing to the top-right and the other to the top-left, pommels at the bottom, centered. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; steel #1a1918 #2d2a27 #4a4540 #736b61 #aaa194 plus the highlight #d5e6f4; leather/wood #1e120a #3a2414 #5b3a20 #81572f #ad8150; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66. 5-tone ramps, light from the top-left, a 1-art-pixel #090807 outline around the whole silhouette, no anti-aliasing against the background. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Las dos dagas son la del icono A2
- [ ] Se lee a 48x48

### D02 · `dagger_design_v2.png` · Lámina de diseño de la daga (para el modelo 3D)

- **Estado:** pendiente
- **Original:** `assets/models/kaykit_adventurers/weapons/dagger.gltf`
- **Va a:** (no va al juego: es la referencia para el modelo low poly por código)
- **Pedir:** lienzo 16:9 (1344x768); vistas planas, sin rejilla de píxeles
- **Adjuntar:** `reference/style_board.png`, `incoming/icon_dagger_v2.png`, `reference/fx/dagger_2.2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a clean orthographic design sheet of the dagger from the attached approved icon, for building a low-poly 3D model: FRONT view (flat side of the blade), SIDE view (edge-on, showing thickness) and TOP view of the crossguard, all at the same scale, laid out left to right with space between them. Flat colors only (steel #4a4540 #736b61 #aaa194 #d5e6f4, leather #3a2414 #5b3a20, brass #735626 #a07c3b #cfad66), crisp dark outline #090807, no shading gradients, no perspective. Total length about 4.5 times the grip length; the blade is a simple low-poly shape with a central ridge. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture.
```

**Criterios de aceptación:**

- [ ] Las tres vistas a la misma escala y alineadas
- [ ] Coincide con el icono A2 (proporciones y colores)
- [ ] Formas sencillas que se puedan modelar con pocos polígonos

## Lote 6: el resto de bichos

### M01 · `mob_fatso_skin_v2.png` · Piel del Gordo: orca roja

- **Estado:** pendiente
- **Original:** `assets/models/quaternius/Fantasy Races[Standard]/Textures/T_Orc_Female_BaseColor_2.png`
- **Va a:** `assets_v2/models/quaternius/Fantasy Races[Standard]/Textures/fatso_skin_v2.png`
- **Pedir:** lienzo 1:1 (1024x1024), repintando la plantilla adjunta (misma composición)
- **Postproceso:** 512x512, modo `skin`
- **Por qué así:** Opción A de STYLE.md §8 (elegida): se repinta la textura del modelo 3D y le valen todas las animaciones; los bichos siguen siendo 3D.
- **Adjuntar:** `reference/templates/fatso_skin_template.png`, `reference/screens/mobs/mobs_closeup.png`, `reference/style_board.png`, `incoming/mob_brute_skin_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Repaint the attached template texture as the skin of a FATSO, a huge orc matriarch and butcher: keep the red-brown orc skin of the template, with darker blotches, iron rings in the ears, a heavy stained leather apron over the chest and belly down to the knees, a thick rope belt with hanging bones, dark cloth leggings and bare dirty feet. This image is a UV texture atlas: it is wrapped onto a 3D character model, so EVERY island (head, torso, arms, hands, legs, feet) must stay in exactly the same place, size and outline as in the attached template. Do not move, rotate, resize or redraw the layout; only repaint the surface inside each island. The dark empty gaps between islands stay dark. Keep the face features (eyes, nose, mouth, ears) exactly where they are in the template. Paint it like a hand-made low-resolution game texture: large flat areas of color, 4-5 tones per material, simple bold shapes, crisp edges between materials (skin, cloth, leather, metal), no photographic detail, no fine noise, no lettering. It is seen about 60 pixels tall in the game, so details must be big. Clothing is painted ON the body (there is no separate cloth mesh): cover the template's plain underwear areas with the outfit described. Output: the full square texture, same framing as the template, no background, no text, no labels, no watermark. Paint it in exactly the same way as the attached approved Brute skin (same texture style, same amount of detail, same shading).
```

**Criterios de aceptación:**

- [ ] Las islas (cara, torso, brazos, manos, piernas) están donde en la plantilla (se comprueba superponiendo las dos al 50 %)
- [ ] Puesta en el modelo no hay costuras raras en hombros, cuello ni cintura (captura en el juego)
- [ ] A ~60 px de alto se distingue de los otros bichos y del héroe
- [ ] Colores planos de pocos tonos (al reducir a 32 colores no se pierde nada importante)
- [ ] Mismo estilo de pintura que la piel del Bruto (A4)

### M02 · `mob_runner_skin_v2.png` · Piel del Corredor: elfa oscura

- **Estado:** pendiente
- **Original:** `assets/models/quaternius/Fantasy Races[Standard]/Textures/T_Elf_Female_BaseColor_3.png`
- **Va a:** `assets_v2/models/quaternius/Fantasy Races[Standard]/Textures/runner_skin_v2.png`
- **Pedir:** lienzo 1:1 (1024x1024), repintando la plantilla adjunta (misma composición)
- **Postproceso:** 512x512, modo `skin`
- **Por qué así:** Opción A de STYLE.md §8 (elegida): se repinta la textura del modelo 3D y le valen todas las animaciones; los bichos siguen siendo 3D.
- **Adjuntar:** `reference/templates/runner_skin_template.png`, `reference/screens/mobs/mobs_closeup.png`, `reference/style_board.png`, `incoming/mob_brute_skin_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Repaint the attached template texture as the skin of a RUNNER, a fast dark-elf scout: keep the ash-grey skin of the template, with pale white tattoo lines on the arms and face, a tight dark purple leather bodice with silver buckles, a short layered leather skirt, black wrapped arm guards, dark leggings and soft boots. This image is a UV texture atlas: it is wrapped onto a 3D character model, so EVERY island (head, torso, arms, hands, legs, feet) must stay in exactly the same place, size and outline as in the attached template. Do not move, rotate, resize or redraw the layout; only repaint the surface inside each island. The dark empty gaps between islands stay dark. Keep the face features (eyes, nose, mouth, ears) exactly where they are in the template. Paint it like a hand-made low-resolution game texture: large flat areas of color, 4-5 tones per material, simple bold shapes, crisp edges between materials (skin, cloth, leather, metal), no photographic detail, no fine noise, no lettering. It is seen about 60 pixels tall in the game, so details must be big. Clothing is painted ON the body (there is no separate cloth mesh): cover the template's plain underwear areas with the outfit described. Output: the full square texture, same framing as the template, no background, no text, no labels, no watermark. Paint it in exactly the same way as the attached approved Brute skin (same texture style, same amount of detail, same shading).
```

**Criterios de aceptación:**

- [ ] Las islas (cara, torso, brazos, manos, piernas) están donde en la plantilla (se comprueba superponiendo las dos al 50 %)
- [ ] Puesta en el modelo no hay costuras raras en hombros, cuello ni cintura (captura en el juego)
- [ ] A ~60 px de alto se distingue de los otros bichos y del héroe
- [ ] Colores planos de pocos tonos (al reducir a 32 colores no se pierde nada importante)
- [ ] Mismo estilo de pintura que la piel del Bruto (A4)

### M03 · `mob_shooter_skin_v2.png` · Piel del Tirador: elfo morado

- **Estado:** pendiente
- **Original:** `assets/models/quaternius/Fantasy Races[Standard]/Textures/T_Elf_Male_BaseColor_2.png`
- **Va a:** `assets_v2/models/quaternius/Fantasy Races[Standard]/Textures/shooter_skin_v2.png`
- **Pedir:** lienzo 1:1 (1024x1024), repintando la plantilla adjunta (misma composición)
- **Postproceso:** 512x512, modo `skin`
- **Por qué así:** Opción A de STYLE.md §8 (elegida): se repinta la textura del modelo 3D y le valen todas las animaciones; los bichos siguen siendo 3D.
- **Adjuntar:** `reference/templates/shooter_skin_template.png`, `reference/screens/mobs/mobs_closeup.png`, `reference/style_board.png`, `incoming/mob_brute_skin_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Repaint the attached template texture as the skin of a SHOOTER, an elf slinger and archer: keep the lilac skin of the template, with a dark blue cloth mask over the lower face, a sleeveless green-brown hunting jerkin with a leather strap across the chest, leather bracers, dark green trousers and laced boots. This image is a UV texture atlas: it is wrapped onto a 3D character model, so EVERY island (head, torso, arms, hands, legs, feet) must stay in exactly the same place, size and outline as in the attached template. Do not move, rotate, resize or redraw the layout; only repaint the surface inside each island. The dark empty gaps between islands stay dark. Keep the face features (eyes, nose, mouth, ears) exactly where they are in the template. Paint it like a hand-made low-resolution game texture: large flat areas of color, 4-5 tones per material, simple bold shapes, crisp edges between materials (skin, cloth, leather, metal), no photographic detail, no fine noise, no lettering. It is seen about 60 pixels tall in the game, so details must be big. Clothing is painted ON the body (there is no separate cloth mesh): cover the template's plain underwear areas with the outfit described. Output: the full square texture, same framing as the template, no background, no text, no labels, no watermark. Paint it in exactly the same way as the attached approved Brute skin (same texture style, same amount of detail, same shading).
```

**Criterios de aceptación:**

- [ ] Las islas (cara, torso, brazos, manos, piernas) están donde en la plantilla (se comprueba superponiendo las dos al 50 %)
- [ ] Puesta en el modelo no hay costuras raras en hombros, cuello ni cintura (captura en el juego)
- [ ] A ~60 px de alto se distingue de los otros bichos y del héroe
- [ ] Colores planos de pocos tonos (al reducir a 32 colores no se pierde nada importante)
- [ ] Mismo estilo de pintura que la piel del Bruto (A4)

## Lote 7: magia de rayo (primero R00; cómo se monta cada pieza: RAYO.md)

### R00 · `rayo_concept_v2.png` · Concepto del rayo en el juego (decide color y aspecto) (ANCLA)

- **Estado:** pendiente
- **Original:** `nuevo (magia de rayo)`
- **Va a:** (no va al juego: es la imagen con la que el dueño decide el aspecto y el color del lote)
- **Pedir:** lienzo 16:9 (como la captura adjunta); repintar encima de la captura
- **Adjuntar:** `reference/rayo/scene_base.png`, `reference/rayo/scene_guide.png`, `reference/style_board.png`, `reference/upscaled/lightning_ball_x16.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Paint over the attached game screenshot (scene_base.png) to make an in-game CONCEPT FRAME of the LIGHTNING magic. Keep the scene, the camera angle, the ground, the characters and the HUD exactly as they are. The attached scene_guide.png shows with green marks where each effect goes (the green marks themselves are not drawn): 1) chain lightning leaving the hero's right hand and jumping from enemy to enemy three times, 2) a lightning bolt striking down from the sky onto the elf at the far right, with a bright impact splash on the ground, 3) a crackling electric circle on the ground (the green ellipse) around the enemies, with lightning running along its rim, 4) the hero wrapped in a crackling aura of lightning arcs rising around the body, 5) the enemies hit by the chain twitching, with small arcs crawling over their bodies. Lightning colors: #10213f #1f4c86 #3d8fd0 #8fd0f5 #f2fbff (deep navy edge to white-hot core), and the lightning lights the ground around it a little with those same colors in dithered pixel-art steps. It must look like REAL LIGHTNING, not a cartoon zigzag and not particles: one continuous jagged channel made of short straight segments that change direction at sharp, irregular angles (like a photo of a real lightning strike), never smooth curves, sine waves or a regular zigzag. A 1-art-pixel white-hot core line wrapped by a 1-2 art pixel dithered glow that steps down through the lightning colors. Small forks split off the main channel at sharp angles, get thinner and darker and die out after 3-12 art pixels. Same chunky pixel art as the screenshot (one art pixel = 2x2 image pixels): hard edges and dithering, no smooth glow, no bloom, no lens flare, no motion blur. No text.
```

**Criterios de aceptación:**

- [ ] Es la misma escena y cámara del juego, con los cinco efectos en su sitio
- [ ] Rayos de verdad: canales quebrados con ramas, no chispitas ni partículas
- [ ] Pixel art con tramado, sin brillos suaves (encaja con el suelo y los bichos)
- [ ] Con esta imagen el dueño elige el color del rayo (si cambia, se reescribe la rampa del lote)

### R01k · `fx_bolt_tile_key_v2.png` · Tramo de rayo: fotograma clave

- **Estado:** pendiente
- **Original:** `nuevo (magia de rayo)`
- **Va a:** `assets_v2/fx/rayo/fx_bolt_tile_key.png`
- **Pedir:** lienzo 21:9 (1536x672); dibujo de 128x24 píxeles a bloques de 12
- **Postproceso:** 128x24, modo `index`
- **Por qué así:** Los rayos los monta el juego: calcula un camino quebrado de verdad entre la mano y cada enemigo (o en círculo, o en arco) y pone esta textura a lo largo, repetida tramo a tramo. Así el rayo llega justo al enemigo a cualquier distancia, y cambiar de variante cada 2-3 fotogramas lo hace parpadear.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`, `reference/rayo/bolt_tile_guide.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw ONE horizontal tile of a lightning bolt channel, 128x24 art pixels. The channel ENTERS exactly at the middle of the left edge (rows 11-12) and EXITS exactly at the middle of the right edge (rows 11-12), so copies of this tile placed side by side join into one endless bolt. In between it wanders up and down within the 24 rows (never touching the top or bottom edge) and throws 2-3 short forks. The bright green #00FF00 marks in the attached guide image are ONLY guides for position and scale: never draw them, and never draw anything green. Pixel art drawn on an exact 128x24 art-pixel grid and shown enlarged: every art pixel is one solid square block of 12x12 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Entra y sale por la mitad de los bordes izquierdo y derecho (tres copias seguidas forman un solo rayo)
- [ ] Canal quebrado de verdad, con 2-3 ramas cortas
- [ ] Núcleo de 1 px #fafafa

### R01 · `fx_bolt_tile_v2.png` · Tramo de rayo: 4 variantes (rayos en cadena, del cielo, círculo y arco)

- **Estado:** pendiente
- **Original:** `nuevo (magia de rayo)`
- **Va a:** `assets_v2/fx/rayo/fx_bolt_tile.png`
- **Pedir:** lienzo 4:3 (1184x864); rejilla 1x4 de celdas de 128x24 píxeles a bloques de 8
- **Postproceso:** 512x24, modo `index`; rejilla 1x4 de 4 fotogramas de 128x24 → tira horizontal
- **Por qué así:** Los rayos los monta el juego: calcula un camino quebrado de verdad entre la mano y cada enemigo (o en círculo, o en arco) y pone esta textura a lo largo, repetida tramo a tramo. Así el rayo llega justo al enemigo a cualquier distancia, y cambiar de variante cada 2-3 fotogramas lo hace parpadear.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `incoming/fx_bolt_tile_key_v2.png`, `reference/rayo/scene_base.png`, `reference/rayo/bolt_tile_guide.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw FOUR different tiles of the same lightning bolt channel, each exactly like the attached keyframe tile in thickness and style but with a different path and different forks. Every tile ENTERS at the middle of its left edge (rows 11-12) and EXITS at the middle of its right edge (rows 11-12), so any tile joins any other side by side. It must look like REAL LIGHTNING, not a cartoon zigzag and not particles: one continuous jagged channel made of short straight segments that change direction at sharp, irregular angles (like a photo of a real lightning strike), never smooth curves, sine waves or a regular zigzag. A 1-art-pixel #fafafa white-hot core line, wrapped by #c8c8c8, then a 1-2 art pixel dithered glow of #969696 and #646464, with #323232 only on the outermost edge. Small forks split off the main channel at sharp angles, get thinner and darker and die out after 3-12 art pixels. The bright green #00FF00 marks in the attached guide image are ONLY guides for position and scale: never draw them, and never draw anything green. 4 separate variants (not an animation) laid out as a 1-column x 4-row grid of equal cells, read left to right, top to bottom. Each cell is 128x24 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). The grid fills the WHOLE image edge to edge with no outer margin (the image is cut into equal cells by position, so every cell must sit exactly in its slot). Pixel art drawn on an exact 128x96 art-pixel grid and shown enlarged: every art pixel is one solid square block of 8x8 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor. The attached keyframe tile sets the exact thickness, pixel size and style.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Las 4 entran y salen a la misma altura (cualquiera empalma con cualquiera)
- [ ] Mismo grosor y estilo que el clave R01k, caminos distintos
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### R02 · `fx_arc_tile_v2.png` · Arco fino: 4 variantes (rebotes del arma, arcos por el cuerpo)

- **Estado:** pendiente
- **Original:** `nuevo (magia de rayo)`
- **Va a:** `assets_v2/fx/rayo/fx_arc_tile.png`
- **Pedir:** lienzo 4:3 (1184x864); rejilla 1x4 de celdas de 128x24 píxeles a bloques de 8
- **Postproceso:** 512x24, modo `index`; rejilla 1x4 de 4 fotogramas de 128x24 → tira horizontal
- **Por qué así:** Los rayos los monta el juego: calcula un camino quebrado de verdad entre la mano y cada enemigo (o en círculo, o en arco) y pone esta textura a lo largo, repetida tramo a tramo. Así el rayo llega justo al enemigo a cualquier distancia, y cambiar de variante cada 2-3 fotogramas lo hace parpadear. Este es el fino: rebotes de la imbuición (Queen of Thunder) y arcos que corren por el cuerpo (Lord of Thunder y enemigos electrocutados).
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `incoming/fx_bolt_tile_key_v2.png`, `reference/rayo/scene_base.png`, `reference/rayo/bolt_tile_guide.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw FOUR tiles of a THIN secondary electric arc, the small cousin of the attached lightning tile: only the 1-art-pixel core (#fafafa and #c8c8c8) with a sparse 1-pixel #969696/#646464 glow, a nervous path with many small sharp kinks, staying within rows 7-16, and one or two tiny forks of 2-4 pixels. Every tile ENTERS at the middle of its left edge (rows 11-12) and EXITS at the middle of its right edge (rows 11-12). It must look like REAL LIGHTNING, not a cartoon zigzag and not particles: one continuous jagged channel made of short straight segments that change direction at sharp, irregular angles (like a photo of a real lightning strike), never smooth curves, sine waves or a regular zigzag. A 1-art-pixel #fafafa white-hot core line, wrapped by #c8c8c8, then a 1-2 art pixel dithered glow of #969696 and #646464, with #323232 only on the outermost edge. Small forks split off the main channel at sharp angles, get thinner and darker and die out after 3-12 art pixels. The bright green #00FF00 marks in the attached guide image are ONLY guides for position and scale: never draw them, and never draw anything green. 4 separate variants (not an animation) laid out as a 1-column x 4-row grid of equal cells, read left to right, top to bottom. Each cell is 128x24 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). The grid fills the WHOLE image edge to edge with no outer margin (the image is cut into equal cells by position, so every cell must sit exactly in its slot). Pixel art drawn on an exact 128x96 art-pixel grid and shown enlarged: every art pixel is one solid square block of 8x8 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor. The attached keyframe tile shows the main bolt: this one is a much thinner version of the same style.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Mucho más fino que R01 (1-2 px)
- [ ] Entran y salen a la misma altura
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### R03k · `fx_strike_key_v2.png` · Rayo del cielo: fotograma clave

- **Estado:** pendiente
- **Original:** `nuevo (magia de rayo)`
- **Va a:** `assets_v2/fx/rayo/fx_strike_key.png`
- **Pedir:** lienzo 9:16 (768x1344); dibujo de 48x192 píxeles a bloques de 6
- **Postproceso:** 48x192, modo `index`
- **Por qué así:** Tira de fotogramas: en los momentos grandes compensa una animación dibujada. Primero el fotograma clave y luego la tira con él de referencia; se reproduce sobre un cuadrado que mira a la cámara y se colorea con la rampa del efecto.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`, `reference/rayo/strike_guide.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw the peak moment of a lightning bolt STRIKING DOWN FROM THE SKY, in a tall 48x192 art-pixel cell: a thick main channel (3 art pixels of white-hot core at the bottom, 1-2 at the top) coming down from the top edge and hitting the ground at the bottom-center point marked in the guide, 3-5 branches forking downward off it, and a small bright splash of tiny forks where it touches the ground. It must look like REAL LIGHTNING, not a cartoon zigzag and not particles: one continuous jagged channel made of short straight segments that change direction at sharp, irregular angles (like a photo of a real lightning strike), never smooth curves, sine waves or a regular zigzag. A 1-art-pixel #fafafa white-hot core line, wrapped by #c8c8c8, then a 1-2 art pixel dithered glow of #969696 and #646464, with #323232 only on the outermost edge. Small forks split off the main channel at sharp angles, get thinner and darker and die out after 3-12 art pixels. The bright green #00FF00 marks in the attached guide image are ONLY guides for position and scale: never draw them, and never draw anything green. Pixel art drawn on an exact 48x192 art-pixel grid and shown enlarged: every art pixel is one solid square block of 6x6 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Baja del borde de arriba al punto del suelo (abajo en el centro)
- [ ] Ramas hacia abajo, núcleo grueso

### R03 · `fx_strike_v2.png` · Rayo del cielo: 4 fotogramas (clic derecho)

- **Estado:** pendiente
- **Original:** `nuevo (magia de rayo)`
- **Va a:** `assets_v2/fx/rayo/fx_strike.png`
- **Pedir:** lienzo 1:1 (1024x1024); rejilla 4x1 de celdas de 48x192 píxeles a bloques de 5
- **Postproceso:** 192x192, modo `index`; rejilla 4x1 de 4 fotogramas de 48x192 → tira horizontal
- **Por qué así:** Tira de fotogramas: en los momentos grandes compensa una animación dibujada. Primero el fotograma clave y luego la tira con él de referencia; se reproduce sobre un cuadrado que mira a la cámara y se colorea con la rampa del efecto.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `incoming/fx_strike_key_v2.png`, `reference/rayo/scene_base.png`, `reference/rayo/strike_guide.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 4-frame animation of the lightning strike from the attached keyframe, 4 tall cells in one row: frame 1 the thin stepped LEADER coming down from the top with many hesitant little forks, reaching about two thirds of the way down; frame 2 the full strike (the keyframe), brightest, touching the ground point; frame 3 the same channel thinner and flickering, branches gone, a few broken gaps; frame 4 only a dim, broken afterimage of the channel in the darkest greys. The ground point stays at the bottom center of every cell. It must look like REAL LIGHTNING, not a cartoon zigzag and not particles: one continuous jagged channel made of short straight segments that change direction at sharp, irregular angles (like a photo of a real lightning strike), never smooth curves, sine waves or a regular zigzag. A 1-art-pixel #fafafa white-hot core line, wrapped by #c8c8c8, then a 1-2 art pixel dithered glow of #969696 and #646464, with #323232 only on the outermost edge. Small forks split off the main channel at sharp angles, get thinner and darker and die out after 3-12 art pixels. The bright green #00FF00 marks in the attached guide image are ONLY guides for position and scale: never draw them, and never draw anything green. A 4-frame animation laid out as a 4-column x 1-row grid of equal cells, read left to right, top to bottom. Each cell is 48x192 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). The grid fills the WHOLE image edge to edge with no outer margin (the image is cut into equal cells by position, so every cell must sit exactly in its slot). Pixel art drawn on an exact 192x192 art-pixel grid and shown enlarged: every art pixel is one solid square block of 5x5 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor. The attached keyframe is the brightest, biggest moment of this animation: reuse its exact shapes, pixel size and style, and build the other frames from it (growing in, then breaking apart and fading out by shrinking and getting darker).
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] El punto del suelo está en el mismo sitio en los 4
- [ ] El 2 es igual que el clave R03k
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### R04 · `fx_strike_mark_v2.png` · Marca del rayo en el suelo

- **Estado:** pendiente
- **Original:** `nuevo (magia de rayo)`
- **Va a:** `assets_v2/fx/rayo/fx_strike_mark.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 64x64 píxeles a bloques de 16
- **Postproceso:** 64x64, modo `index`
- **Por qué así:** Calco en el suelo (como la grieta E05): los grises dicen cuándo aparece cada trozo.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw the mark a lightning strike leaves on the ground: a small scorched star in the center with 6-8 thin jagged crackle lines (like tiny lightning channels burnt into the ground) radiating outward and forking. Use the greys as TIME, not as light: the center is #fafafa and every line gets darker the farther it is from the center, down to #323232 at the tips (the game reveals it from bright to dark, so it spreads outward, then fades). Seen from directly above, lying flat on the ground (top-down, perfectly circular / symmetric, no perspective): the game squashes it into the isometric view by itself. Pixel art drawn on an exact 64x64 art-pixel grid and shown enlarged: every art pixel is one solid square block of 16x16 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Del centro a las puntas va de claro a oscuro
- [ ] Las líneas no tocan el borde

### R05 · `fx_wang_sigil_v2.png` · Wang: círculo eléctrico en el suelo

- **Estado:** pendiente
- **Original:** `nuevo (magia de rayo)`
- **Va a:** `assets_v2/fx/rayo/fx_wang_sigil.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 128x128 píxeles a bloques de 8
- **Postproceso:** 128x128, modo `index`
- **Por qué así:** Calco en el suelo: los grises son el orden de aparición (de fuera adentro). Encima, el juego dobla el tramo R01 en círculo (el borde eléctrico de verdad) y pone chispas R06 mientras dura el aturdimiento.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw the ground sigil of the WANG spell ('the potential energies converge'): an outer circle at radius 60 art pixels made of short broken lightning segments, 8 jagged energy lines running from the outer circle INWARD toward the center like lightning converging, and a small inner ring at radius 14 with a few angular marks. Use the greys as TIME, not as light: the OUTER circle is #fafafa (it appears first), the converging lines get darker as they approach the center, and the inner ring is #323232 (it appears last), so in the game the energy runs inward and closes the circle. Seen from directly above, lying flat on the ground (top-down, perfectly circular / symmetric, no perspective): the game squashes it into the isometric view by itself. Pixel art drawn on an exact 128x128 art-pixel grid and shown enlarged: every art pixel is one solid square block of 8x8 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Fuera claro, dentro oscuro (la energía va hacia el centro)
- [ ] Círculo perfecto desde arriba
- [ ] No toca el borde

### R06 · `fx_crackle_v2.png` · Chispazos: 12 variantes (aura, enemigos electrocutados, arma, mano)

- **Estado:** pendiente
- **Original:** `nuevo (magia de rayo)`
- **Va a:** `assets_v2/fx/rayo/fx_crackle.png`
- **Pedir:** lienzo 4:3 (1184x864); rejilla 4x3 de celdas de 16x16 píxeles a bloques de 18
- **Postproceso:** 192x16, modo `index`; rejilla 4x3 de 12 fotogramas de 16x16 → tira horizontal
- **Por qué así:** Sprite suelto en grises: lo usan las CPUParticles3D actuales (cuadrado que mira a la cámara) y el shader lo colorea con la rampa del efecto. Un dibujo vale para todos los colores; el movimiento sigue en Godot, que es más limpio que animarlo a mano. Cada partícula coge uno al azar y vive muy poco: así salen los chispazos que corren por el héroe, por el arma imbuida y por los enemigos electrocutados.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw TWELVE different tiny electric crackles, each in its own 16x16 cell: small jagged lightning arcs 6-14 art pixels long, some straight, some bent like a C, some forked into a Y, some a pair of tiny sparks, all with a 1-pixel white-hot core. It must look like REAL LIGHTNING, not a cartoon zigzag and not particles: one continuous jagged channel made of short straight segments that change direction at sharp, irregular angles (like a photo of a real lightning strike), never smooth curves, sine waves or a regular zigzag. A 1-art-pixel #fafafa white-hot core line, wrapped by #c8c8c8, then a 1-2 art pixel dithered glow of #969696 and #646464, with #323232 only on the outermost edge. Small forks split off the main channel at sharp angles, get thinner and darker and die out after 3-12 art pixels. 12 separate variants (not an animation) laid out as a 4-column x 3-row grid of equal cells, read left to right, top to bottom. Each cell is 16x16 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). The grid fills the WHOLE image edge to edge with no outer margin (the image is cut into equal cells by position, so every cell must sit exactly in its slot). Pixel art drawn on an exact 64x48 art-pixel grid and shown enlarged: every art pixel is one solid square block of 18x18 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] 12 formas distintas, todas de rayo (quebradas, no curvas)
- [ ] Núcleo de 1 px
- [ ] Los 12 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### R07k · `fx_voltaje_key_v2.png` · Voltaje (barrido de rayos): fotograma clave

- **Estado:** pendiente
- **Original:** `nuevo (magia de rayo: hechizo Voltaje)`
- **Va a:** `assets_v2/fx/rayo/fx_voltaje_key.png`
- **Pedir:** lienzo 3:2 (1248x832); dibujo de 96x64 píxeles a bloques de 14
- **Postproceso:** 96x64, modo `index`
- **Por qué así:** Tira de fotogramas: en los momentos grandes compensa una animación dibujada. Primero el fotograma clave y luego la tira con él de referencia; se reproduce sobre un cuadrado que mira a la cámara y se colorea con la rampa del efecto. Se tumba a la altura de la cintura y gira hacia donde miras.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw the peak moment of the VOLTAJE spell, a SWEEP OF LIGHTNING shaped like a huge sword slash, seen from directly above: the caster stands at the bottom center of the 96x64 cell, and in front of them (toward the top of the cell) a crescent arc of about 160 degrees, radius 44 art pixels, made of 3-4 parallel jagged lightning channels that bunch together in the middle of the arc (white-hot, 5-6 art pixels thick) and split into forks at both ends. Seen from directly above, lying flat on the ground (top-down, perfectly circular / symmetric, no perspective): the game squashes it into the isometric view by itself. Pixel art drawn on an exact 96x64 art-pixel grid and shown enlarged: every art pixel is one solid square block of 14x14 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Media luna delante del personaje (abajo en el centro)
- [ ] Hecha de rayos quebrados, no de un tajo liso

### R07 · `fx_voltaje_v2.png` · Voltaje: 4 fotogramas

- **Estado:** pendiente
- **Original:** `nuevo (magia de rayo)`
- **Va a:** `assets_v2/fx/rayo/fx_voltaje.png`
- **Pedir:** lienzo 3:2 (1248x832); rejilla 2x2 de celdas de 96x64 píxeles a bloques de 8
- **Postproceso:** 384x64, modo `index`; rejilla 2x2 de 4 fotogramas de 96x64 → tira horizontal
- **Por qué así:** Tira de fotogramas: en los momentos grandes compensa una animación dibujada. Primero el fotograma clave y luego la tira con él de referencia; se reproduce sobre un cuadrado que mira a la cámara y se colorea con la rampa del efecto.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `incoming/fx_voltaje_key_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 4-frame animation of the Voltaje sweep from the attached keyframe, in a 2x2 grid: frame 1 the sweep starting on the LEFT side of the arc (only the left third drawn, bright); frame 2 the full crescent (the keyframe); frame 3 the crescent breaking into separate lightning channels that spread outward with long forks; frame 4 a few dim dying forks where the arc was. The caster's point (bottom center) is the same in every cell. It must look like REAL LIGHTNING, not a cartoon zigzag and not particles: one continuous jagged channel made of short straight segments that change direction at sharp, irregular angles (like a photo of a real lightning strike), never smooth curves, sine waves or a regular zigzag. A 1-art-pixel #fafafa white-hot core line, wrapped by #c8c8c8, then a 1-2 art pixel dithered glow of #969696 and #646464, with #323232 only on the outermost edge. Small forks split off the main channel at sharp angles, get thinner and darker and die out after 3-12 art pixels. Seen from directly above, lying flat on the ground (top-down, perfectly circular / symmetric, no perspective): the game squashes it into the isometric view by itself. A 4-frame animation laid out as a 2-column x 2-row grid of equal cells, read left to right, top to bottom. Each cell is 96x64 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). The grid fills the WHOLE image edge to edge with no outer margin (the image is cut into equal cells by position, so every cell must sit exactly in its slot). Pixel art drawn on an exact 192x128 art-pixel grid and shown enlarged: every art pixel is one solid square block of 8x8 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor. The attached keyframe is the brightest, biggest moment of this animation: reuse its exact shapes, pixel size and style, and build the other frames from it (growing in, then breaking apart and fading out by shrinking and getting darker).
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] El 2 es igual que el clave R07k
- [ ] Barre de izquierda a derecha
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### R08k · `fx_hand_orb_key_v2.png` · Bola de rayo en la mano: fotograma clave

- **Estado:** pendiente
- **Original:** `nuevo (magia de rayo)`
- **Va a:** `assets_v2/fx/rayo/fx_hand_orb_key.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 32x32 píxeles a bloques de 28
- **Postproceso:** 32x32, modo `index`
- **Por qué así:** Fotograma clave primero.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a BALL OF LIGHTNING held in the hand while casting: a dense round knot of tangled tiny lightning channels about 18 art pixels across with a white-hot core, and 3-4 short arcs leaping out of it in different directions (up to the edge of the cell). It must look like REAL LIGHTNING, not a cartoon zigzag and not particles: one continuous jagged channel made of short straight segments that change direction at sharp, irregular angles (like a photo of a real lightning strike), never smooth curves, sine waves or a regular zigzag. A 1-art-pixel #fafafa white-hot core line, wrapped by #c8c8c8, then a 1-2 art pixel dithered glow of #969696 and #646464, with #323232 only on the outermost edge. Small forks split off the main channel at sharp angles, get thinner and darker and die out after 3-12 art pixels. Pixel art drawn on an exact 32x32 art-pixel grid and shown enlarged: every art pixel is one solid square block of 28x28 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Bola de rayos enredados, no una esfera lisa
- [ ] Arcos que saltan fuera

### R08 · `fx_hand_orb_v2.png` · Bola de rayo en la mano: 4 fotogramas en bucle

- **Estado:** pendiente
- **Original:** `nuevo (magia de rayo)`
- **Va a:** `assets_v2/fx/rayo/fx_hand_orb.png`
- **Pedir:** lienzo 1:1 (1024x1024); rejilla 2x2 de celdas de 32x32 píxeles a bloques de 16
- **Postproceso:** 128x32, modo `index`; rejilla 2x2 de 4 fotogramas de 32x32 → tira horizontal
- **Por qué así:** Tira de fotogramas: en los momentos grandes compensa una animación dibujada. Primero el fotograma clave y luego la tira con él de referencia; se reproduce sobre un cuadrado que mira a la cámara y se colorea con la rampa del efecto. Va pegada a la mano (GripR) mientras cargas o canalizas el rayo.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `incoming/fx_hand_orb_key_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 4-frame LOOPING animation of the ball of lightning from the attached keyframe: the tangled core churns (its channels change every frame) and the leaping arcs jump to different directions each frame, frame 4 flows back into frame 1. Same size in every frame. A 4-frame animation laid out as a 2-column x 2-row grid of equal cells, read left to right, top to bottom. Each cell is 32x32 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). Pixel art drawn on an exact 64x64 art-pixel grid and shown enlarged: every art pixel is one solid square block of 16x16 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor. The attached keyframe sets the exact size, pixel size and style of the ball.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Hace bucle
- [ ] Mismo tamaño en los 4
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### R09 · `fx_aura_lord_v2.png` · Aura de Lord of Thunder (bufo): 4 fotogramas en bucle

- **Estado:** pendiente
- **Original:** `nuevo (magia de rayo)`
- **Va a:** `assets_v2/fx/rayo/fx_aura_lord.png`
- **Pedir:** lienzo 21:9 (1536x672); rejilla 4x1 de celdas de 48x84 píxeles a bloques de 8
- **Postproceso:** 192x84, modo `index`; rejilla 4x1 de 4 fotogramas de 48x84 → tira horizontal
- **Por qué así:** Tira en bucle detrás y delante del héroe mientras dura el bufo; además el juego lanza arcos finos (R02) entre puntos del cuerpo y chispazos (R06), y se tiñe un poco el cuerpo (como el aura de la esquiva).
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`, `reference/rayo/aura_guide.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 4-frame LOOPING animation of the LORD OF THUNDER aura, in 4 tall cells in one row: a powerful, controlled aura of lightning around a standing character. The dark green silhouette in the attached guide is where the character stands, at that exact size and place in every cell (leave the silhouette area magenta, except where an arc passes in front of the body). 4-6 jagged lightning arcs RISE along both sides of the body from the feet to a little above the head, like flames made of lightning, one or two arcs jump across the body, and a few sparks crackle at the feet. The arcs flow upward and change every frame; frame 4 flows back into frame 1. It must look like REAL LIGHTNING, not a cartoon zigzag and not particles: one continuous jagged channel made of short straight segments that change direction at sharp, irregular angles (like a photo of a real lightning strike), never smooth curves, sine waves or a regular zigzag. A 1-art-pixel #fafafa white-hot core line, wrapped by #c8c8c8, then a 1-2 art pixel dithered glow of #969696 and #646464, with #323232 only on the outermost edge. Small forks split off the main channel at sharp angles, get thinner and darker and die out after 3-12 art pixels. The bright green #00FF00 marks in the attached guide image are ONLY guides for position and scale: never draw them, and never draw anything green. A 4-frame animation laid out as a 4-column x 1-row grid of equal cells, read left to right, top to bottom. Each cell is 48x84 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). The grid fills the WHOLE image edge to edge with no outer margin (the image is cut into equal cells by position, so every cell must sit exactly in its slot). Pixel art drawn on an exact 192x84 art-pixel grid and shown enlarged: every art pixel is one solid square block of 8x8 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] El hueco del personaje coincide con la silueta de la guía en las 4
- [ ] Sube y hace bucle
- [ ] Se ve poderosa y ordenada (no caótica como R10)
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### R10 · `fx_aura_shocked_v2.png` · Enemigo electrocutado: 4 fotogramas en bucle

- **Estado:** pendiente
- **Original:** `nuevo (magia de rayo)`
- **Va a:** `assets_v2/fx/rayo/fx_aura_shocked.png`
- **Pedir:** lienzo 21:9 (1536x672); rejilla 4x1 de celdas de 48x84 píxeles a bloques de 8
- **Postproceso:** 192x84, modo `index`; rejilla 4x1 de 4 fotogramas de 48x84 → tira horizontal
- **Por qué así:** Tira en bucle sobre el enemigo mientras está aturdido o recibe la cadena; se escala con el tamaño de cada bicho. Junto con los chispazos R06 es el estado 'electrocutado'.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`, `reference/rayo/aura_guide.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 4-frame LOOPING animation of an enemy being ELECTROCUTED, in 4 tall cells in one row, the opposite of a heroic aura: chaotic, painful and twitchy. The dark green silhouette in the attached guide is the body, at that exact size and place in every cell. Jagged lightning arcs GRIP the body: they crawl OVER the torso, arms, legs and head (draw them on top of the silhouette area, the silhouette itself stays magenta), jump between the arms and the body, and one or two arcs leap from the feet into the ground. Small sparks fly off. Every frame is abruptly different (twitching), with no upward flow. It must look like REAL LIGHTNING, not a cartoon zigzag and not particles: one continuous jagged channel made of short straight segments that change direction at sharp, irregular angles (like a photo of a real lightning strike), never smooth curves, sine waves or a regular zigzag. A 1-art-pixel #fafafa white-hot core line, wrapped by #c8c8c8, then a 1-2 art pixel dithered glow of #969696 and #646464, with #323232 only on the outermost edge. Small forks split off the main channel at sharp angles, get thinner and darker and die out after 3-12 art pixels. The bright green #00FF00 marks in the attached guide image are ONLY guides for position and scale: never draw them, and never draw anything green. A 4-frame animation laid out as a 4-column x 1-row grid of equal cells, read left to right, top to bottom. Each cell is 48x84 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). The grid fills the WHOLE image edge to edge with no outer margin (the image is cut into equal cells by position, so every cell must sit exactly in its slot). Pixel art drawn on an exact 192x84 art-pixel grid and shown enlarged: every art pixel is one solid square block of 8x8 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Los arcos van por encima del cuerpo (no alrededor)
- [ ] Caótica y a tirones (distinta de R09)
- [ ] La silueta coincide con la guía en las 4
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### R11 · `fx_zap_contact_v2.png` · Chispazo de contacto: 4 fotogramas (donde el rayo toca)

- **Estado:** pendiente
- **Original:** `nuevo (magia de rayo)`
- **Va a:** `assets_v2/fx/rayo/fx_zap_contact.png`
- **Pedir:** lienzo 1:1 (1024x1024); rejilla 2x2 de celdas de 32x32 píxeles a bloques de 16
- **Postproceso:** 128x32, modo `index`; rejilla 2x2 de 4 fotogramas de 32x32 → tira horizontal
- **Por qué así:** Tira de fotogramas: en los momentos grandes compensa una animación dibujada. Primero el fotograma clave y luego la tira con él de referencia; se reproduce sobre un cuadrado que mira a la cámara y se colorea con la rampa del efecto. Sale en cada punta de la cadena y en cada rebote de la imbuición.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 4-frame animation of the ZAP where a lightning bolt touches a target, in a 2x2 grid: frame 1 a small white-hot point with 4 tiny forks; frame 2 a jagged electric splash, 6-8 short lightning forks bursting out from the center in all directions; frame 3 the forks longer, thinner and darker, broken; frame 4 only a few loose sparks. It must look like REAL LIGHTNING, not a cartoon zigzag and not particles: one continuous jagged channel made of short straight segments that change direction at sharp, irregular angles (like a photo of a real lightning strike), never smooth curves, sine waves or a regular zigzag. A 1-art-pixel #fafafa white-hot core line, wrapped by #c8c8c8, then a 1-2 art pixel dithered glow of #969696 and #646464, with #323232 only on the outermost edge. Small forks split off the main channel at sharp angles, get thinner and darker and die out after 3-12 art pixels. A 4-frame animation laid out as a 2-column x 2-row grid of equal cells, read left to right, top to bottom. Each cell is 32x32 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). Pixel art drawn on an exact 64x64 art-pixel grid and shown enlarged: every art pixel is one solid square block of 16x16 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Explota desde el centro
- [ ] Las puntas son rayos pequeños, no estrellas
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### R12 · `fx_trail_lightning_v2.png` · Estela del arma imbuida de rayo (Queen of Thunder)

- **Estado:** pendiente
- **Original:** `src/combat/fx/shaders/fx_trail.gdshader`
- **Va a:** `assets_v2/fx/rayo/fx_trail_lightning.png`
- **Pedir:** lienzo 21:9 (1536x672); dibujo de 128x16 píxeles a bloques de 11
- **Postproceso:** 128x16, modo `index`
- **Por qué así:** Como E07: la estela sigue siendo código y esta textura le da el trazo de rayo mientras el arma está imbuida.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a horizontal texture strip for the swing trail of a weapon charged with lightning: 2-3 jagged lightning channels running roughly parallel along the strip, the RIGHT end the newest part (white-hot, dense, using the full 16 rows) and toward the LEFT the channels thin out, darken and break into separate forks and loose sparks until they vanish at the left end. It must look like REAL LIGHTNING, not a cartoon zigzag and not particles: one continuous jagged channel made of short straight segments that change direction at sharp, irregular angles (like a photo of a real lightning strike), never smooth curves, sine waves or a regular zigzag. A 1-art-pixel #fafafa white-hot core line, wrapped by #c8c8c8, then a 1-2 art pixel dithered glow of #969696 and #646464, with #323232 only on the outermost edge. Small forks split off the main channel at sharp angles, get thinner and darker and die out after 3-12 art pixels. Pixel art drawn on an exact 128x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 11x11 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Derecha clara y llena, izquierda rota
- [ ] Se lee bien estirada x4 en horizontal

### I01 · `icon_spell_lord_thunder_v2.png` · Icono: Lord of Thunder (bufo) (ANCLA)

- **Estado:** pendiente
- **Original:** `nuevo (hechizo de rayo; hoy assets/ui/icons/lightning_*.png)`
- **Va a:** `assets_v2/ui/icons/spells/icon_spell_lord_thunder.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56 (el juego lo pone a 48x48, x3)
- **Postproceso:** 48x48, modo `icon`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/upscaled/fireball_x16.png`, `reference/upscaled/shield_round_x16.png`, `reference/upscaled/lightning_ball_x16.png`, `reference/upscaled/lightning_bolt_x16.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a spell icon for LORD OF THUNDER, a buff that wraps the caster in lightning: a spiky crown made of five lightning bolts, with small arcs crackling between its points. Centered, using about 14 of the 16 art pixels in each direction, readable at a glance. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; steel #1a1918 #2d2a27 #4a4540 #736b61 #aaa194 plus the highlight #d5e6f4; leather/wood #1e120a #3a2414 #5b3a20 #81572f #ad8150; lightning #10213f #1f4c86 #3d8fd0 #8fd0f5 #f2fbff; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66. 5-tone ramps, light from the top-left, a 1-art-pixel #090807 outline around the whole silhouette, no anti-aliasing against the background. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Same family as the attached item and spell icons (same outline, same 5-tone shading, same chunky pixel size, same lightning blue as the current lightning icons).
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] 16x16 exactos (x3 = 48x48)
- [ ] Se entiende qué hace a 48x48
- [ ] Contorno #090807 de 1 px
- [ ] Del mismo juego que los otros cinco (mismo azul, mismo trazo)

### I02 · `icon_spell_queen_thunder_v2.png` · Icono: Queen of Thunder (imbuir el arma)

- **Estado:** pendiente
- **Original:** `nuevo (hechizo de rayo; hoy assets/ui/icons/lightning_*.png)`
- **Va a:** `assets_v2/ui/icons/spells/icon_spell_queen_thunder.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56 (el juego lo pone a 48x48, x3)
- **Postproceso:** 48x48, modo `icon`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/upscaled/fireball_x16.png`, `reference/upscaled/shield_round_x16.png`, `reference/upscaled/lightning_ball_x16.png`, `reference/upscaled/lightning_bolt_x16.png`, `incoming/icon_spell_lord_thunder_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a spell icon for QUEEN OF THUNDER, the weapons absorb the power of lightning: a steel sword pointing up with a lightning bolt coiled around the blade and a small lightning tiara above the tip. Centered, using about 14 of the 16 art pixels in each direction, readable at a glance. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; steel #1a1918 #2d2a27 #4a4540 #736b61 #aaa194 plus the highlight #d5e6f4; leather/wood #1e120a #3a2414 #5b3a20 #81572f #ad8150; lightning #10213f #1f4c86 #3d8fd0 #8fd0f5 #f2fbff; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66. 5-tone ramps, light from the top-left, a 1-art-pixel #090807 outline around the whole silhouette, no anti-aliasing against the background. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Same family as the attached item and spell icons (same outline, same 5-tone shading, same chunky pixel size, same lightning blue as the current lightning icons). Same style as the attached approved Lord of Thunder icon: these six icons are one set.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] 16x16 exactos (x3 = 48x48)
- [ ] Se entiende qué hace a 48x48
- [ ] Contorno #090807 de 1 px
- [ ] Del mismo juego que los otros cinco (mismo azul, mismo trazo)

### I03 · `icon_spell_chain_v2.png` · Icono: Cadena de rayos (clic izquierdo)

- **Estado:** pendiente
- **Original:** `nuevo (hechizo de rayo; hoy assets/ui/icons/lightning_*.png)`
- **Va a:** `assets_v2/ui/icons/spells/icon_spell_chain.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56 (el juego lo pone a 48x48, x3)
- **Postproceso:** 48x48, modo `icon`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/upscaled/fireball_x16.png`, `reference/upscaled/shield_round_x16.png`, `reference/upscaled/lightning_ball_x16.png`, `reference/upscaled/lightning_bolt_x16.png`, `incoming/icon_spell_lord_thunder_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a spell icon for CHAIN LIGHTNING, held to fire bolts that jump between enemies: one jagged bolt jumping between three small round dark targets laid out in a zigzag. Centered, using about 14 of the 16 art pixels in each direction, readable at a glance. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; steel #1a1918 #2d2a27 #4a4540 #736b61 #aaa194 plus the highlight #d5e6f4; leather/wood #1e120a #3a2414 #5b3a20 #81572f #ad8150; lightning #10213f #1f4c86 #3d8fd0 #8fd0f5 #f2fbff; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66. 5-tone ramps, light from the top-left, a 1-art-pixel #090807 outline around the whole silhouette, no anti-aliasing against the background. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Same family as the attached item and spell icons (same outline, same 5-tone shading, same chunky pixel size, same lightning blue as the current lightning icons). Same style as the attached approved Lord of Thunder icon: these six icons are one set.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] 16x16 exactos (x3 = 48x48)
- [ ] Se entiende qué hace a 48x48
- [ ] Contorno #090807 de 1 px
- [ ] Del mismo juego que los otros cinco (mismo azul, mismo trazo)

### I04 · `icon_spell_storm_v2.png` · Icono: Rayos del cielo (clic derecho)

- **Estado:** pendiente
- **Original:** `nuevo (hechizo de rayo; hoy assets/ui/icons/lightning_*.png)`
- **Va a:** `assets_v2/ui/icons/spells/icon_spell_storm.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56 (el juego lo pone a 48x48, x3)
- **Postproceso:** 48x48, modo `icon`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/upscaled/fireball_x16.png`, `reference/upscaled/shield_round_x16.png`, `reference/upscaled/lightning_ball_x16.png`, `reference/upscaled/lightning_bolt_x16.png`, `incoming/icon_spell_lord_thunder_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a spell icon for LIGHTNING FROM THE SKY onto the area under the cursor: a heavy dark storm cloud at the top with a thick bolt striking straight down to a small splash on the ground. Centered, using about 14 of the 16 art pixels in each direction, readable at a glance. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; steel #1a1918 #2d2a27 #4a4540 #736b61 #aaa194 plus the highlight #d5e6f4; leather/wood #1e120a #3a2414 #5b3a20 #81572f #ad8150; lightning #10213f #1f4c86 #3d8fd0 #8fd0f5 #f2fbff; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66. 5-tone ramps, light from the top-left, a 1-art-pixel #090807 outline around the whole silhouette, no anti-aliasing against the background. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Same family as the attached item and spell icons (same outline, same 5-tone shading, same chunky pixel size, same lightning blue as the current lightning icons). Same style as the attached approved Lord of Thunder icon: these six icons are one set.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] 16x16 exactos (x3 = 48x48)
- [ ] Se entiende qué hace a 48x48
- [ ] Contorno #090807 de 1 px
- [ ] Del mismo juego que los otros cinco (mismo azul, mismo trazo)

### I05 · `icon_spell_wang_v2.png` · Icono: Wang (círculo eléctrico)

- **Estado:** pendiente
- **Original:** `nuevo (hechizo de rayo; hoy assets/ui/icons/lightning_*.png)`
- **Va a:** `assets_v2/ui/icons/spells/icon_spell_wang.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56 (el juego lo pone a 48x48, x3)
- **Postproceso:** 48x48, modo `icon`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/upscaled/fireball_x16.png`, `reference/upscaled/shield_round_x16.png`, `reference/upscaled/lightning_ball_x16.png`, `reference/upscaled/lightning_bolt_x16.png`, `incoming/icon_spell_lord_thunder_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a spell icon for WANG, potential energies converge into an electric circle on the ground that stuns: an electric ring seen slightly from above with four jagged arcs converging into its center. Centered, using about 14 of the 16 art pixels in each direction, readable at a glance. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; steel #1a1918 #2d2a27 #4a4540 #736b61 #aaa194 plus the highlight #d5e6f4; leather/wood #1e120a #3a2414 #5b3a20 #81572f #ad8150; lightning #10213f #1f4c86 #3d8fd0 #8fd0f5 #f2fbff; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66. 5-tone ramps, light from the top-left, a 1-art-pixel #090807 outline around the whole silhouette, no anti-aliasing against the background. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Same family as the attached item and spell icons (same outline, same 5-tone shading, same chunky pixel size, same lightning blue as the current lightning icons). Same style as the attached approved Lord of Thunder icon: these six icons are one set.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] 16x16 exactos (x3 = 48x48)
- [ ] Se entiende qué hace a 48x48
- [ ] Contorno #090807 de 1 px
- [ ] Del mismo juego que los otros cinco (mismo azul, mismo trazo)

### I06 · `icon_spell_voltaje_v2.png` · Icono: Voltaje (barrido de rayos)

- **Estado:** pendiente
- **Original:** `nuevo (hechizo de rayo; hoy assets/ui/icons/lightning_*.png)`
- **Va a:** `assets_v2/ui/icons/spells/icon_spell_voltaje.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56 (el juego lo pone a 48x48, x3)
- **Postproceso:** 48x48, modo `icon`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/upscaled/fireball_x16.png`, `reference/upscaled/shield_round_x16.png`, `reference/upscaled/lightning_ball_x16.png`, `reference/upscaled/lightning_bolt_x16.png`, `incoming/icon_spell_lord_thunder_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a spell icon for VOLTAJE, a sweep of lightning shaped like a sword slash: a wide crescent slash made of jagged lightning channels, sweeping from bottom-left to top-right. Centered, using about 14 of the 16 art pixels in each direction, readable at a glance. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; steel #1a1918 #2d2a27 #4a4540 #736b61 #aaa194 plus the highlight #d5e6f4; leather/wood #1e120a #3a2414 #5b3a20 #81572f #ad8150; lightning #10213f #1f4c86 #3d8fd0 #8fd0f5 #f2fbff; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66. 5-tone ramps, light from the top-left, a 1-art-pixel #090807 outline around the whole silhouette, no anti-aliasing against the background. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Same family as the attached item and spell icons (same outline, same 5-tone shading, same chunky pixel size, same lightning blue as the current lightning icons). Same style as the attached approved Lord of Thunder icon: these six icons are one set.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] 16x16 exactos (x3 = 48x48)
- [ ] Se entiende qué hace a 48x48
- [ ] Contorno #090807 de 1 px
- [ ] Del mismo juego que los otros cinco (mismo azul, mismo trazo)

## Lote 8: magia de fuego (primero F00; FUEGO.md)

### F00 · `fuego_concept_v2.png` · Concepto de la magia de fuego en el juego (decide color y aspecto) (ANCLA)

- **Estado:** pendiente
- **Original:** `nuevo (magia de fuego)`
- **Va a:** (no va al juego: es la imagen con la que el dueño decide el aspecto y el color del lote)
- **Pedir:** lienzo 16:9 (como la captura adjunta); repintar encima de la captura
- **Adjuntar:** `reference/rayo/scene_base.png`, `reference/fuego/scene_guide.png`, `reference/style_board.png`, `incoming/rayo_concept_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Paint over the attached game screenshot (scene_base.png) to make an in-game CONCEPT FRAME of the FUEGO magic. Keep the scene, the camera angle, the ground, the characters and the HUD exactly as they are. The attached scene_guide.png shows with green marks where each effect goes (the green marks themselves are not drawn): 1) a roaring FLAMETHROWER blast (the green cone) pouring out of the hero's hand onto the first enemy, 2) a big FIREBALL (the green line ending in a circle) that has already passed through two enemies, grown bigger and is about to burst, 3) EMBERS: tongues of flame erupting from the ground inside the green ellipse on the right, burning the enemy standing there, 4) the FURNACE: a glowing circle of heat and molten cracks on the ground under the hero (the ellipse around the hero), 5) the hero wrapped in fire (the box), leaving a TRAIL of small flames on the ground behind (the small squares), 6) the enemies that were hit are burning, with flames licking up their bodies. Colors of the magic: #3a0c05 #7a1d08 #c2410e #f2861f #ffd36b, and it lights the ground around it a little with those same colors in dithered pixel-art steps. It must look like REAL hand-drawn FIRE, not a soft blob and not smoke: licking tongues of flame with sharp, curling tips that split and flicker upward, a white-hot core at the base of each tongue stepping down through the fire colors to the ragged tips and the loose embers that break off. Bold readable shapes, crisp edges. Same chunky pixel art as the screenshot (one art pixel = 2x2 image pixels): hard edges and dithering, no smooth glow, no bloom, no lens flare, no motion blur. No text.
```

**Criterios de aceptación:**

- [ ] Es la misma escena y cámara del juego, con los efectos en su sitio
- [ ] Del mismo juego que el concepto del rayo (R00): mismo píxel, mismo tramado
- [ ] Con esta imagen el dueño elige el color (si cambia, se reescribe la rampa del lote)

### F01k · `fx_flame_jet_key_v2.png` · Llamarada (clic izquierdo): fotograma clave

- **Estado:** pendiente
- **Original:** `nuevo (magia de fuego)`
- **Va a:** `assets_v2/fx/fuego/fx_flame_jet_key.png`
- **Pedir:** lienzo 21:9 (1536x672); dibujo de 128x48 píxeles a bloques de 10
- **Postproceso:** 128x48, modo `index`
- **Por qué así:** Se pone delante de la mano, girado hacia donde apuntas; el juego la estira con el alcance.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`, `reference/fuego/flame_jet_guide.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw the peak moment of a FLAMETHROWER blast pouring out to the right: it leaves the hand at the middle of the left edge (the green mark in the guide) as a narrow white-hot jet, and widens to the right into a turbulent cone of licking flame tongues about 40 art pixels tall at the right end, where it breaks into ragged tongues and loose embers. It must look like REAL hand-drawn FIRE, not a soft blob and not smoke: licking tongues of flame with sharp, curling tips that split and flicker upward, a #fafafa white-hot core at the base of each tongue, then #c8c8c8 and #969696, and #646464/#323232 only at the ragged tips and the loose embers that break off. Bold readable shapes, crisp edges. The bright green #00FF00 marks in the attached guide image are ONLY guides for position and scale: never draw them, and never draw anything green. Pixel art drawn on an exact 128x48 art-pixel grid and shown enlarged: every art pixel is one solid square block of 10x10 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Sale de la mitad del borde izquierdo y se abre hacia la derecha
- [ ] Lenguas de fuego, no una nube

### F01 · `fx_flame_jet_v2.png` · Llamarada: 4 fotogramas en bucle

- **Estado:** pendiente
- **Original:** `nuevo (magia de fuego)`
- **Va a:** `assets_v2/fx/fuego/fx_flame_jet.png`
- **Pedir:** lienzo 2:3 (832x1248); rejilla 1x4 de celdas de 128x48 píxeles a bloques de 6
- **Postproceso:** 512x48, modo `index`; rejilla 1x4 de 4 fotogramas de 128x48 → tira horizontal
- **Por qué así:** Pieza en grises: el juego la colorea con la rampa del fuego (y con la de otro color si hace falta).
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `incoming/fx_flame_jet_key_v2.png`, `reference/rayo/scene_base.png`, `reference/fuego/flame_jet_guide.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 4-frame LOOPING animation of the flamethrower blast from the attached keyframe, the 4 frames stacked in one column: the jet always leaves the hand at the middle of the left edge, and the flame tongues roll and churn to the right, changing shape every frame; frame 4 flows back into frame 1. It must look like REAL hand-drawn FIRE, not a soft blob and not smoke: licking tongues of flame with sharp, curling tips that split and flicker upward, a #fafafa white-hot core at the base of each tongue, then #c8c8c8 and #969696, and #646464/#323232 only at the ragged tips and the loose embers that break off. Bold readable shapes, crisp edges. The bright green #00FF00 marks in the attached guide image are ONLY guides for position and scale: never draw them, and never draw anything green. A 4-frame animation laid out as a 1-column x 4-row grid of equal cells, read left to right, top to bottom. Each cell is 128x48 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). The grid fills the WHOLE image edge to edge with no outer margin (the image is cut into equal cells by position, so every cell must sit exactly in its slot). Pixel art drawn on an exact 128x192 art-pixel grid and shown enlarged: every art pixel is one solid square block of 6x6 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor. The attached keyframe is the brightest, biggest moment of this animation: reuse its exact shapes, pixel size and style, and build the other frames from it (growing in, then breaking apart and fading out by shrinking and getting darker).
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] El origen (mitad del borde izquierdo) es el mismo en los 4
- [ ] Hace bucle
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### F02k · `fx_fireball_key_v2.png` · Bola de fuego (clic derecho): fotograma clave

- **Estado:** pendiente
- **Original:** `nuevo (magia de fuego)`
- **Va a:** `assets_v2/fx/fuego/fx_fireball_key.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 48x48 píxeles a bloques de 20
- **Postproceso:** 48x48, modo `index`
- **Por qué así:** Fotograma clave primero.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a FIREBALL flying to the RIGHT: a round, dense white-hot core about 18 art pixels across, wrapped in swirling flame, with a tail of flame tongues and embers streaming back to the LEFT. It must look like REAL hand-drawn FIRE, not a soft blob and not smoke: licking tongues of flame with sharp, curling tips that split and flicker upward, a #fafafa white-hot core at the base of each tongue, then #c8c8c8 and #969696, and #646464/#323232 only at the ragged tips and the loose embers that break off. Bold readable shapes, crisp edges. Pixel art drawn on an exact 48x48 art-pixel grid and shown enlarged: every art pixel is one solid square block of 20x20 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Bola redonda con cola hacia la izquierda
- [ ] Núcleo blanco y denso

### F02 · `fx_fireball_v2.png` · Bola de fuego: 4 fotogramas en bucle

- **Estado:** pendiente
- **Original:** `nuevo (magia de fuego)`
- **Va a:** `assets_v2/fx/fuego/fx_fireball.png`
- **Pedir:** lienzo 1:1 (1024x1024); rejilla 2x2 de celdas de 48x48 píxeles a bloques de 10
- **Postproceso:** 192x48, modo `index`; rejilla 2x2 de 4 fotogramas de 48x48 → tira horizontal
- **Por qué así:** Pieza en grises: el juego la colorea con la rampa del fuego (y con la de otro color si hace falta). Crece cuantos más enemigos atraviesa (la escala la pone el juego); al pasarse del límite explota con la explosión E03.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `incoming/fx_fireball_key_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 4-frame LOOPING animation of the fireball from the attached keyframe, in a 2x2 grid: the core boils and the tail flickers and sheds embers, frame 4 flows back into frame 1. The ball stays the same size and in the same place in every cell. It must look like REAL hand-drawn FIRE, not a soft blob and not smoke: licking tongues of flame with sharp, curling tips that split and flicker upward, a #fafafa white-hot core at the base of each tongue, then #c8c8c8 and #969696, and #646464/#323232 only at the ragged tips and the loose embers that break off. Bold readable shapes, crisp edges. A 4-frame animation laid out as a 2-column x 2-row grid of equal cells, read left to right, top to bottom. Each cell is 48x48 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). Pixel art drawn on an exact 96x96 art-pixel grid and shown enlarged: every art pixel is one solid square block of 10x10 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor. The attached keyframe is the brightest, biggest moment of this animation: reuse its exact shapes, pixel size and style, and build the other frames from it (growing in, then breaking apart and fading out by shrinking and getting darker).
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Hace bucle
- [ ] Mismo tamaño en los 4
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### F03 · `fx_eruption_v2.png` · Ascuas: llama que sale del suelo (4 fotogramas)

- **Estado:** pendiente
- **Original:** `nuevo (magia de fuego)`
- **Va a:** `assets_v2/fx/fuego/fx_eruption.png`
- **Pedir:** lienzo 3:4 (864x1184); rejilla 2x2 de celdas de 48x64 píxeles a bloques de 6
- **Postproceso:** 192x64, modo `index`; rejilla 2x2 de 4 fotogramas de 48x64 → tira horizontal
- **Por qué así:** Pieza en grises: el juego la colorea con la rampa del fuego (y con la de otro color si hace falta). El hechizo Ascuas pone muchas en su zona, cada una a su ritmo.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`, `reference/fuego/eruption_guide.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 4-frame animation of a TONGUE OF FIRE ERUPTING FROM THE GROUND, in a 2x2 grid, its base always at the bottom center of the cell (the green mark in the guide): frame 1 a burst of sparks and a short flame breaking out of the ground, frame 2 a tall twisting pillar of flame (about 56 art pixels), frame 3 the pillar splitting into tongues and embers, frame 4 small dying flames and rising embers. It must look like REAL hand-drawn FIRE, not a soft blob and not smoke: licking tongues of flame with sharp, curling tips that split and flicker upward, a #fafafa white-hot core at the base of each tongue, then #c8c8c8 and #969696, and #646464/#323232 only at the ragged tips and the loose embers that break off. Bold readable shapes, crisp edges. The bright green #00FF00 marks in the attached guide image are ONLY guides for position and scale: never draw them, and never draw anything green. A 4-frame animation laid out as a 2-column x 2-row grid of equal cells, read left to right, top to bottom. Each cell is 48x64 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). The grid fills the WHOLE image edge to edge with no outer margin (the image is cut into equal cells by position, so every cell must sit exactly in its slot). Pixel art drawn on an exact 96x128 art-pixel grid and shown enlarged: every art pixel is one solid square block of 6x6 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] La base está en el mismo sitio en los 4
- [ ] Sube del suelo
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### F04 · `fx_scorch_v2.png` · Suelo quemado (ascuas, rastro de fuego, explosiones)

- **Estado:** pendiente
- **Original:** `nuevo (magia de fuego)`
- **Va a:** `assets_v2/fx/fuego/fx_scorch.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 64x64 píxeles a bloques de 16
- **Postproceso:** 64x64, modo `index`
- **Por qué así:** Calco en el suelo: los grises dicen cuándo aparece cada trozo.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a patch of BURNT GROUND: an irregular blackened scorch with glowing cracks and a few smouldering embers. Use the greys as TIME, not as light: the center is #fafafa and the scorch gets darker toward its ragged edge, down to #323232 (the game spreads it outward from the center, then lets it cool down). Seen from directly above, lying flat on the ground (top-down, perfectly circular / symmetric, no perspective): the game squashes it into the isometric view by itself. Pixel art drawn on an exact 64x64 art-pixel grid and shown enlarged: every art pixel is one solid square block of 16x16 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Del centro al borde va de claro a oscuro
- [ ] No toca el borde

### F05 · `fx_furnace_v2.png` · Horno: círculo de calor en el suelo

- **Estado:** pendiente
- **Original:** `nuevo (magia de fuego)`
- **Va a:** `assets_v2/fx/fuego/fx_furnace.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 128x128 píxeles a bloques de 8
- **Postproceso:** 128x128, modo `index`
- **Por qué así:** Pieza en grises: el juego la colorea con la rampa del fuego (y con la de otro color si hace falta). Se tumba en el suelo y el juego lo hace latir mientras dura (tú y tus aliados corréis más, los enemigos van lentos y pierden vida).
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw the ground circle of the FURNACE spell: a circle of radius 60 art pixels of red-hot ground, its rim a ring of molten cracks and short flame tongues pointing outward, and inside a web of glowing lava cracks over dark cooled crust. Here the greys ARE heat: #fafafa in the hottest cracks and the rim flames, #323232 in the cooled crust between the cracks. Seen from directly above, lying flat on the ground (top-down, perfectly circular / symmetric, no perspective): the game squashes it into the isometric view by itself. Pixel art drawn on an exact 128x128 art-pixel grid and shown enlarged: every art pixel is one solid square block of 8x8 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Círculo perfecto visto desde arriba
- [ ] Grietas de lava, no un disco liso

### F06 · `fx_aura_fire_lord_v2.png` · Aura de Lord of Fire (bufo): 4 fotogramas en bucle

- **Estado:** pendiente
- **Original:** `nuevo (magia de fuego)`
- **Va a:** `assets_v2/fx/fuego/fx_aura_fire_lord.png`
- **Pedir:** lienzo 21:9 (1536x672); rejilla 4x1 de celdas de 48x84 píxeles a bloques de 8
- **Postproceso:** 192x84, modo `index`; rejilla 4x1 de 4 fotogramas de 48x84 → tira horizontal
- **Por qué así:** Pieza en grises: el juego la colorea con la rampa del fuego (y con la de otro color si hace falta). Va con el héroe mientras dura el bufo; deja detrás el rastro de fuego (llamas P11/F03 sobre el suelo quemado F04).
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`, `reference/rayo/aura_guide.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 4-frame LOOPING animation of the LORD OF FIRE aura, in 4 tall cells in one row: the character is WRAPPED IN FIRE and immune to harm. The dark green silhouette in the attached guide is where the character stands, at that exact size and place in every cell (leave the silhouette area magenta except where a flame passes in front of the body). Tall flame tongues rise around the whole body from the feet to above the head, a ring of fire licks around the feet, embers rise; the flames climb and change every frame, frame 4 flows back into frame 1. It must look like REAL hand-drawn FIRE, not a soft blob and not smoke: licking tongues of flame with sharp, curling tips that split and flicker upward, a #fafafa white-hot core at the base of each tongue, then #c8c8c8 and #969696, and #646464/#323232 only at the ragged tips and the loose embers that break off. Bold readable shapes, crisp edges. The bright green #00FF00 marks in the attached guide image are ONLY guides for position and scale: never draw them, and never draw anything green. A 4-frame animation laid out as a 4-column x 1-row grid of equal cells, read left to right, top to bottom. Each cell is 48x84 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). The grid fills the WHOLE image edge to edge with no outer margin (the image is cut into equal cells by position, so every cell must sit exactly in its slot). Pixel art drawn on an exact 192x84 art-pixel grid and shown enlarged: every art pixel is one solid square block of 8x8 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] El hueco del personaje coincide con la guía en los 4
- [ ] Poderosa: el fuego lo envuelve entero
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### F07 · `fx_aura_burning_v2.png` · Enemigo ardiendo (estado quemado): 4 fotogramas en bucle

- **Estado:** pendiente
- **Original:** `nuevo (magia de fuego)`
- **Va a:** `assets_v2/fx/fuego/fx_aura_burning.png`
- **Pedir:** lienzo 21:9 (1536x672); rejilla 4x1 de celdas de 48x84 píxeles a bloques de 8
- **Postproceso:** 192x84, modo `index`; rejilla 4x1 de 4 fotogramas de 48x84 → tira horizontal
- **Por qué así:** Pieza en grises: el juego la colorea con la rampa del fuego (y con la de otro color si hace falta). Se escala al tamaño de cada bicho. Junto con las ascuas F10 es el estado 'quemado' (el que se calcina).
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`, `reference/rayo/aura_guide.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 4-frame LOOPING animation of an enemy who is ON FIRE, in 4 tall cells in one row: the dark green silhouette in the attached guide is the body, at that exact size and place in every cell. Ragged flames cling to the body and lick upward from the shoulders, arms, back and legs (draw them over the silhouette area, the silhouette itself stays magenta), with thin smoke-like dark tips and embers flying off. Smaller and messier than a heroic aura: it hurts. It must look like REAL hand-drawn FIRE, not a soft blob and not smoke: licking tongues of flame with sharp, curling tips that split and flicker upward, a #fafafa white-hot core at the base of each tongue, then #c8c8c8 and #969696, and #646464/#323232 only at the ragged tips and the loose embers that break off. Bold readable shapes, crisp edges. The bright green #00FF00 marks in the attached guide image are ONLY guides for position and scale: never draw them, and never draw anything green. A 4-frame animation laid out as a 4-column x 1-row grid of equal cells, read left to right, top to bottom. Each cell is 48x84 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). The grid fills the WHOLE image edge to edge with no outer margin (the image is cut into equal cells by position, so every cell must sit exactly in its slot). Pixel art drawn on an exact 192x84 art-pixel grid and shown enlarged: every art pixel is one solid square block of 8x8 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Las llamas van pegadas al cuerpo
- [ ] Más pequeña y desordenada que F06
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### F08 · `fx_calcine_v2.png` · Calcinar: estallido (4 fotogramas)

- **Estado:** pendiente
- **Original:** `nuevo (magia de fuego)`
- **Va a:** `assets_v2/fx/fuego/fx_calcine.png`
- **Pedir:** lienzo 1:1 (1024x1024); rejilla 2x2 de celdas de 32x32 píxeles a bloques de 16
- **Postproceso:** 128x32, modo `index`; rejilla 2x2 de 4 fotogramas de 32x32 → tira horizontal
- **Por qué así:** Pieza en grises: el juego la colorea con la rampa del fuego (y con la de otro color si hace falta).
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 4-frame animation of a CALCINE burst (an enemy that was already burning gets hit by fire again), in a 2x2 grid: frame 1 a white-hot flash, frame 2 a jagged burst of flame and sparks, frame 3 the flames breaking into flying embers and flakes of ash, frame 4 drifting ash and a couple of embers. It must look like REAL hand-drawn FIRE, not a soft blob and not smoke: licking tongues of flame with sharp, curling tips that split and flicker upward, a #fafafa white-hot core at the base of each tongue, then #c8c8c8 and #969696, and #646464/#323232 only at the ragged tips and the loose embers that break off. Bold readable shapes, crisp edges. A 4-frame animation laid out as a 2-column x 2-row grid of equal cells, read left to right, top to bottom. Each cell is 32x32 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). Pixel art drawn on an exact 64x64 art-pixel grid and shown enlarged: every art pixel is one solid square block of 16x16 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Explota desde el centro
- [ ] Acaba en ceniza
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### F09 · `fx_trail_fire_v2.png` · Estela del arma imbuida de fuego (Queen of Fire)

- **Estado:** pendiente
- **Original:** `src/combat/fx/shaders/fx_trail.gdshader`
- **Va a:** `assets_v2/fx/fuego/fx_trail_fire.png`
- **Pedir:** lienzo 21:9 (1536x672); dibujo de 128x16 píxeles a bloques de 11
- **Postproceso:** 128x16, modo `index`
- **Por qué así:** Como E07: la estela sigue siendo código y esta textura le da el trazo de fuego.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a horizontal texture strip for the swing trail of a weapon wrapped in fire: the RIGHT end the newest part (white-hot, dense, the full 16 rows), and toward the LEFT the trail breaks into flame tongues curling UPWARD and loose embers until it vanishes at the left end. It must look like REAL hand-drawn FIRE, not a soft blob and not smoke: licking tongues of flame with sharp, curling tips that split and flicker upward, a #fafafa white-hot core at the base of each tongue, then #c8c8c8 and #969696, and #646464/#323232 only at the ragged tips and the loose embers that break off. Bold readable shapes, crisp edges. Pixel art drawn on an exact 128x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 11x11 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Derecha clara y llena, izquierda rota en lenguas
- [ ] Se lee bien estirada x4 en horizontal

### F10 · `fx_embers_v2.png` · Ascuas y ceniza: 12 variantes

- **Estado:** pendiente
- **Original:** `nuevo (magia de fuego)`
- **Va a:** `assets_v2/fx/fuego/fx_embers.png`
- **Pedir:** lienzo 4:3 (1184x864); rejilla 4x3 de celdas de 16x16 píxeles a bloques de 18
- **Postproceso:** 192x16, modo `index`; rejilla 4x3 de 12 fotogramas de 16x16 → tira horizontal
- **Por qué así:** Sprite suelto en grises: lo usan las CPUParticles3D actuales (cuadrado que mira a la cámara) y el shader lo colorea con la rampa del efecto. Un dibujo vale para todos los colores; el movimiento sigue en Godot, que es más limpio que animarlo a mano. Salen del arma imbuida, de los quemados, del aura y de las explosiones.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw TWELVE different tiny fire particles, each in its own 16x16 cell: glowing embers (2-4 art pixels), sparks with a short tail, flakes of ash, tiny flame tongues, little curls of hot smoke. It must look like REAL hand-drawn FIRE, not a soft blob and not smoke: licking tongues of flame with sharp, curling tips that split and flicker upward, a #fafafa white-hot core at the base of each tongue, then #c8c8c8 and #969696, and #646464/#323232 only at the ragged tips and the loose embers that break off. Bold readable shapes, crisp edges. 12 separate variants (not an animation) laid out as a 4-column x 3-row grid of equal cells, read left to right, top to bottom. Each cell is 16x16 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). The grid fills the WHOLE image edge to edge with no outer margin (the image is cut into equal cells by position, so every cell must sit exactly in its slot). Pixel art drawn on an exact 64x48 art-pixel grid and shown enlarged: every art pixel is one solid square block of 18x18 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] 12 formas distintas
- [ ] Pequeñas y legibles
- [ ] Los 12 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### F11k · `fx_hand_fire_key_v2.png` · Fuego en la mano: fotograma clave

- **Estado:** pendiente
- **Original:** `nuevo (magia de fuego)`
- **Va a:** `assets_v2/fx/fuego/fx_hand_fire_key.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 32x32 píxeles a bloques de 28
- **Postproceso:** 32x32, modo `index`
- **Por qué así:** Fotograma clave primero.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a ball of FIRE held in the hand while casting: a round white-hot core about 12 art pixels across with flame tongues swirling around it and rising above it, and a few embers. It must look like REAL hand-drawn FIRE, not a soft blob and not smoke: licking tongues of flame with sharp, curling tips that split and flicker upward, a #fafafa white-hot core at the base of each tongue, then #c8c8c8 and #969696, and #646464/#323232 only at the ragged tips and the loose embers that break off. Bold readable shapes, crisp edges. Pixel art drawn on an exact 32x32 art-pixel grid and shown enlarged: every art pixel is one solid square block of 28x28 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Bola de fuego con lenguas hacia arriba

### F11 · `fx_hand_fire_v2.png` · Fuego en la mano: 4 fotogramas en bucle

- **Estado:** pendiente
- **Original:** `nuevo (magia de fuego)`
- **Va a:** `assets_v2/fx/fuego/fx_hand_fire.png`
- **Pedir:** lienzo 1:1 (1024x1024); rejilla 2x2 de celdas de 32x32 píxeles a bloques de 16
- **Postproceso:** 128x32, modo `index`; rejilla 2x2 de 4 fotogramas de 32x32 → tira horizontal
- **Por qué así:** Tira de fotogramas: en los momentos grandes compensa una animación dibujada. Primero el fotograma clave y luego la tira con él de referencia; se reproduce sobre un cuadrado que mira a la cámara y se colorea con la rampa del efecto. Va pegada a la mano mientras lanzas.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `incoming/fx_hand_fire_key_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 4-frame LOOPING animation of the fire in the hand from the attached keyframe, in a 2x2 grid: the tongues swirl and rise, frame 4 flows back into frame 1. Same size in every frame. It must look like REAL hand-drawn FIRE, not a soft blob and not smoke: licking tongues of flame with sharp, curling tips that split and flicker upward, a #fafafa white-hot core at the base of each tongue, then #c8c8c8 and #969696, and #646464/#323232 only at the ragged tips and the loose embers that break off. Bold readable shapes, crisp edges. A 4-frame animation laid out as a 2-column x 2-row grid of equal cells, read left to right, top to bottom. Each cell is 32x32 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). Pixel art drawn on an exact 64x64 art-pixel grid and shown enlarged: every art pixel is one solid square block of 16x16 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor. The attached keyframe is the brightest, biggest moment of this animation: reuse its exact shapes, pixel size and style, and build the other frames from it (growing in, then breaking apart and fading out by shrinking and getting darker).
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Hace bucle
- [ ] Mismo tamaño en los 4
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### FI01 · `icon_spell_fire_lord_v2.png` · Icono: Lord of Fire (bufo) (ANCLA)

- **Estado:** pendiente
- **Original:** `nuevo (hechizo de fuego)`
- **Va a:** `assets_v2/ui/icons/spells/icon_spell_fire_lord.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56 (el juego lo pone a 48x48, x3)
- **Postproceso:** 48x48, modo `icon`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/upscaled/fireball_x16.png`, `reference/upscaled/shield_round_x16.png`, `reference/upscaled/fire_bolt_x16.png`, `incoming/icon_spell_lord_thunder_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a spell icon for LORD OF FIRE, a buff that wraps the caster in fire, makes him immune and leaves a trail of flames: a spiky crown made of flame tongues on a small blazing ring of fire. Centered, using about 14 of the 16 art pixels in each direction, readable at a glance. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; steel #1a1918 #2d2a27 #4a4540 #736b61 #aaa194 plus the highlight #d5e6f4; leather/wood #1e120a #3a2414 #5b3a20 #81572f #ad8150; fire #3a0c05 #7a1d08 #c2410e #f2861f #ffd36b; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66. 5-tone ramps, light from the top-left, a 1-art-pixel #090807 outline around the whole silhouette, no anti-aliasing against the background. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Same family as the attached lightning spell icon (Lord of Thunder): same outline, same 5-tone shading, same chunky pixel size; this school uses its own color ramp.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] 16x16 exactos (x3 = 48x48)
- [ ] Se entiende qué hace a 48x48
- [ ] Contorno #090807 de 1 px
- [ ] Del mismo juego que los iconos del rayo y que los otros cinco

### FI02 · `icon_spell_fire_queen_v2.png` · Icono: Queen of Fire (imbuir el arma)

- **Estado:** pendiente
- **Original:** `nuevo (hechizo de fuego)`
- **Va a:** `assets_v2/ui/icons/spells/icon_spell_fire_queen.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56 (el juego lo pone a 48x48, x3)
- **Postproceso:** 48x48, modo `icon`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/upscaled/fireball_x16.png`, `reference/upscaled/shield_round_x16.png`, `reference/upscaled/fire_bolt_x16.png`, `incoming/icon_spell_lord_thunder_v2.png`, `incoming/icon_spell_fire_lord_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a spell icon for QUEEN OF FIRE, the weapons burn and enemies they kill explode: a steel sword pointing up with its blade wrapped in flames and a small burst of fire at the tip. Centered, using about 14 of the 16 art pixels in each direction, readable at a glance. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; steel #1a1918 #2d2a27 #4a4540 #736b61 #aaa194 plus the highlight #d5e6f4; leather/wood #1e120a #3a2414 #5b3a20 #81572f #ad8150; fire #3a0c05 #7a1d08 #c2410e #f2861f #ffd36b; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66. 5-tone ramps, light from the top-left, a 1-art-pixel #090807 outline around the whole silhouette, no anti-aliasing against the background. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Same family as the attached lightning spell icon (Lord of Thunder): same outline, same 5-tone shading, same chunky pixel size; this school uses its own color ramp. Same style as the attached approved first icon of this school: these six icons are one set.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] 16x16 exactos (x3 = 48x48)
- [ ] Se entiende qué hace a 48x48
- [ ] Contorno #090807 de 1 px
- [ ] Del mismo juego que los iconos del rayo y que los otros cinco

### FI03 · `icon_spell_flame_jet_v2.png` · Icono: Llamarada (clic izquierdo)

- **Estado:** pendiente
- **Original:** `nuevo (hechizo de fuego)`
- **Va a:** `assets_v2/ui/icons/spells/icon_spell_flame_jet.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56 (el juego lo pone a 48x48, x3)
- **Postproceso:** 48x48, modo `icon`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/upscaled/fireball_x16.png`, `reference/upscaled/shield_round_x16.png`, `reference/upscaled/fire_bolt_x16.png`, `incoming/icon_spell_lord_thunder_v2.png`, `incoming/icon_spell_fire_lord_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a spell icon for FLAMETHROWER, a blast of fire pouring forward from an open hand: a widening cone of flame shooting from the bottom-left to the top-right. Centered, using about 14 of the 16 art pixels in each direction, readable at a glance. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; steel #1a1918 #2d2a27 #4a4540 #736b61 #aaa194 plus the highlight #d5e6f4; leather/wood #1e120a #3a2414 #5b3a20 #81572f #ad8150; fire #3a0c05 #7a1d08 #c2410e #f2861f #ffd36b; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66. 5-tone ramps, light from the top-left, a 1-art-pixel #090807 outline around the whole silhouette, no anti-aliasing against the background. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Same family as the attached lightning spell icon (Lord of Thunder): same outline, same 5-tone shading, same chunky pixel size; this school uses its own color ramp. Same style as the attached approved first icon of this school: these six icons are one set.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] 16x16 exactos (x3 = 48x48)
- [ ] Se entiende qué hace a 48x48
- [ ] Contorno #090807 de 1 px
- [ ] Del mismo juego que los iconos del rayo y que los otros cinco

### FI04 · `icon_spell_fireball_v2.png` · Icono: Bola de fuego (clic derecho)

- **Estado:** pendiente
- **Original:** `nuevo (hechizo de fuego)`
- **Va a:** `assets_v2/ui/icons/spells/icon_spell_fireball.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56 (el juego lo pone a 48x48, x3)
- **Postproceso:** 48x48, modo `icon`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/upscaled/fireball_x16.png`, `reference/upscaled/shield_round_x16.png`, `reference/upscaled/fire_bolt_x16.png`, `incoming/icon_spell_lord_thunder_v2.png`, `incoming/icon_spell_fire_lord_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a spell icon for FIREBALL that grows as it passes through enemies: a big round fireball flying to the top-right with a flaming tail, and a smaller one behind it. Centered, using about 14 of the 16 art pixels in each direction, readable at a glance. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; steel #1a1918 #2d2a27 #4a4540 #736b61 #aaa194 plus the highlight #d5e6f4; leather/wood #1e120a #3a2414 #5b3a20 #81572f #ad8150; fire #3a0c05 #7a1d08 #c2410e #f2861f #ffd36b; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66. 5-tone ramps, light from the top-left, a 1-art-pixel #090807 outline around the whole silhouette, no anti-aliasing against the background. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Same family as the attached lightning spell icon (Lord of Thunder): same outline, same 5-tone shading, same chunky pixel size; this school uses its own color ramp. Same style as the attached approved first icon of this school: these six icons are one set.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] 16x16 exactos (x3 = 48x48)
- [ ] Se entiende qué hace a 48x48
- [ ] Contorno #090807 de 1 px
- [ ] Del mismo juego que los iconos del rayo y que los otros cinco

### FI05 · `icon_spell_embers_v2.png` · Icono: Ascuas (llamas del suelo)

- **Estado:** pendiente
- **Original:** `nuevo (hechizo de fuego)`
- **Va a:** `assets_v2/ui/icons/spells/icon_spell_embers.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56 (el juego lo pone a 48x48, x3)
- **Postproceso:** 48x48, modo `icon`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/upscaled/fireball_x16.png`, `reference/upscaled/shield_round_x16.png`, `reference/upscaled/fire_bolt_x16.png`, `incoming/icon_spell_lord_thunder_v2.png`, `incoming/icon_spell_fire_lord_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a spell icon for EMBERS, tongues of flame erupting from the ground: three flames bursting up from a cracked glowing patch of ground. Centered, using about 14 of the 16 art pixels in each direction, readable at a glance. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; steel #1a1918 #2d2a27 #4a4540 #736b61 #aaa194 plus the highlight #d5e6f4; leather/wood #1e120a #3a2414 #5b3a20 #81572f #ad8150; fire #3a0c05 #7a1d08 #c2410e #f2861f #ffd36b; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66. 5-tone ramps, light from the top-left, a 1-art-pixel #090807 outline around the whole silhouette, no anti-aliasing against the background. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Same family as the attached lightning spell icon (Lord of Thunder): same outline, same 5-tone shading, same chunky pixel size; this school uses its own color ramp. Same style as the attached approved first icon of this school: these six icons are one set.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] 16x16 exactos (x3 = 48x48)
- [ ] Se entiende qué hace a 48x48
- [ ] Contorno #090807 de 1 px
- [ ] Del mismo juego que los iconos del rayo y que los otros cinco

### FI06 · `icon_spell_furnace_v2.png` · Icono: Horno (zona de calor)

- **Estado:** pendiente
- **Original:** `nuevo (hechizo de fuego)`
- **Va a:** `assets_v2/ui/icons/spells/icon_spell_furnace.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56 (el juego lo pone a 48x48, x3)
- **Postproceso:** 48x48, modo `icon`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/upscaled/fireball_x16.png`, `reference/upscaled/shield_round_x16.png`, `reference/upscaled/fire_bolt_x16.png`, `incoming/icon_spell_lord_thunder_v2.png`, `incoming/icon_spell_fire_lord_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a spell icon for FURNACE, a circle of heat on the ground: a glowing ring of molten cracks seen slightly from above with heat waves rising from it. Centered, using about 14 of the 16 art pixels in each direction, readable at a glance. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; steel #1a1918 #2d2a27 #4a4540 #736b61 #aaa194 plus the highlight #d5e6f4; leather/wood #1e120a #3a2414 #5b3a20 #81572f #ad8150; fire #3a0c05 #7a1d08 #c2410e #f2861f #ffd36b; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66. 5-tone ramps, light from the top-left, a 1-art-pixel #090807 outline around the whole silhouette, no anti-aliasing against the background. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Same family as the attached lightning spell icon (Lord of Thunder): same outline, same 5-tone shading, same chunky pixel size; this school uses its own color ramp. Same style as the attached approved first icon of this school: these six icons are one set.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] 16x16 exactos (x3 = 48x48)
- [ ] Se entiende qué hace a 48x48
- [ ] Contorno #090807 de 1 px
- [ ] Del mismo juego que los iconos del rayo y que los otros cinco

## Lote 9: magia de hielo (primero G00; HIELO.md)

### G00 · `hielo_concept_v2.png` · Concepto de la magia de hielo en el juego (decide color y aspecto) (ANCLA)

- **Estado:** pendiente
- **Original:** `nuevo (magia de hielo)`
- **Va a:** (no va al juego: es la imagen con la que el dueño decide el aspecto y el color del lote)
- **Pedir:** lienzo 16:9 (como la captura adjunta); repintar encima de la captura
- **Adjuntar:** `reference/rayo/scene_base.png`, `reference/hielo/scene_guide.png`, `reference/style_board.png`, `incoming/rayo_concept_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Paint over the attached game screenshot (scene_base.png) to make an in-game CONCEPT FRAME of the HIELO magic. Keep the scene, the camera angle, the ground, the characters and the HUD exactly as they are. The attached scene_guide.png shows with green marks where each effect goes (the green marks themselves are not drawn): 1) a volley of tiny, super fast ICICLES (the short green dashes) shooting from the hero's hand, 2) a BLIZZARD (the big green ellipse): snow and ice swirling in a circle over the enemies, the ground under it frosted, 3) a charged ICE BEAM (the thick green line): a straight crystalline beam from the hand to the elf on the right, freezing him, 4) a FROZEN enemy encased in a block of ice (the box on the right), 5) an ICE MINION (the box on the left): a copy of the hero made of ice, fighting at his side, 6) the hero wrapped in an ice aura (the box in the middle), sliding on a streak of ice (the line behind him). Colors of the magic: #0f2433 #2a5d7a #5fa9c9 #a8e1ef #eefcff, and it lights the ground around it a little with those same colors in dithered pixel-art steps. It must look like REAL ICE: hard crystalline shapes with straight edges, flat facets and sharp points, clean cracks, never soft, round or blobby. Each facet is one flat ice color, brightest on the edges that catch the light. Crisp edges. Same chunky pixel art as the screenshot (one art pixel = 2x2 image pixels): hard edges and dithering, no smooth glow, no bloom, no lens flare, no motion blur. No text.
```

**Criterios de aceptación:**

- [ ] Es la misma escena y cámara del juego, con los efectos en su sitio
- [ ] Del mismo juego que el concepto del rayo (R00): mismo píxel, mismo tramado
- [ ] Con esta imagen el dueño elige el color (si cambia, se reescribe la rampa del lote)

### G01 · `fx_icicle_v2.png` · Estalactita (clic izquierdo e imbuición): 4 variantes

- **Estado:** pendiente
- **Original:** `nuevo (magia de hielo)`
- **Va a:** `assets_v2/fx/hielo/fx_icicle.png`
- **Pedir:** lienzo 2:3 (832x1248); rejilla 1x4 de celdas de 32x12 píxeles a bloques de 26
- **Postproceso:** 128x12, modo `index`; rejilla 1x4 de 4 fotogramas de 32x12 → tira horizontal
- **Por qué así:** Pieza en grises: el juego la colorea con la rampa del hielo. Proyectil muy rápido: cada disparo coge una variante; el juego la gira hacia donde vuela.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`, `reference/hielo/icicle_guide.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw FOUR different small ICICLE projectiles flying to the RIGHT, stacked in one column: each a sharp crystal spike about 28 art pixels long and 6-8 tall, its needle tip touching the middle of the right edge (the green mark in the guide) and a short broken frosty tail on the left. It must look like REAL ICE: hard crystalline shapes with straight edges, flat facets and sharp points, clean cracks, never soft, round or blobby. Each facet is a flat grey: #fafafa on the edges that catch the light (top-left), #c8c8c8 and #969696 on the faces, #646464 and #323232 in the deep cracks and the far side. Crisp edges. The bright green #00FF00 marks in the attached guide image are ONLY guides for position and scale: never draw them, and never draw anything green. 4 separate variants (not an animation) laid out as a 1-column x 4-row grid of equal cells, read left to right, top to bottom. Each cell is 32x12 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). The grid fills the WHOLE image edge to edge with no outer margin (the image is cut into equal cells by position, so every cell must sit exactly in its slot). Pixel art drawn on an exact 32x48 art-pixel grid and shown enlarged: every art pixel is one solid square block of 26x26 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Las 4 apuntan a la derecha con la punta en la mitad del borde
- [ ] Cristal anguloso, no una gota
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### G02 · `fx_ice_shatter_v2.png` · Hielo que se rompe: 4 fotogramas (impacto de la estalactita)

- **Estado:** pendiente
- **Original:** `nuevo (magia de hielo)`
- **Va a:** `assets_v2/fx/hielo/fx_ice_shatter.png`
- **Pedir:** lienzo 1:1 (1024x1024); rejilla 2x2 de celdas de 32x32 píxeles a bloques de 16
- **Postproceso:** 128x32, modo `index`; rejilla 2x2 de 4 fotogramas de 32x32 → tira horizontal
- **Por qué así:** Pieza en grises: el juego la colorea con la rampa del hielo.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 4-frame animation of a piece of ice SHATTERING on impact, in a 2x2 grid: frame 1 a bright cracked crystal, frame 2 it bursts into 6-8 angular shards flying out, frame 3 the shards smaller and further out with a puff of frost, frame 4 a few tiny glinting chips. It must look like REAL ICE: hard crystalline shapes with straight edges, flat facets and sharp points, clean cracks, never soft, round or blobby. Each facet is a flat grey: #fafafa on the edges that catch the light (top-left), #c8c8c8 and #969696 on the faces, #646464 and #323232 in the deep cracks and the far side. Crisp edges. A 4-frame animation laid out as a 2-column x 2-row grid of equal cells, read left to right, top to bottom. Each cell is 32x32 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). Pixel art drawn on an exact 64x64 art-pixel grid and shown enlarged: every art pixel is one solid square block of 16x16 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Esquirlas angulosas que salen del centro
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### G03k · `fx_ice_beam_key_v2.png` · Rayo de hielo: tramo, fotograma clave

- **Estado:** pendiente
- **Original:** `nuevo (magia de hielo)`
- **Va a:** `assets_v2/fx/hielo/fx_ice_beam_key.png`
- **Pedir:** lienzo 21:9 (1536x672); dibujo de 128x24 píxeles a bloques de 12
- **Postproceso:** 128x24, modo `index`
- **Por qué así:** El rayo de hielo es un tramo que se repite a lo largo (como el del rayo): llega justo hasta donde apuntas.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`, `reference/rayo/bolt_tile_guide.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw ONE horizontal tile of a straight ICE BEAM, 128x24 art pixels: a solid crystalline beam about 12 art pixels thick running along the middle rows (6-17), its core white and glassy with refraction streaks, its edges made of small faceted crystals, and a few frost spikes growing out of its top and bottom. The LEFT and RIGHT edges must match exactly, so copies of this tile placed side by side join into one endless beam. It must look like REAL ICE: hard crystalline shapes with straight edges, flat facets and sharp points, clean cracks, never soft, round or blobby. Each facet is a flat grey: #fafafa on the edges that catch the light (top-left), #c8c8c8 and #969696 on the faces, #646464 and #323232 in the deep cracks and the far side. Crisp edges. The bright green #00FF00 marks in the attached guide image are ONLY guides for position and scale: never draw them, and never draw anything green. Pixel art drawn on an exact 128x24 art-pixel grid and shown enlarged: every art pixel is one solid square block of 12x12 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Recto y grueso por el centro
- [ ] Los bordes izquierdo y derecho empalman

### G03 · `fx_ice_beam_v2.png` · Rayo de hielo: 4 variantes del tramo

- **Estado:** pendiente
- **Original:** `nuevo (magia de hielo)`
- **Va a:** `assets_v2/fx/hielo/fx_ice_beam.png`
- **Pedir:** lienzo 4:3 (1184x864); rejilla 1x4 de celdas de 128x24 píxeles a bloques de 8
- **Postproceso:** 512x24, modo `index`; rejilla 1x4 de 4 fotogramas de 128x24 → tira horizontal
- **Por qué así:** El juego cambia de variante cada pocos fotogramas para que el rayo tiemble; más cargado = más ancho.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `incoming/fx_ice_beam_key_v2.png`, `reference/rayo/scene_base.png`, `reference/rayo/bolt_tile_guide.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw FOUR tiles of the same ice beam from the attached keyframe, stacked in one column, each with different crystals, refraction streaks and frost spikes but the same thickness and the same position in the middle rows (6-17). The LEFT and RIGHT edges of every tile match, so any tile joins any other side by side. It must look like REAL ICE: hard crystalline shapes with straight edges, flat facets and sharp points, clean cracks, never soft, round or blobby. Each facet is a flat grey: #fafafa on the edges that catch the light (top-left), #c8c8c8 and #969696 on the faces, #646464 and #323232 in the deep cracks and the far side. Crisp edges. The bright green #00FF00 marks in the attached guide image are ONLY guides for position and scale: never draw them, and never draw anything green. 4 separate variants (not an animation) laid out as a 1-column x 4-row grid of equal cells, read left to right, top to bottom. Each cell is 128x24 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). The grid fills the WHOLE image edge to edge with no outer margin (the image is cut into equal cells by position, so every cell must sit exactly in its slot). Pixel art drawn on an exact 128x96 art-pixel grid and shown enlarged: every art pixel is one solid square block of 8x8 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor. The attached keyframe tile sets the exact thickness, pixel size and style.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Mismo grosor y altura en las 4
- [ ] Empalman sin cortes
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### G04 · `fx_ice_charge_v2.png` · Carga del rayo de hielo (en la mano): 4 fotogramas en bucle

- **Estado:** pendiente
- **Original:** `nuevo (magia de hielo)`
- **Va a:** `assets_v2/fx/hielo/fx_ice_charge.png`
- **Pedir:** lienzo 1:1 (1024x1024); rejilla 2x2 de celdas de 32x32 píxeles a bloques de 16
- **Postproceso:** 128x32, modo `index`; rejilla 2x2 de 4 fotogramas de 32x32 → tira horizontal
- **Por qué así:** Pieza en grises: el juego la colorea con la rampa del hielo. Crece mientras cargas el rayo de hielo (escala del juego) y queda en la mano al disparar.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 4-frame LOOPING animation of ICE ENERGY CHARGING in the hand, in a 2x2 grid: a small cluster of sharp crystals around a white glassy core, with tiny frost motes being pulled inward from the edges, the crystals turning and glinting each frame; frame 4 flows back into frame 1. It must look like REAL ICE: hard crystalline shapes with straight edges, flat facets and sharp points, clean cracks, never soft, round or blobby. Each facet is a flat grey: #fafafa on the edges that catch the light (top-left), #c8c8c8 and #969696 on the faces, #646464 and #323232 in the deep cracks and the far side. Crisp edges. A 4-frame animation laid out as a 2-column x 2-row grid of equal cells, read left to right, top to bottom. Each cell is 32x32 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). Pixel art drawn on an exact 64x64 art-pixel grid and shown enlarged: every art pixel is one solid square block of 16x16 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Hace bucle
- [ ] Cristales, no una bola lisa
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### G05 · `fx_frost_v2.png` · Escarcha en el suelo (ventisca, zona lenta del salto)

- **Estado:** pendiente
- **Original:** `nuevo (magia de hielo)`
- **Va a:** `assets_v2/fx/hielo/fx_frost.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 128x128 píxeles a bloques de 8
- **Postproceso:** 128x128, modo `index`
- **Por qué así:** Calco en el suelo: los grises dicen cuándo aparece cada trozo (la escarcha crece).
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a patch of FROST spreading on the ground: a roughly round patch of radius 58 art pixels of feathery frost crystals and thin ice, with ice spikes and fern-like frost branches reaching out at its edge. Use the greys as TIME, not as light: the center is #fafafa and the frost gets darker as it spreads, down to #323232 at the tips of the outer branches (the game grows it outward from the center). Seen from directly above, lying flat on the ground (top-down, perfectly circular / symmetric, no perspective): the game squashes it into the isometric view by itself. Pixel art drawn on an exact 128x128 art-pixel grid and shown enlarged: every art pixel is one solid square block of 8x8 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Del centro al borde va de claro a oscuro
- [ ] Ramas de escarcha, no un disco

### G06 · `fx_blizzard_v2.png` · Ventisca (clic derecho): remolino, 4 fotogramas en bucle

- **Estado:** pendiente
- **Original:** `nuevo (magia de hielo)`
- **Va a:** `assets_v2/fx/hielo/fx_blizzard.png`
- **Pedir:** lienzo 1:1 (1024x1024); rejilla 2x2 de celdas de 128x128 píxeles a bloques de 4
- **Postproceso:** 512x128, modo `index`; rejilla 2x2 de 4 fotogramas de 128x128 → tira horizontal
- **Por qué así:** Pieza en grises: el juego la colorea con la rampa del hielo. Se tumba sobre la escarcha G05 y encima caen copos (G07).
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 4-frame LOOPING animation of a BLIZZARD seen from directly above, in a 2x2 grid: a circle of radius 58 art pixels of swirling wind streaks and driven snow turning clockwise, denser at the rim, with snowflakes and ice motes caught in the streaks; frame 4 flows back into frame 1. It must look like REAL ICE: hard crystalline shapes with straight edges, flat facets and sharp points, clean cracks, never soft, round or blobby. Each facet is a flat grey: #fafafa on the edges that catch the light (top-left), #c8c8c8 and #969696 on the faces, #646464 and #323232 in the deep cracks and the far side. Crisp edges. Seen from directly above, lying flat on the ground (top-down, perfectly circular / symmetric, no perspective): the game squashes it into the isometric view by itself. A 4-frame animation laid out as a 2-column x 2-row grid of equal cells, read left to right, top to bottom. Each cell is 128x128 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). Pixel art drawn on an exact 256x256 art-pixel grid and shown enlarged: every art pixel is one solid square block of 4x4 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Gira y hace bucle
- [ ] Círculo visto desde arriba
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### G07 · `fx_snow_v2.png` · Copos, cristales y esquirlas: 12 variantes

- **Estado:** pendiente
- **Original:** `nuevo (magia de hielo)`
- **Va a:** `assets_v2/fx/hielo/fx_snow.png`
- **Pedir:** lienzo 4:3 (1184x864); rejilla 4x3 de celdas de 16x16 píxeles a bloques de 18
- **Postproceso:** 192x16, modo `index`; rejilla 4x3 de 12 fotogramas de 16x16 → tira horizontal
- **Por qué así:** Sprite suelto en grises: lo usan las CPUParticles3D actuales (cuadrado que mira a la cámara) y el shader lo colorea con la rampa del efecto. Un dibujo vale para todos los colores; el movimiento sigue en Godot, que es más limpio que animarlo a mano. Caen en la ventisca y salen del aura, del arma imbuida y de lo que se congela.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw TWELVE different tiny ice particles, each in its own 16x16 cell: six-pointed snowflakes of different shapes, tiny diamond crystals, small angular ice chips and little puffs of snow. It must look like REAL ICE: hard crystalline shapes with straight edges, flat facets and sharp points, clean cracks, never soft, round or blobby. Each facet is a flat grey: #fafafa on the edges that catch the light (top-left), #c8c8c8 and #969696 on the faces, #646464 and #323232 in the deep cracks and the far side. Crisp edges. 12 separate variants (not an animation) laid out as a 4-column x 3-row grid of equal cells, read left to right, top to bottom. Each cell is 16x16 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). The grid fills the WHOLE image edge to edge with no outer margin (the image is cut into equal cells by position, so every cell must sit exactly in its slot). Pixel art drawn on an exact 64x48 art-pixel grid and shown enlarged: every art pixel is one solid square block of 18x18 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] 12 formas distintas
- [ ] Copos de 6 puntas legibles
- [ ] Los 12 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### G08 · `fx_frozen_v2.png` · Enemigo congelado: bloque de hielo

- **Estado:** pendiente
- **Original:** `nuevo (magia de hielo)`
- **Va a:** `assets_v2/fx/hielo/fx_frozen.png`
- **Pedir:** lienzo 9:16 (768x1344); dibujo de 48x84 píxeles a bloques de 8
- **Postproceso:** 48x84, modo `index`
- **Por qué así:** Pieza en grises: el juego la colorea con la rampa del hielo. Se pone sobre el bicho mientras está congelado (no se mueve); si muere congelado, el juego lo rompe con G09 y congela al de al lado.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`, `reference/rayo/aura_guide.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a BLOCK OF ICE encasing a standing enemy: the dark green silhouette in the attached guide is the body, at that exact size and place. Big angular ice crystals cover the feet and legs completely and climb up the body; over the chest, arms and head the ice is a lattice of thick crystal edges and facets with gaps, so the body shows through (leave those gaps magenta). Sharp spikes stick out at different angles and frost covers the ground at the feet. It must look like REAL ICE: hard crystalline shapes with straight edges, flat facets and sharp points, clean cracks, never soft, round or blobby. Each facet is a flat grey: #fafafa on the edges that catch the light (top-left), #c8c8c8 and #969696 on the faces, #646464 and #323232 in the deep cracks and the far side. Crisp edges. The bright green #00FF00 marks in the attached guide image are ONLY guides for position and scale: never draw them, and never draw anything green. Pixel art drawn on an exact 48x84 art-pixel grid and shown enlarged: every art pixel is one solid square block of 8x8 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Cubre al personaje de la guía
- [ ] Se ve el cuerpo por los huecos

### G09 · `fx_frozen_shatter_v2.png` · Bloque de hielo que estalla: 4 fotogramas

- **Estado:** pendiente
- **Original:** `nuevo (magia de hielo)`
- **Va a:** `assets_v2/fx/hielo/fx_frozen_shatter.png`
- **Pedir:** lienzo 21:9 (1536x672); rejilla 4x1 de celdas de 48x84 píxeles a bloques de 8
- **Postproceso:** 192x84, modo `index`; rejilla 4x1 de 4 fotogramas de 48x84 → tira horizontal
- **Por qué así:** Pieza en grises: el juego la colorea con la rampa del hielo. Al morir congelado o al acabar el estado.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `incoming/fx_frozen_v2.png`, `reference/rayo/scene_base.png`, `reference/rayo/aura_guide.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 4-frame animation of the BLOCK OF ICE around an enemy SHATTERING, in 4 tall cells in one row, the same block and size as the attached frozen block: frame 1 the block cracks all over with bright cracks, frame 2 it bursts outward into big angular chunks, frame 3 the chunks fly further out and fall, breaking into smaller shards, frame 4 only small ice chips on the ground and a puff of frost. It must look like REAL ICE: hard crystalline shapes with straight edges, flat facets and sharp points, clean cracks, never soft, round or blobby. Each facet is a flat grey: #fafafa on the edges that catch the light (top-left), #c8c8c8 and #969696 on the faces, #646464 and #323232 in the deep cracks and the far side. Crisp edges. The bright green #00FF00 marks in the attached guide image are ONLY guides for position and scale: never draw them, and never draw anything green. A 4-frame animation laid out as a 4-column x 1-row grid of equal cells, read left to right, top to bottom. Each cell is 48x84 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). The grid fills the WHOLE image edge to edge with no outer margin (the image is cut into equal cells by position, so every cell must sit exactly in its slot). Pixel art drawn on an exact 192x84 art-pixel grid and shown enlarged: every art pixel is one solid square block of 8x8 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor. The attached image is the intact block: frame 1 starts from it.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Empieza como G08 y acaba en el suelo
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### G10 · `fx_aura_ice_lord_v2.png` · Aura de Ice Lord (bufo): 4 fotogramas en bucle

- **Estado:** pendiente
- **Original:** `nuevo (magia de hielo)`
- **Va a:** `assets_v2/fx/hielo/fx_aura_ice_lord.png`
- **Pedir:** lienzo 21:9 (1536x672); rejilla 4x1 de celdas de 48x84 píxeles a bloques de 8
- **Postproceso:** 192x84, modo `index`; rejilla 4x1 de 4 fotogramas de 48x84 → tira horizontal
- **Por qué así:** Pieza en grises: el juego la colorea con la rampa del hielo. Va con el héroe mientras dura el bufo (se desliza muy rápido; al saltar deja escarcha G05 que frena).
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`, `reference/rayo/aura_guide.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a 4-frame LOOPING animation of the ICE LORD aura, in 4 tall cells in one row: the character is wrapped in ice armour and cold. The dark green silhouette in the attached guide is where the character stands, at that exact size and place in every cell (leave the silhouette area magenta except where a crystal passes in front of the body). Sharp ice crystals hover and turn around the body like a cold armour, frost mist crawls at the feet and a few snowflakes drift; it is calm and cold, not fiery. Frame 4 flows back into frame 1. It must look like REAL ICE: hard crystalline shapes with straight edges, flat facets and sharp points, clean cracks, never soft, round or blobby. Each facet is a flat grey: #fafafa on the edges that catch the light (top-left), #c8c8c8 and #969696 on the faces, #646464 and #323232 in the deep cracks and the far side. Crisp edges. The bright green #00FF00 marks in the attached guide image are ONLY guides for position and scale: never draw them, and never draw anything green. A 4-frame animation laid out as a 4-column x 1-row grid of equal cells, read left to right, top to bottom. Each cell is 48x84 art pixels. The effect stays centered on the same point in every cell and never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid lines). The grid fills the WHOLE image edge to edge with no outer margin (the image is cut into equal cells by position, so every cell must sit exactly in its slot). Pixel art drawn on an exact 192x84 art-pixel grid and shown enlarged: every art pixel is one solid square block of 8x8 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] El hueco del personaje coincide con la guía
- [ ] Fría y tranquila
- [ ] Los 4 fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no 'baila' al reproducirlo)

### G11 · `fx_trail_ice_v2.png` · Estela de hielo (arma imbuida y deslizamiento)

- **Estado:** pendiente
- **Original:** `src/combat/fx/shaders/fx_trail.gdshader`
- **Va a:** `assets_v2/fx/hielo/fx_trail_ice.png`
- **Pedir:** lienzo 21:9 (1536x672); dibujo de 128x16 píxeles a bloques de 11
- **Postproceso:** 128x16, modo `index`
- **Por qué así:** Como E07: la estela del arma imbuida (Ice Queen) y la raya que deja el bufo al deslizarse.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a horizontal texture strip for an ICE trail: the RIGHT end the newest part (bright, dense crystals, the full 16 rows), and toward the LEFT the trail breaks into separate angular ice shards and frost specks until it vanishes at the left end. It must look like REAL ICE: hard crystalline shapes with straight edges, flat facets and sharp points, clean cracks, never soft, round or blobby. Each facet is a flat grey: #fafafa on the edges that catch the light (top-left), #c8c8c8 and #969696 on the faces, #646464 and #323232 in the deep cracks and the far side. Crisp edges. Pixel art drawn on an exact 128x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 11x11 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Derecha clara y llena, izquierda rota en esquirlas

### G12 · `fx_ice_surface_v2.png` · Superficie de hielo (súbditos de hielo y congelados)

- **Estado:** pendiente
- **Original:** `nuevo (magia de hielo)`
- **Va a:** `assets_v2/fx/hielo/fx_ice_surface.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 64x64 píxeles a bloques de 16
- **Postproceso:** 64x64, modo `index`
- **Por qué así:** Textura del material de hielo: el súbdito de hielo (Mentes de hielo) es una copia del héroe con este material, y los congelados lo llevan por encima.
- **Adjuntar:** `reference/grey_index.png`, `reference/style_board.png`, `incoming/fx_star4_v2.png`, `reference/rayo/scene_base.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a SEAMLESS TILEABLE square texture of solid ice: large flat crystal facets separated by straight cracks, a few internal fracture lines and small trapped bubbles, filling the whole square. The left edge must continue into the right edge and the top into the bottom (it repeats over a 3D model). It must look like REAL ICE: hard crystalline shapes with straight edges, flat facets and sharp points, clean cracks, never soft, round or blobby. Each facet is a flat grey: #fafafa on the edges that catch the light (top-left), #c8c8c8 and #969696 on the faces, #646464 and #323232 in the deep cracks and the far side. Crisp edges. Fill the whole square: no magenta background in this one. Pixel art drawn on an exact 64x64 art-pixel grid and shown enlarged: every art pixel is one solid square block of 16x16 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, #969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors. Match the line quality, dithering and pixel size of the attached approved effect anchor.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)
- [ ] Se repite sin cortes en las 4 direcciones
- [ ] Facetas grandes (se ve a pocos píxeles)

### GI01 · `icon_spell_ice_lord_v2.png` · Icono: Ice Lord (bufo) (ANCLA)

- **Estado:** pendiente
- **Original:** `nuevo (hechizo de hielo)`
- **Va a:** `assets_v2/ui/icons/spells/icon_spell_ice_lord.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56 (el juego lo pone a 48x48, x3)
- **Postproceso:** 48x48, modo `icon`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/upscaled/fireball_x16.png`, `reference/upscaled/shield_round_x16.png`, `incoming/icon_spell_lord_thunder_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a spell icon for ICE LORD, a buff that wraps the caster in ice so he slides across the land: a spiky crown made of ice crystals over a swirl of frost. Centered, using about 14 of the 16 art pixels in each direction, readable at a glance. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; steel #1a1918 #2d2a27 #4a4540 #736b61 #aaa194 plus the highlight #d5e6f4; leather/wood #1e120a #3a2414 #5b3a20 #81572f #ad8150; ice #0f2433 #2a5d7a #5fa9c9 #a8e1ef #eefcff; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66. 5-tone ramps, light from the top-left, a 1-art-pixel #090807 outline around the whole silhouette, no anti-aliasing against the background. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Same family as the attached lightning spell icon (Lord of Thunder): same outline, same 5-tone shading, same chunky pixel size; this school uses its own color ramp.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] 16x16 exactos (x3 = 48x48)
- [ ] Se entiende qué hace a 48x48
- [ ] Contorno #090807 de 1 px
- [ ] Del mismo juego que los iconos del rayo y que los otros cinco

### GI02 · `icon_spell_ice_queen_v2.png` · Icono: Ice Queen (imbuir el arma)

- **Estado:** pendiente
- **Original:** `nuevo (hechizo de hielo)`
- **Va a:** `assets_v2/ui/icons/spells/icon_spell_ice_queen.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56 (el juego lo pone a 48x48, x3)
- **Postproceso:** 48x48, modo `icon`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/upscaled/fireball_x16.png`, `reference/upscaled/shield_round_x16.png`, `incoming/icon_spell_lord_thunder_v2.png`, `incoming/icon_spell_ice_lord_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a spell icon for ICE QUEEN, hits throw icicles and freeze: a steel sword pointing up, its blade covered in ice crystals, with three small icicles fanning out from the tip. Centered, using about 14 of the 16 art pixels in each direction, readable at a glance. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; steel #1a1918 #2d2a27 #4a4540 #736b61 #aaa194 plus the highlight #d5e6f4; leather/wood #1e120a #3a2414 #5b3a20 #81572f #ad8150; ice #0f2433 #2a5d7a #5fa9c9 #a8e1ef #eefcff; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66. 5-tone ramps, light from the top-left, a 1-art-pixel #090807 outline around the whole silhouette, no anti-aliasing against the background. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Same family as the attached lightning spell icon (Lord of Thunder): same outline, same 5-tone shading, same chunky pixel size; this school uses its own color ramp. Same style as the attached approved first icon of this school: these six icons are one set.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] 16x16 exactos (x3 = 48x48)
- [ ] Se entiende qué hace a 48x48
- [ ] Contorno #090807 de 1 px
- [ ] Del mismo juego que los iconos del rayo y que los otros cinco

### GI03 · `icon_spell_icicles_v2.png` · Icono: Estalactitas (clic izquierdo)

- **Estado:** pendiente
- **Original:** `nuevo (hechizo de hielo)`
- **Va a:** `assets_v2/ui/icons/spells/icon_spell_icicles.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56 (el juego lo pone a 48x48, x3)
- **Postproceso:** 48x48, modo `icon`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/upscaled/fireball_x16.png`, `reference/upscaled/shield_round_x16.png`, `incoming/icon_spell_lord_thunder_v2.png`, `incoming/icon_spell_ice_lord_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a spell icon for ICICLES, tiny super fast ice spikes: three sharp icicles flying in parallel toward the top-right. Centered, using about 14 of the 16 art pixels in each direction, readable at a glance. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; steel #1a1918 #2d2a27 #4a4540 #736b61 #aaa194 plus the highlight #d5e6f4; leather/wood #1e120a #3a2414 #5b3a20 #81572f #ad8150; ice #0f2433 #2a5d7a #5fa9c9 #a8e1ef #eefcff; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66. 5-tone ramps, light from the top-left, a 1-art-pixel #090807 outline around the whole silhouette, no anti-aliasing against the background. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Same family as the attached lightning spell icon (Lord of Thunder): same outline, same 5-tone shading, same chunky pixel size; this school uses its own color ramp. Same style as the attached approved first icon of this school: these six icons are one set.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] 16x16 exactos (x3 = 48x48)
- [ ] Se entiende qué hace a 48x48
- [ ] Contorno #090807 de 1 px
- [ ] Del mismo juego que los iconos del rayo y que los otros cinco

### GI04 · `icon_spell_blizzard_v2.png` · Icono: Ventisca (clic derecho)

- **Estado:** pendiente
- **Original:** `nuevo (hechizo de hielo)`
- **Va a:** `assets_v2/ui/icons/spells/icon_spell_blizzard.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56 (el juego lo pone a 48x48, x3)
- **Postproceso:** 48x48, modo `icon`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/upscaled/fireball_x16.png`, `reference/upscaled/shield_round_x16.png`, `incoming/icon_spell_lord_thunder_v2.png`, `incoming/icon_spell_ice_lord_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a spell icon for BLIZZARD, snow storm over an area: a swirling ring of wind and snowflakes with a big snowflake in the center. Centered, using about 14 of the 16 art pixels in each direction, readable at a glance. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; steel #1a1918 #2d2a27 #4a4540 #736b61 #aaa194 plus the highlight #d5e6f4; leather/wood #1e120a #3a2414 #5b3a20 #81572f #ad8150; ice #0f2433 #2a5d7a #5fa9c9 #a8e1ef #eefcff; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66. 5-tone ramps, light from the top-left, a 1-art-pixel #090807 outline around the whole silhouette, no anti-aliasing against the background. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Same family as the attached lightning spell icon (Lord of Thunder): same outline, same 5-tone shading, same chunky pixel size; this school uses its own color ramp. Same style as the attached approved first icon of this school: these six icons are one set.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] 16x16 exactos (x3 = 48x48)
- [ ] Se entiende qué hace a 48x48
- [ ] Contorno #090807 de 1 px
- [ ] Del mismo juego que los iconos del rayo y que los otros cinco

### GI05 · `icon_spell_ice_minds_v2.png` · Icono: Mentes de hielo (súbditos)

- **Estado:** pendiente
- **Original:** `nuevo (hechizo de hielo)`
- **Va a:** `assets_v2/ui/icons/spells/icon_spell_ice_minds.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56 (el juego lo pone a 48x48, x3)
- **Postproceso:** 48x48, modo `icon`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/upscaled/fireball_x16.png`, `reference/upscaled/shield_round_x16.png`, `incoming/icon_spell_lord_thunder_v2.png`, `incoming/icon_spell_ice_lord_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a spell icon for ICE MINDS, frozen enemies become ice minions: a helmeted head made of ice crystal with two glowing eyes. Centered, using about 14 of the 16 art pixels in each direction, readable at a glance. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; steel #1a1918 #2d2a27 #4a4540 #736b61 #aaa194 plus the highlight #d5e6f4; leather/wood #1e120a #3a2414 #5b3a20 #81572f #ad8150; ice #0f2433 #2a5d7a #5fa9c9 #a8e1ef #eefcff; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66. 5-tone ramps, light from the top-left, a 1-art-pixel #090807 outline around the whole silhouette, no anti-aliasing against the background. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Same family as the attached lightning spell icon (Lord of Thunder): same outline, same 5-tone shading, same chunky pixel size; this school uses its own color ramp. Same style as the attached approved first icon of this school: these six icons are one set.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] 16x16 exactos (x3 = 48x48)
- [ ] Se entiende qué hace a 48x48
- [ ] Contorno #090807 de 1 px
- [ ] Del mismo juego que los iconos del rayo y que los otros cinco

### GI06 · `icon_spell_ice_beam_v2.png` · Icono: Rayo de hielo (cargado)

- **Estado:** pendiente
- **Original:** `nuevo (hechizo de hielo)`
- **Va a:** `assets_v2/ui/icons/spells/icon_spell_ice_beam.png`
- **Pedir:** lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56 (el juego lo pone a 48x48, x3)
- **Postproceso:** 48x48, modo `icon`
- **Adjuntar:** `reference/style_board.png`, `reference/palette.png`, `reference/upscaled/fireball_x16.png`, `reference/upscaled/shield_round_x16.png`, `incoming/icon_spell_lord_thunder_v2.png`, `incoming/icon_spell_ice_lord_v2.png`

**Prompt:**

```text
This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game (Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, a saturated natural world, and bold shapes that stay readable at a very small size. Draw a spell icon for ICE BEAM, a charged straight beam that freezes: a thick crystalline beam shooting from the bottom-left to the top-right, ending in a burst of ice spikes. Centered, using about 14 of the 16 art pixels in each direction, readable at a glance. Pixel art drawn on an exact 16x16 art-pixel grid and shown enlarged: every art pixel is one solid square block of 56x56 image pixels, all blocks the same size and aligned to a single grid. Hard edges only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo look. Use ONLY these colors: outline #090807; steel #1a1918 #2d2a27 #4a4540 #736b61 #aaa194 plus the highlight #d5e6f4; leather/wood #1e120a #3a2414 #5b3a20 #81572f #ad8150; ice #0f2433 #2a5d7a #5fa9c9 #a8e1ef #eefcff; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66. 5-tone ramps, light from the top-left, a 1-art-pixel #090807 outline around the whole silhouette, no anti-aliasing against the background. Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, no signature, no frame around the picture. Same family as the attached lightning spell icon (Lord of Thunder): same outline, same 5-tone shading, same chunky pixel size; this school uses its own color ramp. Same style as the attached approved first icon of this school: these six icons are one set.
```

**Criterios de aceptación:**

- [ ] Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados
- [ ] Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)
- [ ] 16x16 exactos (x3 = 48x48)
- [ ] Se entiende qué hace a 48x48
- [ ] Contorno #090807 de 1 px
- [ ] Del mismo juego que los iconos del rayo y que los otros cinco
