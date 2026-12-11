# Manifest de generación (arte v2)

Lo genera `tools/build_manifest.py` desde `tools/manifest_data.py`: **no lo edites a mano** (cambia los datos y vuelve a ejecutarlo). Los estados viven en `status.json`. Instrucciones para Gemini: `GEMINI.md`.

Rutas de las referencias: relativas a `art_upgrade/`, salvo las que empiezan por `assets/` (raíz del proyecto). Las de `incoming/` son resultados anteriores de Gemini (anclas y fotogramas clave).

**Estado:** pendiente 42 · generado 0 · aprobado 0 · repetir 0 · total 42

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
