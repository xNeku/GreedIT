# AGENTS.md: reglas del proyecto GreedIT

Este archivo lo leen **todas** las IAs que trabajan en el repo (Claude Code, Codex...) y también las personas.
Si cambias una convención, actualiza este archivo en el mismo commit.

## Contexto

- Motor: **Godot 4.7**, GDScript con tipado estático, renderer *Compatibility* (OpenGL).
- Juego: ARPG coop **3D con cámara isométrica** (estilo Diablo). Diseño en `docs/GDD.md`, tareas en `docs/BACKLOG.md`.
- Idioma: comentarios, docs y textos del juego en **español**. Identificadores de código en **inglés**.
- **Diseño del dueño = Notion** (página Greedit): 🗺️ Progreso (fases en orden, base de datos Objetos, ❓ Preguntas y
  contradicciones) y ⚙️ Sistemas (familias de armas, loot, crafteo y gemas, profesiones, Legado, Armas, magias). Se ve en
  el **mapa de progreso** (https://claude.ai/artifact/Dj6ocnWYdrGEZc1XNHdzW5; su código y `data.json` en `docs/progreso/`).
  Las armas y armaduras de cada fase se apuntan en **Progresión de objetos** (https://claude.ai/artifact/1o3JVHXZuxGKqGXRMghNkg;
  código en `docs/objetos/`, los datos viven en la base de datos del artefacto).
  **Notion se toca solo al final de la sesión o cuando el dueño lo pida** (cada llamada pide permiso y corta el trabajo):
  mientras tanto se apunta lo que hay que cambiar. Flujo: el dueño edita Notion y avisa; se contrasta con el resto, se actualizan `data.json` y el mapa (se publica en la
  misma URL) y lo que choque se apunta en ❓. Si Notion y el GDD no coinciden, manda Notion.

## Norma de arte: las decisiones artísticas las toma el dueño

- **Nunca** decidas tú el aspecto: filtros, shaders, luz, color, estilo del escenario, modelos o UI nueva.
  Enséñale opciones (capturas de ejemplo) y que elija. Lo mismo para generar escenario o arte: **no generes
  nada artístico sin permiso** (gasta tokens y no es lo que quiere).
- Los assets del mundo los elige él (te pide sitios donde buscarlos). Que el personaje de muestra sea low poly
  no obliga a que el resto del juego lo sea.
- Lo técnico (rendimiento, bugs, código, red) sí puedes decidirlo tú.
- **Suspendida por ahora para el combate** (lo pidió el dueño, diciembre 2026): los efectos, estelas, impactos y
  modelos de armas de prueba los hace Claude por código (`tools/gen_fx.gd`; los modelos, con Sculta en `tools/sculta/`) y los
  enseña en el Combat Lab. Esos generadores crean escenas que luego se pueden retocar en el editor, pero si se vuelven
  a ejecutar las pisan (`--restyle` toca proyectiles y zonas existentes).

## Regla de oro: escenas y nodos reales

- Todo lo que se pueda ver o tocar en el editor **es una escena (`.tscn`) o un recurso (`.tres`)**.
  Nada de construir árboles de nodos, animaciones o UI por código en `_ready()`.
- El código **instancia** escenas (`PackedScene.instantiate()`), no las fabrica.
- Las animaciones viven en `AnimationPlayer` dentro de la escena. Los números de balance viven en recursos (`WeaponData`...).
- Objetivo: que el dueño del proyecto pueda abrir cualquier escena en el editor y retocarla sin tocar código.

## Estructura

```
assets/                 arte (solo datos, sin lógica)
  _inbox/               buzón: zips de packs para probar (van a la rama `inbox`, no a main; ver su README)
  models/               modelos 3D (.glb/.gltf), de muestra y CC0:
    quaternius/         personaje base (Universal Base Characters) y Universal Animation Library: SOLO los archivos
                        que usa el juego (los packs enteros pesan cientos de MB; si hace falta algo más, se copia
                        ese archivo suelto). La ropa modular se quitó hasta que haya diseños propios.
                        `Fantasy Races[Standard]/`: orcos y elfos de los bichos (licencia QAL, ver su README),
                        aligerados con `tools/slim_glb.py` (solo la textura de color, a 512 px)
    kaykit_adventurers/ flechas (weapons/) y animaciones de armas (animations/KayKit_Animations.glb)
    lowpoly_environment/ pack de entorno del dueño (árboles, rocas, arbustos, plantas, troncos, montañas)
    greedit_weapons/    armas propias: diseño de Gemini (lámina), modelo de Claude con Sculta (tools/sculta/*.sculta)
    retarget/           mapas de huesos para compartir animaciones entre esqueletos (ver su README)
    pixel_look_import.gd  script de importación de todos los modelos (estilo del juego)
  materials/            world_lit.gdshader: el material de todo el juego; world_light.gdshaderinc: luz y recorte
                        que comparte con el suelo, los árboles y las matas
  world/ground/         dibujos del suelo, de los árboles y de las matas (grises = índice de tono): los GENERA
                        tools/gen_ground.py (como el kit de la UI: se cambia el script y se vuelve a ejecutar)
  vfx/binbun/           efectos de BinbunVFX (CC0, de prueba): fuego, rayo y estados (ver assets/vfx/README.md)
  vfx/rayo/             dibujos de la magia de rayo en 5 grises (Gemini, lote 7): los colorea el juego con la rampa
  ui/icons/             iconos de objetos (bolsa, equipo, HUD; los de materiales, provisionales, de gen_ui_kit.py)
  ui/kit/               arte de la interfaz (marcos, huecos, orbes, tubo, iconos de talentos y de ranuras): lo GENERA
                        tools/gen_ui_kit.py (no se pinta a mano; se cambia el script y se vuelve a ejecutar)
  ui/fonts/             Jacquard 12 (títulos) y Jersey 10 (texto), OFL
src/
  autoload/             Events (bus de señales), GameFeel (hitstop, pantalla completa), Net (solo / host / unirse),
                        ArtSwap (tecla F9: arte original / arte v2 de assets_v2/)
  characters/           Avatar3D, hero/ (el personaje), base/ (materiales y shaders del cuerpo base)
  equipment/            ItemData, EquipmentData, Weapon3DData, Attack3D, Spell3DData; items/ (.tres) y weapons/ (escenas de los modelos de armas)
  combat/               HitData, Hitbox3D, Hurtbox3D, Projectile3D, Explosion3D, DamageLabel3D, OneShotFX,
                        projectiles/, fx/
  player/               Player3D (equipo, bolsa, estamina, racha de golpes, talentos)
  magic/fx/             efectos de magia: MagicSprite3D (dibujo en 5 grises animado), LightningArc3D (rayo entre puntos),
                        MagicAura3D (auras de bufos), shaders/ (magic_sprite: rampa de 5 colores) y rayo/ (escenas)
  progression/          TalentData y TalentTree: árbol de Legado (talents/*.tres, trees/*.tres); FamilyData
                        (families/*.tres) y WeaponMastery: maestría por familia de armas y casillas de combo
  enemies/              Mob3D (mob.tscn) + MobData (types/*.tres), MobDirector (aparición), muñeco de entrenamiento
  loot/                 LootDirector (botín y experiencia al matar), LootDrop (objeto en el suelo), RarityData
                        (rarities/*.tres), LootTable (tables/*.tres), fx/ (haz, anillo, chispas, subir de nivel)
  world/                Game3D (red + jugadores), game_3d.tscn (el mundo), DayNightCycle, FollowCamera3D, PixelView + filtro
    gen/                generador de mundo: WorldGenerator (mapa grande), WorldStreamer (trozos), WorldSettings,
                        BiomeData, GroundVariant (versión del suelo), TreeData + TreeBuilder (árboles por código),
                        DecorationData; normal/ = reglas, biomas, ground/ (versiones del suelo) y trees/ (.tres)
    ground/             shaders del suelo pixel art, de los árboles y de las matas
  ui/                   menú principal, menú de Esc, HUD (hud_3d), nombres del botín, lista de lo recogido, mapa (M)
    hud/                orbes de vida y maná, barras (estamina, combo), tubo de experiencia, shaders pixelados
    panels/             personaje y bolsa (C), árbol de Legado (T), Maestro de armas (K), huecos de objeto, ayudas (tooltips)
    theme/              greedit_theme.tres: el tema de TODA la interfaz (puesto en el proyecto)
assets_v2/              arte v2 aprobado (lo copia art_upgrade/tools/postprocess.py --approve; map.json dice qué sustituye)
art_upgrade/            arte v2 con Gemini: inventario, guía (STYLE.md), manifest, referencias, postproceso, compare.html
tools/                  scripts sueltos (gen_ui_kit.py, gen_ground.py, slim_glb.py); sculta/ = modelos de armas en Sculta-Pipe
                        (y gen_*.py que escriben los .sculta de las armas con muchas piezas)
tests/                  test de humo, test de red (host + cliente) y capturas (ui_shots, loot_shots, world_shots)
archive/                cosas guardadas fuera del juego (`.gdignore`): armas/ = ataques completos de antes
docs/                   GDD, backlog y progreso/ (código del mapa de progreso; el diseño vive en Notion, ver «Contexto»)
```

Cada cosa vive en una carpeta por funcionalidad, con su escena, su script y sus datos juntos.

## Convenciones de código

- `snake_case` para archivos, variables y funciones. `PascalCase` para nodos y `class_name`.
- Tipado estático siempre (`var x: int`, `-> void`). Usa `class_name` en scripts reutilizables.
- Valores ajustables con `@export` (agrupados con `@export_group`) y un comentario `##` que explique qué hacen.
- Comunicación entre sistemas con **señales**. Lo global va por el autoload `Events`.
- Nada de rutas absolutas de nodos tipo `/root/...`. Usa `@export var x: Node` o `%UniqueName`.

## Red: el juego SIEMPRE es coop

El juego está escrito como multijugador desde la base, aunque juegues solo (en solo se usa un
`OfflineMultiplayerPeer`: eres el peer 1 y mandas sobre todo). **Todo lo nuevo tiene que respetar estas reglas:**

1. **Quién manda (multiplayer authority)**: cada jugador manda sobre su `Player` (authority = su peer id).
   El **host (peer 1)** manda sobre todo lo demás: mobs, muñecos, spawners, mundo.
2. **Solo simula quien manda**: IA, física, vida, cooldowns... dentro de `if is_multiplayer_authority():`
   (en el jugador, `Player.is_local()`). Las copias de los demás solo dibujan.
3. **Daño**: lo calcula quien golpea y lo **aplica quien manda sobre la víctima**. `Hurtbox.receive_hit()` ya
   reenvía el golpe por RPC si hace falta: tú solo llama a `receive_hit()` desde la copia que manda sobre el atacante
   (`Player3D._on_hitbox_hit` y `Explosion3D` ya comprueban que el jugador sea local; los ataques de mobs, que seas el host).
4. **Efectos para todos**: quien aplica el golpe avisa con una RPC `@rpc("authority", "call_local")`
   (p. ej. `TrainingDummy3D._show_hit`) que pinta números, destellos y partículas en todos.
5. **Estado continuo** (posición, vida, animación...) → nodo `Sync` (`MultiplayerSynchronizer`) de la escena.
   **Momentos puntuales** (disparos, efectos) → RPC (`Player3D._fire`, `Player3D._spawn_fx`). La animación del
   jugador viaja como texto en `net_anim` ("clip#contador#velocidad").
6. **Crear cosas en red**: los nodos que deben existir en todos los peers los crea el host y los replica un
   `MultiplayerSpawner` (`PlayerSpawner` en `game_3d.tscn`). Añade la escena a su lista y usa
   `add_child(nodo, true)` para que el nombre sea igual en todos. Proyectiles y efectos rápidos no van por spawner:
   cada peer crea su copia (las de los demás son solo visuales, `visual_only`).
7. **Botín**: el host decide. Los objetos caen al suelo con `LootDirector.drop()` (los replica `LootSpawner`); el
   jugador que pasa por encima se lo pide al host, que se lo da:
   `player.receive_item.rpc_id(player.get_multiplayer_authority(), ruta_objeto, ruta_rareza)`. La experiencia igual:
   `player.gain_xp.rpc_id(...)` (solo se acepta si la manda el host).
8. Lo local de cada jugador (inventario, maná, recolección, prompts, HUD, cámara) vive en su ordenador.

Flujo: `main_menu` → `Net.play(modo)` → carga `game_3d.tscn` → `Game3D._ready()` llama a `Net.start()` y crea los
jugadores (`_spawn_player` corre en todos los peers y pone el dueño). Un cliente pide su jugador con `_request_spawn`.

## El juego

- **Capas de física**: 1 world, 2 player, 3 enemies, 4 player_attacks, 5 enemy_hurtbox, 6 player_hurtbox,
  7 enemy_attacks, 8 interactables.
- **Look** (elegido por el dueño en el Look Lab, https://claude.ai/artifact/72cQRp1pfboZeHSb1yLZGM):
  - El mundo vive dentro de `PixelView/World` (un `SubViewport`) y se pinta a 960x540 en 1080p, ampliado sin
    suavizado (`PixelView.pixel_scale`). El HUD va fuera, a resolución normal (el proyecto usa `canvas_items`).
  - **Un solo material para todo**: `assets/materials/world_lit.gdshader` (color + textura sin suavizar, sin brillos).
    Luz **suave de día y por bandas de noche** según el ajuste global `light_bands` (0 = suave, 4 = cuatro bandas).
    Sin contorno. El script de importación `assets/models/pixel_look_import.gd` pone este material a todos los
    modelos: **un modelo nuevo tiene que llevar ese "Import Script"**. Materiales hechos a mano: ShaderMaterial con
    ese shader (`albedo_color`, `albedo_texture`).
  - Filtro final `pixel_post.gdshader` (brillo, curva de cine ACES, temperatura, contraste, saturación, tinte de
    sombras, viñeta), con las mismas fórmulas que el Look Lab; valores en `pixel_post_material.tres`. El Environment
    va con tonemap lineal. Las bandas de noche solo afectan al sol/la luna (antorchas y hechizos siempre suaves).
  - **Ciclo de día y noche** (`DayNightCycle`, nodo `DayNight` del mundo): el sol sale por el este y se pone por el
    oeste (las sombras giran), de noche la luna con luz fría y las antorchas del grupo `night_lights` encendidas.
    Colores y fuerzas por hora en degradados y curvas del inspector (amanecer/atardecer cálidos). `light_scale`
    calibra la luz de Godot con la del Look Lab. La hora la lleva el host y se sincroniza cada 2 s.
  - **Menú de Esc** (`src/ui/options_menu.tscn`): hora del día (amanecer, mediodía, atardecer, noche, parar el
    tiempo), fuerza de sol/luna/ambiente/antorchas, bandas de noche y filtros de imagen, en directo. "Copiar ajustes"
    copia los valores para pegárselos a Claude.
  - Cámara `FollowCamera3D` **ortográfica isométrica** estilo Diablo (giro 45°, 30° desde el suelo = líneas 2:1),
    zoom con + / - (`size` = alto visible en metros). Se pega a la rejilla de píxeles
    (`pixel_snap`) y le pasa a `PixelView` el resto (`snap_offset`) para un scroll suave.
  - **Interpolación de física** activada en el proyecto: lo que se mueve en
    `_physics_process` se dibuja suave aunque la pantalla vaya a 120 Hz. La cámara lee
    `get_global_transform_interpolated()` y tiene la interpolación apagada (se mueve en `_process`).
- **Interfaz** (encargada por el dueño con referencias de Diablo / Path of Exile; capturas: `tests/ui_shots.tscn`):
  - Pixel art en la rejilla de la UI (960x540 ampliado x2): 1 unidad = 1 píxel del kit. Hierro ennegrecido con óxido y
    algún toque de latón; rampas de 5 tonos con tramado, como el suelo. Todo el arte sale de `tools/gen_ui_kit.py`.
  - Tema global `src/ui/theme/greedit_theme.tres`: paneles con el marco de hierro, botones, ayudas y las variantes
    `TitleLabel` (Jacquard), `BigTitleLabel` (números grandes), `MutedLabel` y `BoxPanel`. Las fuentes pixel solo se ven
    nítidas a su tamaño: texto a 9 y títulos a 10 (con `FontVariation` que los cuadra a la rejilla), grandes a 21.
  - HUD: abajo los orbes de vida y maná (`HudOrb`, shader de líquido con remolino) unidos por un puente con la barra de
    combo (amarilla, racha de golpes) y la de estamina (verde); a los lados el arma puesta y el hechizo, y tras el hechizo
    los huecos de Q y E (`HudEffectSlot`: tecla encima, marco que brilla y barrita con el tiempo que queda; en
    enfriamiento, el icono a oscuras con los segundos). A la izquierda
    el tubo de experiencia (`XpBar`), todo el alto y pegado al borde. Lo que se toca con el ratón (orbes, tubo) enseña sus números al pasar por encima.
  - Paneles: **C** = personaje (equipo alrededor del muñeco 3D, que gira arrastrando) + bolsa + estadísticas;
    **T** = árbol de Legado; **K** = Maestro de armas (casillas de combo). Esc los cierra antes que el menú. Los huecos se arrastran o se usan con clic derecho.
- **Mundo generado** (diseño en `docs/GDD.md` §2; forma probada en el World Lab,
  https://claude.ai/artifact/N2H9aTAHKYeqoNqyyE3R6k):
  - `WorldGenerator` saca de la **semilla** el mapa grande (`WorldMap`: celdas de ~35 m con bioma, montaña, camino,
    zona de dificultad y sitios), con las reglas de `WorldSettings` (`src/world/gen/normal/normal_world.tres`). Tarda
    menos de 1 s y se guarda en `user://worlds` (si cambias el algoritmo, sube `WorldGenerator.VERSION`).
  - `WorldStreamer` (nodo `Land` de `game_3d.tscn`) monta el mundo por **trozos de 32 m** alrededor de los jugadores.
    Los datos de cada trozo (alturas, máscaras, árboles, matas) se calculan en hilos (`WorkerThreadPool`) y se montan
    en el hilo principal; `is_ready_at(pos)` dice si ya está el suelo debajo.
  - **Aspecto** (el del laboratorio de suelos, https://claude.ai/artifact/CfXXEhpv7dnYhTYm6WzKnr; GDD §2):
    - **Suelo pixel art** calculado texel a texel en `src/world/ground/ground.gdshader` (24 texels/m): fondo, dos
      manchas y camino, con bordes mordidos y punteados, relieve falso, juntas y sueltos (hojas, piedras). Cada trozo
      le pasa dos texturas pequeñas de control (`ctrl_a`: máscaras cada 0,5 m; `ctrl_b`: versión del suelo).
    - Cada bioma tiene varias **versiones del suelo** (`BiomeData.ground`: `GroundVariant`, paletas y valores del
      laboratorio) que se mezclan por subzonas (`ground_zone_size`).
    - **Caminos dibujados** en el suelo siguiendo los del mapa (suavizados y serpenteando, `road_wiggle`), salvo en
      biomas con `has_roads = false` (desierto).
    - **Cordilleras de picos** cubiertas con el mismo suelo (ladera pintada de lado). No se suben: la colisión lleva
      una pared invisible donde hay bastante montaña (`wall_from`, `wall_height`).
    - **Árboles y cactus por código** (`TreeData` + `TreeBuilder`: roble, pino, seco, saguaro, nopal, biznaga) con
      dibujos proyectados como el suelo; **matas** de hierba en MultiMesh. Densidades en cada `GroundVariant`.
      Norma del dueño: **pocos elementos y bien hechos**, mejor un suelo bonito que pantalla llena.
    - **Color**: en el renderer Compatibility los colores se usan tal cual (sRGB, sin pasarlos a lineal), igual que
      world_lit. El laboratorio tenía más luz que el juego: `light_gain`, `sun_gain` y `tree_light_gain` del
      `WorldStreamer` lo calibran, solo de día (global `daylight`, lo pone `DayNightCycle`).
    - Agua (ríos, lagos, hielo, lava) aún no está.
  - `DecorationData` (modelos sueltos en MultiMesh) sigue disponible en `BiomeData.decorations`, ahora vacío.
  - Capturas: `tests/world_shots.tscn` (con render; `--only=bosque`, `--hour=22`, `--zoom=`).
  - En red no se manda el mapa: todos los peers lo generan con la misma semilla (`Land.world_seed`).
  - El inicio (la base) está en el origen y llano (`base_radius`). **No se recorta lo que tapa al jugador** (el dueño
    no lo quiere en ningún sitio; en cuevas se quitará el techo entero). `occlusion_cutout` sigue en el shader, apagado.
  - Tecla **M**: mapa de prueba con biomas, montañas, caminos, sitios y jugadores (`src/ui/world_map_view.gd`).
- **Bichos** (de prueba, `src/enemies/`): `mob.tscn` (Mob3D) vale para todos; lo que cambia va en su `MobData`
  (`types/brute|runner|fatso|shooter.tres`: vida, daño, velocidad, distancia de ataque, animaciones, tamaño y tinte,
  proyectil). El cuerpo es una escena de `src/enemies/bodies/` (orco, orca, elfa, elfo de Fantasy Races; se visten
  como el héroe: el esqueleto y las animaciones de UAL1 con el maniquí oculto y dos piezas de equipo de serie,
  `<raza>_body.tres` con su piel `<raza>_skin.tres` y `<raza>_head.tres` con ojos y pelo). Para otra variante de
  color: duplica la piel y cambia la textura (`Textures/` trae 2 más por raza). `mob_body.tscn` es el maniquí viejo.
  `MobDirector` (en `game_3d.tscn`) los hace aparecer sin parar alrededor de los jugadores que están fuera de la zona
  segura de la base (`safe_radius`, marcada en el suelo con `SafeZoneRing`), hasta un tope por jugador, con nivel
  según la zona de dificultad, y borra los que se quedan lejos. Solo el host simula y crea (MobSpawner); `Sync` reparte
  posición, giro, animación (`net_anim`) y vida. Su daño al jugador va por `player.hurtbox.receive_hit()`.
- **Botín y experiencia** (`src/loot/`): al morir un bicho (`Events.mob_died`, solo en el host) `LootDirector`
  reparte su experiencia (`MobData.xp`) entre los jugadores cercanos y tira su tabla (`MobData.loot` o
  `default_table`). Cada objeto sale con una **rareza** (`RarityData`: común, poco común, raro, épico, legendario),
  que dice su color, su peso y su espectáculo: arco, vueltas, botes, estela, haz de luz, anillo, luz, chispas,
  flotar, vibración y sonido. Los bichos de nivel alto suben las rarezas buenas (`luck_per_level`). El objeto
  (`LootDrop`) cae en un arco y se recoge pasando por encima; su nombre lo pinta el HUD (`LootLabels`, nítido y sin
  pisarse). Nivel: `Player3D.level` (sincronizado), `xp`, `xp_to_next()`, 1 punto de Legado por nivel
  (`legacy_points`); lo recogido va a la bolsa (`Player3D.inventory`, panel C). **Tecla L** (prueba, solo el host):
  tira un objeto de cada rareza delante de ti (tabla `test_table`). Capturas: `tests/loot_shots.tscn` (con render).
  - **Estilo Terraria**: los bichos sueltan sobre todo materiales y experiencia; el equipo sale rara vez
    (`tables/bosque.tres`, la de por defecto). Los materiales (`src/equipment/items/materials/`) son `ItemData` con
    `max_stack` > 1: `Player3D.add_item()` los apila (`"count"` en la entrada de la bolsa; el hueco enseña el número) y
    salen siempre comunes.
  - **Bajas**: cuentan para todos los que le hicieron daño (`Mob3D.damagers`; `killer_peer` = el último golpe). El host
    les manda `credit_kill` (solo se acepta del host): suma `Player3D.kills` (el taller a las 100, el altar a las 166) y
    experiencia de familia.
  - **Bolsa llena**: no se recoge (`Player3D.has_room_for()`, aviso «Bolsa llena» con `bag_full`); el objeto se queda en
    el suelo hasta que desaparece (`LootDrop.lifetime`).
  - **Tala**: cualquier golpe cuerpo a cuerpo (FRONT o AREA, puños incluidos) llama a `Player3D.try_chop()`, que busca
    el árbol con `WorldStreamer.tree_near()` y se lo pide al host (`request_chop`). El host cuenta los golpes
    (`TreeData.chop_hits`), avisa a todos con `_tree_hit` (se sacude o cae) y emite `Events.tree_felled`: `LootDirector`
    tira la madera (`TreeData.wood`, `wood_min`..`wood_max`). Vuelve a salir a los `regrow_time` s. Los ids de los
    árboles ("cx,cz,i") salen de la semilla, iguales en todos los peers. Los cactus no se talan (`wood` vacío).
- **Personaje** = `Avatar3D` (`src/characters/hero/hero.tscn`): la Universal Animation Library de Quaternius
  (`UAL1_Standard.glb`: esqueleto + animaciones; su maniquí va oculto) **retargeteada** al humanoide de Godot
  (`assets/models/retarget/`). Lo que lleva puesto es equipo de serie (`default_items`): `BODY` (cuerpo en ropa
  interior de Universal Base Characters), `FACE` (ojos y cejas), `HAIR` y `BEARD`. Las animaciones de armas vienen de
  la Universal Animation Library 2 (`UAL2_Standard.glb`, mismo esqueleto) y KayKit (`KayKit_Animations.glb`,
  retargeteado igual) vía `extra_animation_sources`; `Attack3D.recovery_clip` = vuelta a la guardia (las de UAL2 traen `*_Rec`); `clip_aliases` cambia la
  carrera/esquiva/golpe por las de Quaternius. **Animaciones mezcladas** (`clip_mixes`, `ClipMix` en `src/characters/clip_mix.gd`, recursos en `hero/mixes/`): una animación nueva con el cuerpo de una y unos huesos (las piernas) de un trozo de otra, y `bone_turns` para girar un hueso entero (p. ej. `WeaponR`: la hoja hacia delante). Ej.: `Dagger_Step_Stab` = directo de boxeo + paso de la caminata (golpe de la daga). Las armas se pegan a `HandR/GripR` y `HandL/GripL` (se colocan a mano
  en el editor). Cuando lleve ropa encima, el cuerpo debe usar `body_male_covered_material.tres` (solo dibuja cuello
  y cabeza) para que no asome por la ropa.
- **Jugador** = `Player3D`: el dueño simula; por `Sync` viajan posición, `yaw`, `net_anim` ("clip#contador#velocidad"),
  `charging`, las manos (`main_hand_path`, `off_hand_path`: ruta del recurso), el nivel y la vida. Al morir reaparece
  en su punto de salida; tras un golpe es invulnerable un momento.
  - **Equipo**: solo se usa lo que llevas puesto (no hay barra de objetos). `equipment` (ranuras de `EQUIP_SLOTS`) y la
    bolsa `inventory` viven en su ordenador; `equip_from_bag`, `unequip`, `move_in_bag`, `slot_for(item)`. Sin arma =
    `unarmed` (puños). Empieza con `starting_main_hand` (espada) y `starting_bag` (arco); **F7** (`debug_test_bag`)
    mete en la bolsa las de prueba (`test_bag`: manos de rayo y todas las armas de la Fase 1).
  - **Maestría** (nodo `Mastery`, `WeaponMastery`, `src/progression/`): cada arma tiene familia (`Weapon3DData.family`,
    `FamilyData` en `src/progression/families/`: Ligeras, Pesadas, Rango, Marcial, Lanzables; sin familia = todo abierto). La
    familia sube con los golpes (`register_hit`) y las bajas. Nivel 0 = 1 casilla de combo y la primera pieza; cada
    nivel abre una casilla más (`max_slots`) y desbloquea piezas (`Attack3D.unlock_level`, -1 = su posición; ocupan
    `slot_cost`) y extras (`hold_level`, `alt_extra_level`, `nth_level`, `stance_level`, `sequence_level`). El jugador
    pone las piezas en orden en el panel del **Maestro de armas (K)**, sin combos recomendados; `PlayerCombat3D.combo_chain()`
    es lo que sale con el clic izquierdo. **Golpe inicial por subfamilia** (diseño del dueño, «Tipos de golpe 1»; es
    la primera pieza del combo): daga = apuñalada hacia delante (muy rápida), machete = tajo de lado (rápida), espada =
    diagonal (media rápida), espadón = diagonal (media lenta), martillo = de arriba abajo (lenta), lucero = hacia delante
    (lenta), hachas = tajo de lado por el medio, vara = golpe recto, puños/palmas/patadas = el 1 de cada postura. **Rango** no hace cadena de combo
    (`max_slots = 1`, solo el disparo básico; la **lanza** es de Rango: clic = la lanzas) ni los **Lanzables** (igual); suben con efectos (cada tantos disparos, mantener, apuntar). Vive en el ordenador del dueño: la clave de red lleva el índice original
    (`0:combo2`), así que las copias no la necesitan. Los tests ponen `mastery.unlock_all` para probar todos los golpes.
  - **Estamina** (`max_stamina`, `stamina_regen` tras `stamina_regen_delay`): la esquiva gasta `dodge_stamina_cost`
    (`jump_stamina_cost` está a 0); sin bastante, `stamina_denied` hace parpadear la barra.
  - **Racha de golpes** (barra de combo): `register_hit()` en cada golpe nuestro (cuerpo a cuerpo, proyectil o
    explosión); se pierde a los `streak_timeout` s sin pegar. De momento solo se enseña (el diseño de qué da, pendiente).
  - **Legado** (talentos, GDD §4): `legacy_trees` (4 `TalentTree`), `talent_ranks`, `learn_talent`/`unlearn_talent`,
    `stat(clave)` suma lo de los talentos (`TalentData.STATS`: vida, maná, daño, velocidad...) y `_recalc_stats()` lo
    aplica. Los talentos de ahora son **de ejemplo** (`src/progression/talents/`): el diseño de verdad es del dueño.
- **Movimiento**: WASD relativo a la cámara. Salto estilo Conquer (se agacha y sale hacia donde corres; en lo alto
  esquivas golpes, `dodge_height`), aterrizaje con polvo. Shift = esquiva. Los ataques en el aire se hacen en el
  aire, sin caer en picado.
- **Armas** (diseño del dueño en Notion, página "Armas") = `Weapon3DData` (.tres) con sus **ataques** (`Attack3D`,
  sub-recursos editables en el inspector). Los ejecuta el nodo **`Combat`** del jugador (`PlayerCombat3D`,
  `src/player/player_combat_3d.gd`); `Player3D` solo le pasa los clics, el movimiento y el daño recibido.
  - **Clic izquierdo**: `combo` (cadena; `combo_window`), mantener según `hold_mode`: CHARGE (carga `heavy` hasta
    `max_charge_multiplier`), REPEAT (ráfaga del combo), CHANNEL (`heavy` canalizado mientras mantienes: ráfaga de la
    daga, lanzallamas, meditación) o SPRINT (carrerilla que corre más y ataca sin frenar). `nth_every`/`nth_attack`:
    cada tantos clics sale otro ataque (la plancha del rifle).
  - **Clic derecho**: `alt` (o la cadena `alt_combo`), `alt_hold` (mantener: carga o canalizado), `alt_counter` (justo
    tras un clic izquierdo), `alt_recast` (segundo clic: a la espalda del enemigo marcado o de vuelta al sitio marcado),
    `alt_air` (en el aire) o **guardia** (`guard` + `guard_release`/`guard_full_release` con clic izquierdo y
    `guard_shout` con el derecho; la furia sube con el daño recibido). **Escudos quitados por ahora** (lo pidió el dueño; estaban en el commit
    f29b7cb: `shield_round.tres`, `shield_moves.tres`, `allows_shield`).
  - **Posturas** (teclas 1, 2, 3; acciones `stance_1..3`): `stances` = otros `Weapon3DData` con sus ataques (artista marcial:
    puños/palmas/patadas; la vara mono/toro/serpiente se quitó hasta que tenga modelo), con `stance_cooldown`. `sequences` (`ComboSequence`):
    golpes de varias posturas seguidos que acaban en un remate. `same_stance_bonus` potencia quedarte en una postura.
  - **Mecánicas del arma**: velocidad o alcance que suben con cada golpe, resistencias por control (toro), golpes que se
    repiten y lanzan (serpiente), calor y sobrecalentamiento (lanzallamas).
  - Cada `Attack3D` dice: animación (`clip`, trozo `clip_start`/`clip_end`, velocidad, `windup`), golpes (`hit_time`,
    `hit_window`, `hits`), forma (`shape`: FRONT caja, AREA círculo, LINE línea, CONE cono), daño, qué le hace al
    enemigo (`launch`/`hang_time` lanzar y dejar colgado, `stun`, `slam` estampar, `pull_to` arrastrar, `bleed`, `burn`,
    `vulnerable`, `slow`, `mark` marcar, `crit_on_mark`, `detonate`), movimiento (`lunge`, `dash_*`, `hop`, `hover`,
    `leap` + `land_attack`, `plunge`, `teleport`, `invulnerable`, `recoil`), giros y volteretas procedurales
    (`spin_turns`, `flip_turns`), coste (estamina, maná), canalizar (`channel_*`, `release_attack`), proyectiles y
    zonas (`zone_scene`: `DamageZone3D` en `src/combat/zones/`, p. ej. lluvia de flechas, meditación, fuego).
  - Los **estados** de los enemigos (aturdido, lento, vulnerable, quemado, sangrando, marcas) los lleva su nodo
    `Status` (`CombatStatus3D`, `src/combat/combat_status.tscn`), dentro de `mob.tscn` y del muñeco. Los iconos son de
    prueba (puntos de color).
  - Para añadir un arma: duplica un `.tres` de `src/equipment/items/`, ponle icono (`assets/ui/icons/`) y familia, y
    métela en `test_bag` de `player_3d.tscn` (o en una tabla de botín). Todas las armas usan modelos propios (ver «Armas
    diseñadas con Gemini y modeladas con Sculta»). Las del dueño sin modelo se quitaron (vara, ballesta, láser,
    lanzallamas, espadas del berserk); sus ataques están en el historial de git (commit e3784b9, el anterior a quitarlas).
  - **Por ahora cada arma solo tiene su golpe inicial** (lo pidió el dueño: «todo lo no mencionado fuera»): sin combos
    largos, mantener, clic derecho, guardia ni armas dobles; el hacha y las dagas dobles se quitaron del juego. Los ataques
    completos de antes están guardados en `archive/armas/` (copias de los `.tres`, con `.gdignore`: Godot no los carga)
    para recuperar mecánicas cuando se diseñen.
  - **Lanzables** (familia `lanzables.tres`; `estrella_ninja_1`, `bomba_1`, `granada_1`) y la **lanza** (`lanza_1`, Rango):
    un ataque «Lanzar» con un proyectil que lleva el modelo del arma (`src/combat/projectiles/thrown_*.tscn`).
    `Projectile3D`: `spin`/`tumble` giran el nodo `Model` (tirabuzón), `fall_gravity` + `throw_up` = tiro en arco que cae
    donde apuntas (`aim_point`, lo pone `PlayerCombat3D._fire`; hasta `max_throw` m), `roll` = rueda por el suelo
    (granada) y frena con `roll_friction`. La estrella atraviesa (`pierce`); bomba y granada explotan.
- **Hechizos**: `Player3D.spells` (lista de `Spell3DData`); **girar la rueda** cambia de hechizo (`spell_index`, el HUD
  lo enseña junto al orbe de maná) y el **clic de la rueda** lo lanza. Cada `.tres` (`fireball`, `fire_bolt`, `lightning_ball`,
  `lightning_bolt`) dice maná, enfriamiento, daño y su `cast` (un Attack3D con el proyectil). Los proyectiles con
  `explosion_scene` explotan (`Explosion3D`: daño en área, solo en el dueño). Los de prueba usan los efectos de
  BinbunVFX (`assets/vfx/binbun`) metidos dentro de nuestras escenas (`src/combat/projectiles`, `src/combat/fx`).
- **Magia de rayo** (diseño del dueño en Notion, página «magias»; arte del lote 7 de Gemini en `assets/vfx/rayo/`):
  - **Manos de rayo** (`lightning_hands.tres`, arma MAGIC): clic = rayo en cadena (`Attack3D.chain_targets`: el primero,
    el enemigo más cercano al ratón; salta al más cercano que no haya tocado, `chain_falloff` de daño por salto; sale una vez
    de cada mano), mantener = cadena canalizada (gasta maná), derecho = rayo del cielo en el ratón (zona `sky_strike.tscn`),
    derecho mantenido = tormenta (`zone_each_hit` + `zone_scatter`). `stun_chance` = aturde a veces; `shock` = aura de
    electrocutado (nodo `Shock` de `combat_status.tscn`, a los pies). `hand_fx` = bola en las dos manos mientras dura.
  - Hechizos de la rueda: **Wang** (zona `wang.tscn`: el sello se revela 1,5 s, aturde al entrar y revienta al acabar con
    `burst_effects`) y **Voltaje** (cono de 160° con el barrido). Los hechizos con forma o zona usan el daño del hechizo.
  - **Q = bufo, E = imbuir** (`Player3D.buff_spell`, `imbue_spell`: Spell3DData con `duration`). Lord of Thunder: más
    velocidad de movimiento y de ataque y crítico mientras dura (`stat()` los suma), cada crítico lo alarga. Queen of
    Thunder: cada golpe del arma rebota a `bounces` enemigos con `bounce_damage_pct` del daño (`PlayerCombat3D.on_hit_landed`)
    y la estela se pone morada con el dibujo del rayo en el filo (`Spell3DData.trail_material` =
    `trail_lightning_material.tres`, `fx_trail` con `use_sprite`).
    Las auras se ven en todos por `Player3D.auras` (Sync).
  - En red: la cadena y los rebotes son la RPC `_spawn_chain` (solo visual; el daño lo pone el dueño con `receive_hit`).
    Al cortar un canalizado, `net_move` se vacía para que las copias quiten la bola de las manos.
  - **Sin destellos amarillos** en los golpes de rayo (lo pidió el dueño): los golpes con `shock` llevan
    `HitFX.Flag.PLAIN` (sin chispa ni crítico genéricos, ya traen su chispazo azul) y el aturdido no saca estrellas
    si el bicho está electrocutado (lo dice su aura).
  - Dibujos en 5 grises: los colorea `magic_sprite.gdshader` con la rampa del material (azul del rayo; morado de la reina).
    Lo que cambia por copia (fotograma, revelado, destello, fundido) son **parámetros de instancia** (`instance uniform`,
    funcionan en Compatibility): un material vale para todas. 40 px = 1 m; el pivote con `QuadMesh.center_offset`. Los
    calcos del suelo se revelan por tonos (el blanco primero). `LightningArc3D` mide la cinta en píxeles de pantalla.
  - Las texturas de `assets/vfx/` llevan `detect_3d/compress_to=0` en su .import (si no, Godot las comprime y se estropean
    los grises).
  - Capturas: `tests/magic_shots.tscn` (`--zoom=`, `--hour=`).
- **Efectos y juice** (`src/combat/fx/`, los genera `tools/gen_fx.gd`): pixel art de colores sólidos (mezcla normal,
  no aditiva: lo aditivo se quema a blanco sobre la hierba) con bordes tramados (Bayer) a la rejilla de 960x540.
  - Shaders en `fx/shaders/`: `fx_sprite_*` (formas: brillo, estrella, anillo, humo, gota, esquirla, runa, tajo, cruz;
    `_top` = sin prueba de profundidad, para que el cuerpo golpeado no tape el impacto), `fx_streak*` (chispas
    alineadas con la velocidad), `fx_trail` (estela del arma), `fx_ghost` (fantasmas), `fx_fire`, `fx_crack` (suelo roto).
  - `BurstFX` (escenas de una vez: `impacts/hit_spark`, `hit_crit`, `hit_kill`, `launch_burst`, `slam`,
    `teleport_burst`, `block_spark`, `muzzle_flash`, `charge_full`; `BurstFX.spawn(escena, padre, sitio, hacia)`).
  - `HitFX.show()` lo llaman `Mob3D._show_hit` y `TrainingDummy3D._show_hit` (RPC a todos): chispa o crítico, polvo si
    lanza, estallido si mata; en el ordenador del que pega, además, parón (`hitstop`) y `camera_punch` (zoom de golpe,
    señal de `Events`).
  - `WeaponTrail3D` (`TrailMain`/`TrailOff` del jugador): estela entre `TrailBase` y `TrailTip`, que
    `Player3D._fit_trail` coloca a lo largo del modelo del arma; color = `Weapon3DData.trail_color`.
  - `GhostTrail3D` (`Ghosts`): fantasmas del cuerpo al ir rápido, al esquivar, saltar o teletransportarse. **Apagados por ahora** (`enabled = false` en el jugador: el dueño los quitó porque fallaban).
  - `PlayerCombat3D._update_juice` enciende estela y fantasmas en todos los peers (también en las copias); el golpe al
    suelo, el bloqueo y la carga completa van por la RPC `_juice`.
  - **Sin destello blanco** en los enemigos al golpearlos (lo pidió el dueño: juego masivo, basta con un aplastón
    pequeño, el tambaleo del muñeco y los efectos de estado).
  - Estados de los enemigos con efectos de verdad en `combat_status.tscn` (estrellas, fuego, gotas, hielo, runa).
  - `fx_sprite_*` acepta un **dibujo en 5 grises** (`use_sprite`, `sprite`, `sprite_frames`, `sprite_animated`) en vez
    de la forma calculada: el gris es el tono de la rampa. Sin dibujo, la fórmula de siempre.
- **Arte v2** (`art_upgrade/`, ver su `GEMINI.md`): Gemini genera, `tools/postprocess.py` limpia y reduce, lo aprobado
  va a `assets_v2/` y **F9** (`ArtSwap`) lo pone y lo quita en directo (texturas, tema, pieles, sprites de partículas,
  números de daño); lo que no tenga versión v2 se queda igual. Capturas antes/después: `tests/art_swap_shots.tscn`.
  Lotes 7, 8 y 9 = arte de la magia de rayo, fuego y hielo (guías `art_upgrade/RAYO.md`, `FUEGO.md`, `HIELO.md`;
  láminas guía en `art_upgrade/reference/rayo|fuego|hielo/`, las hace `tools/make_magic_refs.py`).
  - **Anim Lab** (https://claude.ai/artifact/FReje7SL6c8AXZjAZzMhkn): `tests/anim_lab.tscn` graba fotograma a fotograma el
    golpe inicial de cada arma (`--weapons=`; por defecto las de la Fase 1) desde la cámara del juego y de lado, con la fase
    de cada fotograma (arranque, golpe, recuperación) en `clips.json`; `tools/anim_lab_sheets.py` saca las tiras WebP y
    `lab.json` que usa la página. El dueño comenta cada arma en la página y Claude ajusta los `.tres` (o elige otra animación).
    `--clips=A,B` graba además el golpe con otras animaciones para compararlas.
  - Capturas: `tests/combat_reel.tscn` (graba cada ataque de un arma contra el muñeco con Movie Maker:
    `--weapon=espada_madera --out=carpeta`, deja `clips.json`) y `tests/weapon_shots.tscn` (`--icons=carpeta` pinta los
    iconos 48x48 de las armas; sin argumentos, un escaparate girando).
- **Armas diseñadas con Gemini y modeladas con Sculta** (modelador 3D por texto para IAs, https://github.com/wrong-nebula/sculta;
  se instala con `npm install -g sculta-3d`):
  1. Gemini entrega por arma una lámina ortográfica (frente, lado, medidas en metros, punto de agarre, 5 tonos planos),
     el icono 48x48 y un `weapon_meta.json`. Se guardan en `art_upgrade/reference/armas/<id>/`.
  2. Claude escribe el modelo en `tools/sculta/<id>.sculta` (Z = largo con el origen en el centro del mango, X = ancho,
     Y = grosor; colores = la paleta de la lámina, una pieza por color) y lo exporta:
     `sculta eval --strict --scene --out assets/models/greedit_weapons/<id>.glb --render vista.png tools/sculta/<id>.sculta`
     (el .glb sale con Y arriba: la hoja hacia +Y, como las de KayKit).
  3. El .glb lleva el Import Script del look (`pixel_look_import.gd`). La escena `src/equipment/weapons/<id>.tscn` lo
     amplía (tamaño de juego: a escala real no se leen en la vista isométrica; x2,4 las dagas, x2,2 espadas y hacha,
     x1,9 el martillo, x1,75 el espadón, x1,7 el arco (con las palas más gruesas que en la lámina), x1,5 el rifle) y el `.tres` del objeto la usa (`scene`), con su icono en
     `assets/ui/icons/<id>.png`. Las de filo a un lado (hacha, cuchillas) se modelan con el filo a +X y la escena las
     gira 180° sobre su largo (escala X y Z negativas), para que el filo vaya a -X como el hacha de KayKit.
  4. **Filo metálico**: el metal va en tres capas (plancha `#4a4540`, filo `#8f877b` más ancho y fino, y un brillo
     `#bdb5a6` en el borde): como el material no tiene brillos, el metal se lee por ese borde claro.
  5. Arco y rifle tienen otros ejes: el arco curva hacia +Y (la cuerda; en Godot queda a -Z, como el arco viejo) y el
     rifle se escribe con -Y = hacia la boca y Z = arriba (en Godot, cañón a +Z), con `tools/sculta/gen_fase1.py`.
  Armas hechas así y con qué ataques tenían (ahora solo el primero; el resto en `archive/armas/`):
  | Arma (`items/`) | Ataques |
  |---|---|
  | `espada_madera` (arma inicial) | espada de estilo: rectos, contraataque, marca y vuelta |
  | `carnicero_guerrero` (machete) | tajo de lado, diagonales, subida, lanzar la espada (la que vuela es este modelo), baile del demonio |
  | `espadon_cutre` | espadón: lateral, por encima, guardia con furia |
  | `martillo_cutre` | propio: martillazo, barrido, giro; carga = terremoto; der = salto aplastante; mantener der = molino |
  | `daga_simple`, `karambit_cutre`, `carnicero_daga` | daga (una mano); las dagas lanzadas usan el modelo de la daga simple |
  | `arco_madera` | arco largo: disparo, tensar, lluvia de flechas |
  | `lanza_1`, `estrella_ninja_1`, `bomba_1`, `granada_1` | lanzar |
  | Fase 1 (`daga_1`, `espada_1`, `espadon_1`, `martillo_1`, `hacha_1`, `hacha_pequena_1`, `vara_1`, `vara_madera`, `arco_cutre`, `arco_1`, `arco_pesado_1`, `rifle_1`) | solo el golpe inicial (hachas: tajo de lado por el medio; varas: golpe recto) |
  | `garrote_1` = «Lucero (pruebas)» | fuera de la progresión (el dueño: su diseño es el de un lucero, no el del Troll); solo en la bolsa de prueba, golpe hacia delante |
  Las de la Fase 1 y los lanzables salen de `tools/sculta/gen_fase1.py` (escribe sus .sculta; encargo a Gemini en
  `art_upgrade/ARMAS_FASE1.md`). Los iconos son los de Gemini, salvo la bomba (más simple que la lámina, lo pidió el dueño:
  pintado con `weapon_shots`). El rifle de caza cutre se quitó (sus ataques, en `archive/armas/`).
- **Aura de la esquiva**: `Player3D.dash_fx` (`src/combat/fx/dash_aura.tscn`, un `AuraFX`: efecto encima + tinte del
  cuerpo un rato). Sale en todos los peers por la RPC `_spawn_dash_fx`.
- En red, los ataques se identifican por clave `"<conjunto>:<hueco>"` (`0:combo2`, `1:alt`, `2:heavy/rel`, `0:seq3`,
  `spell0`..`spellN`, `.../land`); conjunto 0 = el arma, 1.. = sus posturas. `PlayerCombat3D._fire`
  (proyectiles), `_spawn_fx` (efectos) y `_spawn_zone` (zonas) son RPC; por `Sync` van `charging`, `stance_index` y
  `net_move` (el ataque en curso, para que las copias hagan los mismos giros y volteretas).

### Equipo y modelos propios (Blender)

Para que el arte nuevo encaje solo, los modelos se exportan como **glTF (.glb)** con un esqueleto humanoide y,
al importarlo en Godot, se le pone un **Bone Map** (Importar → Skeleton3D → Retarget). Así le valen todas las
animaciones del proyecto (las de Quaternius, las de armas de KayKit y las de Mixamo). Lo más cómodo: modelar
encima del esqueleto de Quaternius (`UAL1_Standard.glb`) y reutilizar `assets/models/retarget/ual_bone_map.tres`.
Huesos que usa el código (`Avatar3D.slot_bones`, nombres del humanoide):

| Ranura | Hueso | Qué va ahí |
|---|---|---|
| MAIN_HAND | `RightHand` (+ `GripR`) | arma principal (el mango en el origen) |
| OFF_HAND | `LeftHand` (+ `GripL`) | segunda daga, libro |
| HEAD | `Head` | casco, sombrero, capucha |
| BACK / CHEST | `UpperChest` | capa / piezas rígidas del pecho |
| OUTFIT | (con esqueleto) | conjunto de ropa entero de los personajes modulares |
| BODY / FACE / HAIR / BEARD | (con esqueleto) | cuerpo base, ojos y cejas, pelo y barba |

Dos tipos de pieza (`EquipmentData`):

1. **Rígida** (armas, cascos): un .glb suelto, modelado con el origen donde la agarra la mano. Se pega al hueso.
   Si queda torcida, se corrige con `position_offset` / `rotation_offset_degrees` en su `.tres`, no en código.
2. **Con esqueleto** (`skinned = true`: petos, pantalones, botas, ropa): en Blender se modela **encima del cuerpo base**
   y se pesa (*weight paint*) al **mismo esqueleto**. Se exporta en un .glb. Al equiparla, sus mallas se pasan al
   esqueleto del personaje y se deforman con TODAS sus animaciones. `hides_body_parts` oculta lo que tapa
   (nombres de `Avatar3D.body_parts`) para que no atraviese.

Las animaciones nuevas (de Blender o Mixamo retargeteadas al esqueleto) se añaden al `AnimationPlayer` del personaje
con su nombre y se usan desde los `.tres` de las armas.

## Rendimiento (el juego tendrá cientos de entidades)

- **Entidades quietas no gastan**: apaga `_physics_process`/`_process` cuando no hacen nada y enciéndelos al
  despertar (ver `TrainingDummy3D._sleep`). Textos y cosas que no cambian a cada frame: refrescar unas pocas veces
  por segundo.
- **Decoración estática** dentro de un nodo con `StaticBatcher` (`Nature`, `Ground`, `Mountains`): al empezar se
  juntan en MultiMesh por zonas (pocas llamadas de dibujo). El suelo no proyecta sombra.
- **Mallas primitivas** (esferas, cápsulas...) siempre con pocos segmentos: las de Godot por defecto tienen miles
  de triángulos.
- Pasadas extra de material (`material_overlay`, `next_pass`) solo mientras hacen falta.
- **Efectos nuevos** (proyectiles, explosiones...): añádelos a `ShaderWarmup` en `game_3d.tscn` para que su shader
  se compile al cargar y no dé un tirón la primera vez.
- Medir: `godot --headless --path . --fixed-fps 60 res://tests/perf_test.tscn -- --entities=300` (tiempo real de
  CPU por frame) y con render (sin `--headless`) para ver llamadas de dibujo y triángulos.

## Verificar antes de hacer commit

```bash
godot --headless --path . --import                       # reimporta y muestra errores de scripts/escenas
godot --headless --path . res://tests/smoke_test.tscn     # debe terminar con "SMOKE OK"
```

Si tocas algo de red (o cualquier cosa que se vea en coop), pasa también el test de red (dos copias del juego):

```bash
godot --headless --path . res://tests/net_test.tscn -- --role=host --port=7795 &
godot --headless --path . res://tests/net_test.tscn -- --role=client --port=7795   # "NET CLIENT OK" (y el host "NET HOST OK")
```

Si cambias combate o armas y el test falla, arréglalo o actualiza el test en el mismo commit.

## Git

- Commits pequeños y descriptivos, en español.
- Commitea los `.uid` que genera Godot (van junto a cada script/recurso). No commitees `.godot/`.

## Trabajo entre IAs

- Antes de empezar, lee `docs/BACKLOG.md` y marca en qué estás (`[~]` + tu nombre) para no pisaros.
- Al terminar, márcalo como hecho (`[x]`) y apunta en el backlog lo que hayas dejado pendiente.
