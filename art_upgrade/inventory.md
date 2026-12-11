# Inventario del arte de GreedIT

Generado el 10-12-2026 recorriendo `assets/`, `src/` y `tools/`. Los tamaños se midieron con Pillow; la paleta es la de
los colores más usados de cada imagen (sin contar los transparentes).

> **Lo más importante antes de leer:** GreedIT **no es un juego 2D de sprites**. Es 3D (Godot, cámara isométrica
> ortográfica) pintado a 960x540 y ampliado sin suavizar, así que *parece* pixel art. Por eso casi nada es un
> spritesheet:
>
> - **Personaje, enemigos y armas** son **modelos 3D** (.glb/.gltf) con animaciones de esqueleto, no dibujos.
> - **Efectos, partículas, suelo, árboles y líquidos del HUD** salen de **shaders** que pintan la forma por código
>   (no hay textura que cambiar: el dibujo es una fórmula).
> - Lo que sí son **imágenes de verdad**: la interfaz (`assets/ui/kit`), los iconos, los dibujos del suelo
>   (`assets/world/ground`, en grises) y las texturas de los modelos.
>
> Esto cambia qué puede hacer Gemini con cada cosa; lo explico en `STYLE.md` (§8).

## Escala de la pantalla

| Dato | Valor |
|---|---|
| Resolución del mundo | 960x540 (SubViewport `PixelView/World`), ampliado x2 sin suavizar a 1920x1080 |
| Interfaz | rejilla propia de 960x540 x2: 1 unidad = 1 píxel del kit |
| Cámara | ortográfica, giro 45°, 30° desde el suelo (líneas 2:1), 13,5 m de alto visibles |
| Píxeles por metro | ~40 px/m en el suelo |
| Personaje en pantalla | ~1,8 m de alto ≈ **60-70 px** de alto a 960x540 |
| Interpolación | ninguna (nearest) en todo |

Leyenda de la columna **Alcance**: ✅ entra en lo que has pedido ahora (HUD, partículas, efectos, números, dagas y
enemigos de prueba) · ⏸ se queda como está por ahora.

---

## 1. Personaje (héroe)  ⏸

| Ruta | Tipo | Tamaño | Dónde se usa | Paleta |
|---|---|---|---|---|
| `models/quaternius/Universal Animation Library[Standard]/…/UAL1_Standard.glb` | modelo 3D + esqueleto + ~120 animaciones | — | `src/characters/hero/hero.tscn` (esqueleto y animaciones; su maniquí va oculto) | gris liso |
| `models/quaternius/Universal Animation Library 2[Standard]/…/UAL2_Standard.glb` | animaciones de armas | — | `hero.tscn` (`extra_animation_sources`) | — |
| `models/kaykit_adventurers/animations/KayKit_Animations.glb` | animaciones de armas (retargeteadas) | — | `hero.tscn` | — |
| `models/quaternius/Universal Base Characters…/Superhero_Male_FullBody.gltf` | cuerpo base en ropa interior | — | `src/equipment/items/body_male.tres` | piel `#a96d4b`, `#ad7a54`, calzón `#353535` |
| `…/T_Superhero_Male_Dark.png` | textura del cuerpo (color) | 2048x2048 | `src/characters/base/body_male_material.tres`, `body_male_covered_material.tres` | `#353535 #a96d4b #a86c4a #434343 #ad7a54` |
| `…/T_Superhero_Male_Normal.png`, `…_Roughness.png` | normal / rugosidad | 2048x2048 | no se usan (el shader del juego no tiene brillos) | — |
| `…/T_Eye_Brown.png` | ojos | 256x256 | `face_male.tres` | `#a15f55` |
| `…/Hair_Buzzed.gltf`, `Hair_Long.gltf`, `Hair_SimpleParted.gltf`, `Hair_Beard.gltf` + `T_Hair_1/2_BaseColor.png` | pelo y barba (modelo + textura gris tintada) | 2048x2048 | `hair_*.tres`, `beard.tres`, `src/characters/base/hair_brown_material.tres` | gris `#838382` tintado a castaño |

Sin spritesheets: las animaciones son de esqueleto (60 fps del motor, la velocidad la decide cada ataque).

## 2. Enemigos  ✅ (de prueba)

Los 4 bichos son **el mismo maniquí** de Quaternius (`UAL1_Standard.glb`, sin textura: colores lisos) con un tinte y
una escala distintos (`src/enemies/types/*.tres`). Escena: `src/enemies/mob_body.tscn` dentro de `mob.tscn`.

| Tipo (`.tres`) | Nombre | Escala | Tinte | Vida | Animaciones |
|---|---|---|---|---|---|
| `brute.tres` | Bruto | 1 | `#e69e8c` (0.9, 0.62, 0.55) | 60 | las del héroe (andar, golpear, morir, recibir) |
| `runner.tres` | Corredor | 0.88 x 0.96 | `#9ed98c` | 35 | ídem |
| `fatso.tres` | Gordo | 1.4 x 1.15 | `#b38cd9` | 170 | ídem |
| `shooter.tres` | Tirador | 0.95 | `#8cadf2` | 40 | ídem + tira `src/enemies/rock_projectile.tscn` |

**En pantalla hoy se ven casi iguales**: el maniquí sale amarillo y el tinte apenas se nota (ver
`reference/screens/mobs/mobs_closeup.png`); no tienen cara, ropa ni rasgos propios.

Muñeco de entrenamiento: `src/enemies/training_dummy_3d.tscn`, hecho con mallas primitivas (cilindros, cápsula,
esfera) y colores lisos (tela `#d9b44a`, madera `#6b3a22`). Capturas: `reference/screens/mobs/`.

## 3. Armas  ⏸ (salvo las **dagas** ✅)

| Ruta | Tipo | Dónde se usa | Paleta |
|---|---|---|---|
| `models/kaykit_adventurers/weapons/*.gltf` (dagger, sword_1handed/2handed, axe_*, crossbow_*, shield_*, staff, wand, spellbook…) | modelos 3D low poly con textura atlas | `src/equipment/items/*.tres` (`scene`) | atlas de colores planos |
| `…/weapons/rogue_texture.png` | atlas de la daga (y otras del pícaro) | 1024x1024 | `#9b5a45 #b27052 #596064 #7d3d2c #f6c09c #798388` |
| `…/weapons/knight_texture.png`, `barbarian_texture.png`, `mage_texture.png` | atlas de las demás | 1024x1024 | grises acero + cuero |
| `src/equipment/weapons/*.tscn` (arcos, rifle, pistola láser, lanzallamas, bō) | modelos **por código** (`tools/gen_weapon_models.gd`) | sus `.tres` | colores lisos |

**Dagas** ✅: `dagger.tres` ("Daga") y `daggers.tres` ("Dagas gemelas") usan `dagger.gltf` (una en cada mano en las
gemelas). Proyectiles: `src/combat/projectiles/thrown_dagger.tscn` (daga lanzada) y `marking_dagger.tscn` (la que
marca). Iconos: `ui/icons/dagger.png`, `ui/icons/daggers.png` (abajo).

## 4. Magias  ⏸ (el sistema nuevo está en pausa)

| Ruta | Tipo | Dónde se usa |
|---|---|---|
| `src/combat/projectiles/fireball.tscn`, `fire_bolt.tscn`, `lightning_ball.tscn`, `lightning_bolt.tscn`, `flame.tscn` | proyectiles: mallas + sprites por shader + efectos de BinbunVFX | hechizos `src/equipment/items/fireball.tres` etc. |
| `src/combat/fx/fireball_explosion.tscn`, `fire_area_explosion.tscn`, `fire_ground.tscn`, `lightning_strike.tscn` | explosiones (`Explosion3D`) | ídem |
| `src/combat/zones/fire_trail.tscn` | zona de fuego en el suelo | lanzallamas |
| `assets/vfx/binbun/` (ElementalMagicFX, ElectricFX, StatusFX) | efectos de terceros (CC0) hechos con shaders | `dash_aura.tscn`, `fire_*`, `lightning_*` |

## 5. Partículas y efectos de combate  ✅

Todo sale de `tools/gen_fx.gd`: son `CPUParticles3D` con un **quad** y un **shader que dibuja la forma**
(`src/combat/fx/shaders/fx_sprite_*.gdshader`: `shape` = brillo, estrella, anillo, humo, gota, esquirla, runa, tajo,
cruz), con bordes tramados (Bayer 4x4) a la rejilla de 960x540 y colores sólidos (mezcla normal, no aditiva).
**No hay ninguna textura de partícula**: cambiar su dibujo es cambiar la fórmula o meter una textura nueva.

| Escena | Qué es | Formas | Colores (de `gen_fx.gd`) | Dónde se usa |
|---|---|---|---|---|
| `src/combat/fx/impacts/hit_spark.tscn` | golpe normal | estrella 4 puntas, chispas, anillo | `#ffdb73` `#ffc740` | `HitFX.show` (mob, muñeco) |
| `…/hit_crit.tscn` | crítico | 2 estrellas, chispas, anillo, esquirlas | `#ffcc4d` `#fff2b3` `#ffc740` | ídem |
| `…/hit_kill.tscn` | muerte | estrella 6, anillo, humo, almas, chispas | `#fff2cc` `#3d3342` `#b3f2ff` | ídem |
| `…/launch_burst.tscn` | lanzar al aire | anillo plano, chispas arriba, polvo | `#fff2d9` `#8f7a61` | ídem |
| `…/slam.tscn` | golpe al suelo | estrella, 2 ondas, polvo, piedras, **grieta** (`fx_crack`) | `#ffd980` `#ffb359` `#8f7a61` | `PlayerCombat3D._juice` |
| `…/teleport_burst.tscn` | teletransporte | estrella, anillo, chispas, cruces | `#9e80ff` `#bfb3ff` | ataques de teletransporte |
| `…/block_spark.tscn` | bloqueo | estrella, chispas, anillo | `#99d9ff` `#cceaff` | guardia |
| `…/muzzle_flash.tscn` | fogonazo | estrella, chispas, humo | `#ffd973` `#807a75` | armas de fuego y arcos |
| `…/charge_full.tscn` | carga completa | estrella, anillo, cruces | `#fff2b3` `#ffe680` | cargas |
| `…/charge_glow.tscn` | cargando (en bucle) | chispas que se juntan, ascuas | `#ffcc59` `#ffc740` | `player_3d.tscn` (ChargeGlow) |
| `src/combat/combat_status.tscn` | estados: aturdido (3 estrellas), quemado (llamas `fx_fire`), sangrado (gotas), lento (esquirlas de hielo), vulnerable (trozos morados), marca (runa) | | `#ffe04d` fuego `#c70f1a` `#73bfff` `#bf59ff` `#ffc738` | `mob.tscn`, `training_dummy_3d.tscn` |
| `src/combat/fx/weapon_trail_3d.gd` + `fx_trail.gdshader` | estela del arma (malla que se estira) | | color de cada arma (`trail_color`) | `TrailMain/TrailOff` del jugador |
| `src/combat/fx/ghost_trail_3d.gd` + `fx_ghost.gdshader` | fantasmas del cuerpo | | color de la estela | `Ghosts` del jugador |
| `src/combat/fx/dash_aura.tscn` | aura de la esquiva (BinbunVFX `vfx_status_shatter`) + tinte | | `#ff4d26` `#e6140a` | `Player3D.dash_fx` |
| `src/combat/fx/laser_beam.tscn` | rayo láser | estela recta | `#4de6ff` | pistola láser |
| proyectiles `src/combat/projectiles/*.tscn` (bala, virote, flechas, dagas, orbes) | núcleo + estela + chispitas | brillo, estrella, cruz, estela | dorado, cian, verde, violeta | armas a distancia |
| zonas `src/combat/zones/*.tscn` (lluvia de flechas, meditación, marca, fuego) | runa girando en el suelo + motas | runa | `#ff7340` `#ffcc4d` `#66bfff` | ataques de zona |
| polvo del jugador (`Dust` en `player_3d.tscn`) | polvo al saltar/esquivar | humo | marrón | salto, esquiva |

Botín y nivel (`src/loot/fx/`) ✅:

| Escena | Qué es | Cómo se dibuja |
|---|---|---|
| `loot_beam.tscn` + `loot_beam.gdshader` | haz de luz vertical del objeto | shader (degradado + ruido) |
| `loot_ring.gdshader` | anillo en el suelo | shader |
| `loot_sparkles.tscn`, `loot_burst.tscn`, `loot_particle.tres` | chispas del objeto y al caer | partículas con material liso |
| `level_up_fx.tscn` | subir de nivel | partículas + anillo |

Colores de rareza (`src/loot/rarities/*.tres`): común `#dbdbd6`, poco común `#4de652`, raro `#4794ff`,
épico `#b852ff`, legendario `#ff8c1a`.

## 6. Números de daño  ✅

`src/combat/damage_label_3d.tscn` (`DamageLabel3D`, un `Label3D`): **fuente por defecto de Godot** (no es pixel art),
44 px de cuerpo, borde 12 px `#170d12`, color `#fff5e6`; crítico `#ffcc4d`, x1,4 y con "!". Sube y se desvanece en
0,85 s. Es lo que menos encaja con el resto ahora mismo. Nombres del botín (`src/ui/loot_label.tscn`) y la lista de
lo recogido (`pickup_entry.tscn`) usan el tema (Jersey 10).

## 7. HUD e interfaz  ✅

Todo el arte de la interfaz lo **genera** `tools/gen_ui_kit.py` (hierro ennegrecido, óxido y latón, rampas de 5 tonos
con tramado). Los líquidos de los orbes, las barras y el tubo son **shaders** (`src/ui/hud/*.gdshader`) con su rampa de
5 colores en la escena.

| Pieza | Cómo se dibuja | Rampa / colores | Escena |
|---|---|---|---|
| Orbe de vida | `orb_socket.png` (marco 96x96) + `orb_liquid.gdshader` (líquido con remolino) + `gem.png`/`gem_setting.png` | `#1c0305 #4a0a0d #8c1417 #c7301f #f07a4a` (por defecto en `orb_liquid.gdshader`) | `src/ui/hud/orb.tscn` |
| Orbe de maná | ídem | `#050a24 #0f1f5c #1f43a0 #3a7ad6 #9cd0f5` | `hud_3d.tscn` (ManaOrb) |
| Barra de combo | `bar_frame.png` (9-slice) + `bar_liquid.gdshader` | `#2a1a03 #5e3c08 #a66d0f #e0a627 #fbe48a` | `hud_bar.tscn` |
| Barra de estamina | ídem | `#05170a #0f3a14 #1f6b21 #42a33b #a6db73` | `hud_bar.tscn` |
| Tubo de experiencia | `tube_frame.png` + `tube_liquid.gdshader` | violeta | `src/ui/hud/xp_tube.tscn` |
| Puente entre orbes | `box_frame.png` (9-slice) | hierro | `hud_3d.tscn` (Bridge) |
| Huecos de arma y hechizo | `slot.png` | hierro | `hud_slot.tscn` |
| Paneles C y T, ayudas | `panel_frame.png`, `thin_frame.png`, `title_plate.png`, `divider.png`, `close_button.png` | hierro, óxido | `greedit_theme.tres`, `panels/*.tscn` |
| Huecos de objeto | `slot.png`, `slot_glow.png` (borde de rareza) | hierro / color de rareza | `item_slot.tscn` |
| Árbol de Legado | `node_frame(_gold).png`, `capstone_frame(_gold).png`, `tree_*.png` (fondos en 3 grises, se tiñen) | hierro / latón | `talent_node.tscn`, `talent_column.tscn` |
| Menú principal y de Esc | solo tema (sin imágenes propias) | | `main_menu.tscn`, `options_menu.tscn` |
| Mapa (M) | dibujado por código (`world_map_view.gd`) | colores de bioma | |

Capturas: `reference/screens/ui/`.

## 8. Iconos  ✅ (solo los de dagas en lo que toca a armas)

- `assets/ui/icons/*.png`: **48x48** (objetos: bolsa, equipo, HUD). Las armas de KayKit (espada, hacha, daga…) se
  **renderizan del modelo** (`tests/weapon_shots.tscn --icons`), por eso tienen ~200 colores; las demás son pixel art
  de 6-9 colores del kit (escala x3 de un dibujo de 16x16).
- `assets/ui/kit/icons/slot_*.png`: **16x16**, siluetas de un color (`#3a3530`) para los huecos vacíos.
- `assets/ui/kit/icons/t_*.png`: **16x16**, iconos de talentos con la rampa de su rama (5 tonos + contorno `#090807`).

## 9. Suelo, árboles y matas ("tiles")  ⏸

No son tiles de color: son **dibujos en grises** (cada gris = un tono de la rampa) que `src/world/ground/ground.gdshader`
proyecta texel a texel (24 texels/m) y colorea con la paleta de cada versión de bioma
(`src/world/gen/normal/ground/*.tres`). Los genera `tools/gen_ground.py`.

## 10. Fondos  ⏸

No hay fondos dibujados: el "fondo" es el suelo generado. Menús sin imagen de fondo.

## 11. Fuentes  ⏸

| Ruta | Tipo | Uso |
|---|---|---|
| `assets/ui/fonts/jacquard_12.woff` | fuente pixel (vectorial, OFL), títulos a 10 px | `TitleLabel`, `BigTitleLabel` (21 px) |
| `assets/ui/fonts/jersey_10.woff` | fuente pixel (vectorial, OFL), texto a 9 px | todo el texto |

No hay fuentes bitmap. Los números de daño usan la fuente por defecto (ver §6).

## 12. Otros

- `assets/materials/world_lit.gdshader` (+ `world_light.gdshaderinc`): el material único de todo el mundo (color +
  textura sin suavizar, luz suave de día y por bandas de noche).
- `src/world/pixel_post.gdshader` + `pixel_post_material.tres`: filtro final (curva ACES, temperatura, contraste,
  saturación, tinte de sombras, viñeta).
- `assets/vfx/binbun/ElectricFX/preview.png` (1920x1080) y `ElementalMagicFX/icons/leaf.png` (128x128): del pack,
  no se usan en el juego.
- `icon.svg`: icono del proyecto de Godot (el de serie).

---

## Anexo: todas las imágenes, medidas

### models
| Ruta | px | Modo | Colores | Paleta (más usados) | Dónde se usa |
|---|---|---|---|---|---|
| `models/kaykit_adventurers/animations/KayKit_Animations_knight_texture.png` | 1024x1024 | RGBA | 409 | `#596064` `#798388` `#9b5a45` `#978f86` `#b27052` `#aab8be` | — |
| `models/kaykit_adventurers/weapons/barbarian_texture.png` | 1024x1024 | RGBA | 388 | `#978f86` `#6d605c` `#a8a29d` `#596064` `#736357` `#4d6b82` | — |
| `models/kaykit_adventurers/weapons/knight_texture.png` | 1024x1024 | RGBA | 409 | `#596064` `#798388` `#9b5a45` `#978f86` `#b27052` `#aab8be` | — |
| `models/kaykit_adventurers/weapons/mage_texture.png` | 1024x1024 | RGBA | 643 | `#f6c09c` `#596064` `#9b5a45` `#798388` `#f8ccab` `#978f86` | — |
| `models/kaykit_adventurers/weapons/rogue_texture.png` | 1024x1024 | RGBA | 541 | `#9b5a45` `#b27052` `#596064` `#7d3d2c` `#f6c09c` `#798388` | — |
| `models/quaternius/Universal Base Characters[Standard]/Base Characters/Godot - UE/T_Eye_Brown.png` | 256x256 | RGBA | 2719 | `#a15f55` `#a15e54` `#a07065` `#a15f56` `#a16056` `#a1665c` | — |
| `models/quaternius/Universal Base Characters[Standard]/Base Characters/Godot - UE/T_Hair_1_BaseColor.png` | 2048x2048 | RGB | 3040 | `#838382` `#848483` `#848484` `#828281` `#838383` `#81817f` | characters/base/hair_brown_material.tres |
| `models/quaternius/Universal Base Characters[Standard]/Base Characters/Godot - UE/T_Superhero_Male_Dark.png` | 2048x2048 | RGB | 2225 | `#353535` `#a96d4b` `#a86c4a` `#434343` `#a86d4b` `#ad7a54` | characters/base/body_male_covered_material.tres, characters/base/body_male_material.tres |
| `models/quaternius/Universal Base Characters[Standard]/Base Characters/Godot - UE/T_Superhero_Male_Normal.png` | 2048x2048 | RGBA | 5877 | `#7f7eff` `#7f80ff` `#8081ff` `#817dff` `#817cff` `#807fff` | — |
| `models/quaternius/Universal Base Characters[Standard]/Base Characters/Godot - UE/T_Superhero_Male_Roughness.png` | 2048x2048 | RGB | 76 | `#fffdff` `#ffabff` `#ffa8ff` `#ffa9ff` `#ffa7ff` `#ffa6ff` | — |
| `models/quaternius/Universal Base Characters[Standard]/Hairstyles/Rigged to Head Bone/glTF (Godot -Unreal)/T_Hair_1_BaseColor.png` | 2048x2048 | RGB | 3040 | `#838382` `#848483` `#848484` `#828281` `#838383` `#81817f` | — |
| `models/quaternius/Universal Base Characters[Standard]/Hairstyles/Rigged to Head Bone/glTF (Godot -Unreal)/T_Hair_1_Normal.png` | 2048x2048 | RGBA | 6985 | `#7f7fff` `#7f80ff` `#807fff` `#8080ff` `#7f7eff` `#7e7eff` | — |
| `models/quaternius/Universal Base Characters[Standard]/Hairstyles/Rigged to Head Bone/glTF (Godot -Unreal)/T_Hair_2_BaseColor.png` | 2048x2048 | RGB | 3159 | `#838382` `#7d7c78` `#8c9090` `#828281` `#848483` `#7f7e7b` | — |
| `models/quaternius/Universal Base Characters[Standard]/Hairstyles/Rigged to Head Bone/glTF (Godot -Unreal)/T_Hair_2_Normal.png` | 2048x2048 | RGBA | 8625 | `#7f7fff` `#7f80ff` `#8080ff` `#807fff` `#7f7eff` `#7d7eff` | — |

### icons
| Ruta | px | Modo | Colores | Paleta (más usados) | Dónde se usa |
|---|---|---|---|---|---|
| `ui/icons/axe.png` | 48x48 | RGBA | 243 | `#15090c` `#89959e` `#96a3ae` `#8c98a3` `#8b97a1` `#8e9aa5` | equipment/items/axe.tres |
| `ui/icons/blade.png` | 48x48 | RGBA | 248 | `#c5d5e2` `#b8c7d3` `#b4c3cf` `#a9b7c2` `#87929c` `#7f8992` | equipment/items/blade.tres |
| `ui/icons/bo.png` | 48x48 | RGBA | 7 | `#d0281d` `#c2251a` `#e12c20` `#15090c` `#ffe353` `#ffe052` | equipment/items/bo.tres |
| `ui/icons/crossbow.png` | 48x48 | RGBA | 9 | `#b46f3d` `#683b20` `#754124` `#ffffff` `#ffd35e` `#af863c` | equipment/items/crossbow.tres |
| `ui/icons/dagger.png` | 48x48 | RGBA | 235 | `#555c67` `#464b55` `#d5e6f4` `#d6e7f5` `#d5e7f5` `#747d8c` | equipment/items/dagger.tres |
| `ui/icons/daggers.png` | 48x48 | RGBA | 205 | `#15090c` `#adbdc8` `#d4e7f4` `#c5d7e3` `#c5d6e2` `#c2d3df` | equipment/items/daggers.tres |
| `ui/icons/fire_bolt.png` | 48x48 | RGBA | 6 | `#090807` `#c2410e` `#7a1d08` `#f2861f` `#3a0c05` `#ffd36b` | equipment/items/fire_bolt.tres |
| `ui/icons/fireball.png` | 48x48 | RGBA | 6 | `#c2410e` `#090807` `#7a1d08` `#f2861f` `#3a0c05` `#ffd36b` | equipment/items/fireball.tres |
| `ui/icons/flamethrower.png` | 48x48 | RGBA | 24 | `#555b6b` `#ff3d2e` `#b1261d` `#683b20` `#e9f7ff` `#ff4132` | equipment/items/flamethrower.tres |
| `ui/icons/greatsword.png` | 48x48 | RGBA | 146 | `#15090c` `#bf715a` `#c0d1dd` `#9aa7b2` `#cf7f62` `#c6d7e5` | equipment/items/greatsword.tres |
| `ui/icons/laser.png` | 48x48 | RGBA | 8 | `#ffffff` `#3b3e4a` `#59f2ff` `#656c7e` `#b6bbcc` `#363a48` | equipment/items/laser.tres |
| `ui/icons/lightning_ball.png` | 48x48 | RGBA | 6 | `#3d8fd0` `#090807` `#1f4c86` `#8fd0f5` `#10213f` `#f2fbff` | equipment/items/lightning_ball.tres |
| `ui/icons/lightning_bolt.png` | 48x48 | RGBA | 6 | `#090807` `#3d8fd0` `#8fd0f5` `#1f4c86` `#10213f` `#f2fbff` | equipment/items/lightning_bolt.tres |
| `ui/icons/longbow.png` | 48x48 | RGBA | 6 | `#754124` `#ffd35e` `#ffffff` `#62c665` `#683b20` `#80ff73` | equipment/items/longbow.tres |
| `ui/icons/rifle.png` | 48x48 | RGBA | 14 | `#b46f3d` `#3b3e4a` `#754124` `#464a58` `#242631` `#fff76f` | equipment/items/rifle.tres |
| `ui/icons/shield_round.png` | 48x48 | RGBA | 6 | `#5b3a20` `#090807` `#3a2414` `#81572f` `#1e120a` `#ad8150` | equipment/items/shield_round.tres |
| `ui/icons/sword.png` | 48x48 | RGBA | 209 | `#15090c` `#9aa7b2` `#99a6b1` `#8a95a0` `#bdceda` `#97a4af` | equipment/items/sword.tres |
| `ui/icons/twin_blades.png` | 48x48 | RGBA | 248 | `#c5d5e2` `#b8c7d3` `#b4c3cf` `#a9b7c2` `#87929c` `#7f8992` | equipment/items/twin_blades.tres |

### kit
| Ruta | px | Modo | Colores | Paleta (más usados) | Dónde se usa |
|---|---|---|---|---|---|
| `ui/kit/bar_frame.png` | 32x14 | RGBA | 10 | `#090807` `#151413` `#4a4540` `#6c655c` `#33302c` `#000000` | ui/hud/hud_bar.tscn |
| `ui/kit/box_frame.png` | 32x32 | RGBA | 25 | `#100f0e` `#090807` `#151312` `#151413` `#4a4540` `#0b0a09` | ui/hud_3d.tscn, ui/theme/greedit_theme.tres |
| `ui/kit/capstone_frame.png` | 30x30 | RGBA | 14 | `#090807` `#151413` `#6c655c` `#000000` `#4a4540` `#33302c` | ui/panels/talent_node.tscn |
| `ui/kit/capstone_frame_gold.png` | 30x30 | RGBA | 7 | `#090807` `#2a1f10` `#cfad66` `#a07c3b` `#000000` `#735626` | ui/panels/talent_node.tscn |
| `ui/kit/close_button.png` | 14x14 | RGBA | 9 | `#090807` `#6c655c` `#4a4540` `#b3361e` `#33302c` `#151413` | ui/panels/close_button.tscn |
| `ui/kit/divider.png` | 16x4 | RGBA | 2 | `#33302c` `#090807` | ui/theme/greedit_theme.tres |
| `ui/kit/gem.png` | 11x11 | RGBA | 5 | `#090807` `#a8a8a8` `#e0e0e0` `#707070` `#ffffff` | ui/hud/orb.tscn |
| `ui/kit/gem_setting.png` | 15x15 | RGBA | 6 | `#090807` `#2a1f10` `#a07c3b` `#735626` `#cfad66` `#4a3619` | ui/hud/orb.tscn |
| `ui/kit/node_frame.png` | 26x26 | RGBA | 11 | `#090807` `#151413` `#000000` `#4a4540` `#6c655c` `#33302c` | ui/panels/talent_node.tscn |
| `ui/kit/node_frame_gold.png` | 26x26 | RGBA | 7 | `#090807` `#2a1f10` `#a07c3b` `#000000` `#cfad66` `#735626` | ui/panels/talent_node.tscn |
| `ui/kit/orb_socket.png` | 96x96 | RGBA | 15 | `#6c655c` `#090807` `#4a4540` `#151413` `#33302c` `#22201e` | ui/hud/orb.tscn |
| `ui/kit/panel_frame.png` | 64x64 | RGBA | 26 | `#151312` `#100f0e` `#151413` `#6c655c` `#4a4540` `#090807` | ui/theme/greedit_theme.tres |
| `ui/kit/slot.png` | 24x24 | RGBA | 14 | `#0a0909` `#0e0d0c` `#090807` `#151413` `#6c655c` `#030302` | ui/hud/hud_slot.tscn, ui/panels/character_panel.tscn, ui/panels/item_slot.tscn |
| `ui/kit/slot_glow.png` | 24x24 | RGBA | 3 | `#ffffff` `#ffffff` `#ffffff` | ui/panels/item_slot.tscn |
| `ui/kit/thin_frame.png` | 32x32 | RGBA | 15 | `#090807` `#151413` `#000000` `#4a4540` `#6c655c` `#33302c` | ui/panels/talent_column.tscn |
| `ui/kit/title_plate.png` | 48x18 | RGBA | 13 | `#33302c` `#4a4540` `#090807` `#5c321d` `#151413` `#6c655c` | ui/panels/talent_column.tscn |
| `ui/kit/tree_agilidad.png` | 104x264 | RGBA | 3 | `#9a9a9a` `#6a6a6a` `#d0d0d0` | progression/trees/agilidad.tres |
| `ui/kit/tree_fuerza.png` | 104x264 | RGBA | 3 | `#9a9a9a` `#6a6a6a` `#d0d0d0` | progression/trees/fuerza.tres |
| `ui/kit/tree_magia.png` | 104x264 | RGBA | 3 | `#9a9a9a` `#6a6a6a` `#d0d0d0` | progression/trees/magia.tres |
| `ui/kit/tree_vida.png` | 104x264 | RGBA | 3 | `#9a9a9a` `#6a6a6a` `#d0d0d0` | progression/trees/vida.tres |
| `ui/kit/tube_frame.png` | 20x64 | RGBA | 11 | `#090807` `#6c655c` `#151413` `#4a4540` `#22201e` `#000000` | ui/hud/xp_tube.tscn |

### slot
| Ruta | px | Modo | Colores | Paleta (más usados) | Dónde se usa |
|---|---|---|---|---|---|
| `ui/kit/icons/legacy_point.png` | 16x16 | RGBA | 6 | `#8e6a2c` `#090807` `#5a4119` `#c49a48` `#2a1f10` `#f0d58c` | ui/panels/talent_panel.tscn |
| `ui/kit/icons/slot_back.png` | 16x16 | RGBA | 1 | `#3a3530` | ui/panels/character_panel.tscn |
| `ui/kit/icons/slot_chest.png` | 16x16 | RGBA | 1 | `#3a3530` | ui/panels/character_panel.tscn |
| `ui/kit/icons/slot_feet.png` | 16x16 | RGBA | 1 | `#3a3530` | ui/panels/character_panel.tscn |
| `ui/kit/icons/slot_hands.png` | 16x16 | RGBA | 1 | `#3a3530` | ui/panels/character_panel.tscn |
| `ui/kit/icons/slot_head.png` | 16x16 | RGBA | 1 | `#3a3530` | ui/panels/character_panel.tscn |
| `ui/kit/icons/slot_legs.png` | 16x16 | RGBA | 1 | `#3a3530` | ui/panels/character_panel.tscn |
| `ui/kit/icons/slot_main_hand.png` | 16x16 | RGBA | 1 | `#3a3530` | ui/panels/character_panel.tscn |
| `ui/kit/icons/slot_neck.png` | 16x16 | RGBA | 1 | `#3a3530` | ui/panels/character_panel.tscn |
| `ui/kit/icons/slot_off_hand.png` | 16x16 | RGBA | 1 | `#3a3530` | ui/panels/character_panel.tscn |
| `ui/kit/icons/slot_potion.png` | 16x16 | RGBA | 1 | `#3a3530` | ui/panels/character_panel.tscn |
| `ui/kit/icons/slot_ring.png` | 16x16 | RGBA | 1 | `#3a3530` | ui/panels/character_panel.tscn |
| `ui/kit/icons/slot_shoulders.png` | 16x16 | RGBA | 1 | `#3a3530` | ui/panels/character_panel.tscn |
| `ui/kit/icons/slot_spell.png` | 16x16 | RGBA | 1 | `#3a3530` | ui/panels/character_panel.tscn |
| `ui/kit/icons/slot_talisman.png` | 16x16 | RGBA | 1 | `#3a3530` | ui/panels/character_panel.tscn |
| `ui/kit/icons/slot_waist.png` | 16x16 | RGBA | 1 | `#3a3530` | ui/panels/character_panel.tscn |
| `ui/kit/icons/slot_wrists.png` | 16x16 | RGBA | 1 | `#3a3530` | ui/panels/character_panel.tscn |

### talent
| Ruta | px | Modo | Colores | Paleta (más usados) | Dónde se usa |
|---|---|---|---|---|---|
| `ui/kit/icons/t_agilidad_crossed_daggers.png` | 16x16 | RGBA | 6 | `#090807` `#94681a` `#5b3e0e` `#cf9d33` `#2b1d07` `#f3d27a` | progression/talents/danza_de_acero.tres |
| `ui/kit/icons/t_agilidad_dagger.png` | 16x16 | RGBA | 5 | `#090807` `#5b3e0e` `#cf9d33` `#94681a` `#2b1d07` | progression/talents/manos_rapidas.tres |
| `ui/kit/icons/t_agilidad_eye.png` | 16x16 | RGBA | 6 | `#090807` `#94681a` `#cf9d33` `#5b3e0e` `#2b1d07` `#f3d27a` | progression/talents/ojo_certero.tres |
| `ui/kit/icons/t_agilidad_feet.png` | 16x16 | RGBA | 6 | `#94681a` `#090807` `#5b3e0e` `#cf9d33` `#f3d27a` `#2b1d07` | progression/talents/pies_ligeros.tres |
| `ui/kit/icons/t_fuerza_fist.png` | 16x16 | RGBA | 6 | `#93261a` `#090807` `#5a1712` `#c9452a` `#2a0c0a` `#f08a55` | progression/talents/brazo_de_hierro.tres |
| `ui/kit/icons/t_fuerza_hammer.png` | 16x16 | RGBA | 6 | `#090807` `#93261a` `#c9452a` `#5a1712` `#2a0c0a` `#f08a55` | progression/talents/golpe_pesado.tres |
| `ui/kit/icons/t_fuerza_horned_helm.png` | 16x16 | RGBA | 6 | `#090807` `#93261a` `#c9452a` `#5a1712` `#2a0c0a` `#f08a55` | progression/talents/coloso.tres |
| `ui/kit/icons/t_fuerza_skull.png` | 16x16 | RGBA | 6 | `#090807` `#93261a` `#5a1712` `#c9452a` `#f08a55` `#2a0c0a` | progression/talents/rompehuesos.tres |
| `ui/kit/icons/t_magia_crystal.png` | 16x16 | RGBA | 6 | `#2d4a9e` `#090807` `#1b2a63` `#4d7fd6` `#0d1230` `#a3c8f5` | progression/talents/mente_amplia.tres |
| `ui/kit/icons/t_magia_orb.png` | 16x16 | RGBA | 6 | `#2d4a9e` `#090807` `#1b2a63` `#4d7fd6` `#0d1230` `#a3c8f5` | progression/talents/torrente.tres |
| `ui/kit/icons/t_magia_spell.png` | 16x16 | RGBA | 6 | `#090807` `#2d4a9e` `#1b2a63` `#4d7fd6` `#0d1230` `#a3c8f5` | progression/talents/poder_arcano.tres |
| `ui/kit/icons/t_magia_star.png` | 16x16 | RGBA | 6 | `#090807` `#2d4a9e` `#1b2a63` `#4d7fd6` `#0d1230` `#a3c8f5` | progression/talents/catalizador.tres |
| `ui/kit/icons/t_magia_swirl.png` | 16x16 | RGBA | 6 | `#090807` `#2d4a9e` `#1b2a63` `#4d7fd6` `#0d1230` `#a3c8f5` | progression/talents/flujo_arcano.tres |
| `ui/kit/icons/t_vida_feather.png` | 16x16 | RGBA | 6 | `#090807` `#25702c` `#16441d` `#43a344` `#0b2110` `#9ad67a` | progression/talents/segundo_aliento.tres |
| `ui/kit/icons/t_vida_heart.png` | 16x16 | RGBA | 6 | `#25702c` `#090807` `#16441d` `#43a344` `#0b2110` `#9ad67a` | progression/talents/vigor.tres |
| `ui/kit/icons/t_vida_leaf.png` | 16x16 | RGBA | 6 | `#090807` `#25702c` `#43a344` `#16441d` `#0b2110` `#9ad67a` | progression/talents/regeneracion.tres |
| `ui/kit/icons/t_vida_potion.png` | 16x16 | RGBA | 6 | `#25702c` `#090807` `#16441d` `#43a344` `#0b2110` `#9ad67a` | progression/talents/aguante.tres |
| `ui/kit/icons/t_vida_tree.png` | 16x16 | RGBA | 6 | `#25702c` `#090807` `#16441d` `#43a344` `#9ad67a` `#0b2110` | progression/talents/corazon_de_roble.tres |

### binbun
| Ruta | px | Modo | Colores | Paleta (más usados) | Dónde se usa |
|---|---|---|---|---|---|
| `vfx/binbun/ElectricFX/preview.png` | 1920x1080 | RGBA | 5851 | `#000000` `#010101` `#020202` `#ffffff` `#030303` `#040404` | — |
| `vfx/binbun/ElementalMagicFX/icons/leaf.png` | 128x128 | RGBA | 494 | `#d0d0d0` `#cdcdcd` `#cbcbcb` `#c8c8c8` `#d2d2d2` `#cecece` | — |
| `vfx/binbun/shared/story_studio_02_1k.hdr` | - | - | - |  | assets/vfx/binbun/ElectricFX/electric_scene_free.tscn, assets/vfx/binbun/ElectricFX/electric_scene_full.tscn, assets/vfx/binbun/ElementalMagicFX/elemental_magic_scene_free.tscn (+2) |

### ground
| Ruta | px | Modo | Colores | Paleta (más usados) | Dónde se usa |
|---|---|---|---|---|---|
| `world/ground/clay_15.png` | 128x128 | L | 6 | `#c8c8c8` `#969696` `#000000` `#fafafa` `#646464` `#323232` | world/gen/normal/ground/desierto_dunas.tres |
| `world/ground/cobble_13.png` | 128x128 | L | 6 | `#000000` `#969696` `#c8c8c8` `#646464` `#fafafa` `#323232` | world/gen/normal/ground/nieve_fresca.tres |
| `world/ground/cobble_15.png` | 128x128 | L | 6 | `#000000` `#969696` `#c8c8c8` `#646464` `#fafafa` `#323232` | world/gen/normal/ground/bosque_verde.tres, world/gen/normal/ground/selva.tres |
| `world/ground/cobble_16.png` | 128x128 | L | 6 | `#000000` `#969696` `#646464` `#c8c8c8` `#fafafa` `#323232` | world/gen/normal/ground/desierto_dunas.tres |
| `world/ground/cobble_8.png` | 128x128 | L | 6 | `#000000` `#969696` `#c8c8c8` `#646464` `#fafafa` `#323232` | world/gen/normal/ground/bosque_hojarasca.tres, world/gen/normal/ground/selva_umbria.tres |
| `world/ground/cobble_9.png` | 128x128 | L | 6 | `#000000` `#969696` `#c8c8c8` `#646464` `#fafafa` `#323232` | world/gen/normal/ground/bosque_sendero.tres |
| `world/ground/dirt.png` | 128x128 | L | 5 | `#969696` `#646464` `#c8c8c8` `#323232` `#fafafa` | world/gen/normal/ground/bosque_hojarasca.tres, world/gen/normal/ground/bosque_sendero.tres, world/gen/normal/ground/bosque_verde.tres (+3) |
| `world/ground/dirt_patch.png` | 128x128 | L | 5 | `#646464` `#969696` `#323232` `#c8c8c8` `#fafafa` | world/gen/normal/ground/nieve_fresca.tres |
| `world/ground/grass.png` | 128x128 | L | 5 | `#646464` `#969696` `#c8c8c8` `#fafafa` `#323232` | world/gen/normal/ground/bosque_hojarasca.tres, world/gen/normal/ground/bosque_sendero.tres, world/gen/normal/ground/bosque_verde.tres (+4) |
| `world/ground/gravel.png` | 128x128 | L | 4 | `#646464` `#323232` `#c8c8c8` `#969696` | world/gen/normal/ground/bosque_hojarasca.tres, world/gen/normal/ground/bosque_sendero.tres, world/gen/normal/ground/bosque_verde.tres (+6) |
| `world/ground/ice.png` | 128x128 | L | 5 | `#c8c8c8` `#969696` `#fafafa` `#646464` `#323232` | world/gen/normal/ground/nieve_fresca.tres |
| `world/ground/sand.png` | 128x128 | L | 4 | `#969696` `#fafafa` `#646464` `#c8c8c8` | world/gen/normal/ground/desierto_canon.tres, world/gen/normal/ground/desierto_dunas.tres |
| `world/ground/slabs_22.png` | 128x128 | L | 6 | `#000000` `#c8c8c8` `#646464` `#969696` `#fafafa` `#323232` | world/gen/normal/ground/desierto_canon.tres |
| `world/ground/snow.png` | 128x128 | L | 4 | `#c8c8c8` `#969696` `#fafafa` `#646464` | world/gen/normal/ground/montana_roca.tres, world/gen/normal/ground/nieve_fresca.tres, world/gen/normal/ground/nieve_tundra.tres |
| `world/ground/snow_path.png` | 128x128 | L | 4 | `#969696` `#c8c8c8` `#646464` `#fafafa` | world/gen/normal/ground/montana_roca.tres, world/gen/normal/ground/nieve_tundra.tres |
| `world/ground/tree_patterns.png` | 512x128 | L | 5 | `#969696` `#646464` `#c8c8c8` `#323232` `#fafafa` | world/game_3d.tscn |
| `world/ground/tufts.png` | 36x10 | LA | 4 | `#c8c8c8` `#646464` `#969696` `#fafafa` | world/game_3d.tscn |
