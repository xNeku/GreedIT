"""Datos del manifest de generación (arte v2 con Gemini).

Es la fuente de `art_upgrade/manifest.md` (lo escribe `build_manifest.py`) y de las medidas que usa el postproceso.
El estado de cada entrada NO va aquí: va en `art_upgrade/status.json` (así regenerar el manifest no lo pierde).

Cada entrada:
  id, file        identificador y nombre exacto del archivo que deja Gemini en art_upgrade/incoming/
  name            qué es (español)
  batch           lote (0 = anclas de estilo)
  anchor          ancla de estilo (las demás la usan de referencia)
  original        ruta del original (o de qué sale hoy si es una forma por código)
  dest            dónde va lo aprobado dentro de assets_v2/ (misma estructura que assets/)
  ask             lo que se le pide a Gemini: lienzo (relación de aspecto) y rejilla de píxeles del dibujo
  post            lo que hace el postproceso: tamaño final, rejilla de fotogramas, paleta, ajuste
  why             (partículas y efectos) qué opción se elige y por qué
  prompt          el prompt en inglés, completo (ya lleva el estilo, la paleta y las restricciones)
  refs            imágenes que se adjuntan (rutas dentro de art_upgrade/ o del proyecto)
  accept          criterios de aceptación
  blocked         (opcional) por qué no se puede generar todavía
"""

# --- Piezas comunes de los prompts ----------------------------------------------------------------------------

GAME = ("This is game art for GreedIT, a dark-fantasy isometric action RPG that looks like a 1990s PC game "
        "(Diablo II, Ultima Online era): heavy blackened iron with rust and a few brass touches in the interface, "
        "a saturated natural world, and bold shapes that stay readable at a very small size.")

BG = ("Background: one perfectly flat, solid magenta #FF00FF filling the whole image, with no shadow, gradient, "
      "texture or vignette on it. Nothing else in the image: no text, no letters, no labels, no watermark, "
      "no signature, no frame around the picture.")

UI_PAL = ("Use ONLY these colors: outline #090807; iron ramp #151413 #22201e #33302c #4a4540 #6c655c; rust "
          "#24140e #3d2215 #5c321d #7d4527; brass #2a1f10 #4a3619 #735626 #a07c3b #cfad66; dark inset "
          "#060605 #0a0909 #0e0d0c #131110. Shade with these 5-tone ramps from dark to light and use a 2x2 "
          "checkerboard dither between two neighbouring tones on larger areas. Light comes from the top-left: "
          "bright bevel on top-left edges, darker bottom-right edges. A 1-art-pixel #090807 outline around the "
          "outer silhouette. Rust appears as a few small patches, mostly in recessed areas.")

ICON_PAL = ("Use ONLY these colors: outline #090807; steel #1a1918 #2d2a27 #4a4540 #736b61 #aaa194 plus the "
            "highlight #d5e6f4; leather/wood #1e120a #3a2414 #5b3a20 #81572f #ad8150; brass #2a1f10 #4a3619 "
            "#735626 #a07c3b #cfad66. 5-tone ramps, light from the top-left, a 1-art-pixel #090807 outline around "
            "the whole silhouette, no anti-aliasing against the background.")

INDEX = ("Draw it as a GREYSCALE HEAT MAP using ONLY these 5 greys: #323232 (outer edge, coolest), #646464, "
         "#969696, #c8c8c8 and #fafafa (white-hot core). The game recolors every grey into a color ramp (fire, "
         "lightning, gold, poison...) exactly like the attached grey_index.png: copy the technique of its left "
         "example. Brightest in the core, darker toward the tips and edges. Where two greys meet over a large area "
         "use a 2x2 checkerboard dither; otherwise hard steps. No outline, no black, no other colors.")

TOPDOWN = ("Seen from directly above, lying flat on the ground (top-down, perfectly circular / symmetric, no "
           "perspective): the game squashes it into the isometric view by itself.")


def pixel(w: int, h: int, k: int) -> str:
    return ("Pixel art drawn on an exact %dx%d art-pixel grid and shown enlarged: every art pixel is one solid "
            "square block of %dx%d image pixels, all blocks the same size and aligned to a single grid. Hard edges "
            "only: no anti-aliasing, no blur, no soft gradients, no glow halo, no noise, no 3D render or photo "
            "look." % (w, h, k, k))


def grid(n: int, cols: int, rows: int, w: int, h: int) -> str:
    return ("A %d-frame animation laid out as a %d-column x %d-row grid of equal cells, read left to right, top to "
            "bottom. Each cell is %dx%d art pixels. The effect stays centered on the same point in every cell and "
            "never crosses into a neighbouring cell. Leave the magenta background between cells (draw no grid "
            "lines)." % (n, cols, rows, w, h))


REFS_UI = ["reference/style_board.png", "reference/palette.png", "reference/screens/ui/hud_console_crop.png"]
REFS_INDEX = ["reference/grey_index.png", "reference/style_board.png"]
REFS_ICON = ["reference/style_board.png", "reference/palette.png", "reference/upscaled/fireball_x16.png",
             "reference/upscaled/shield_round_x16.png"]

ANCHOR_UI = "incoming/hud_orb_socket_v2.png"
ANCHOR_ICON = "incoming/icon_dagger_v2.png"
ANCHOR_FX = "incoming/fx_star4_v2.png"
ANCHOR_MOB = "incoming/mob_brute_skin_v2.png"

ACCEPT_PIXEL = "Rejilla de píxeles limpia: al reducirla no quedan píxeles a medias ni bordes suavizados"
ACCEPT_BG = "Fondo magenta plano (se quita entero con la llave de color, sin halo rosa)"
ACCEPT_INDEX = "Solo los 5 grises (tras el ajuste de paleta no cambia más de un 5 % de los píxeles)"


def ui(id_, file, name, batch, original, size, k, aspect, body, accept, nine=None, anchor=False, extra_refs=()):
    w, h = size
    refs = (REFS_UI if anchor else REFS_UI + [ANCHOR_UI]) + ["reference/upscaled/" + u for u in extra_refs]
    acc = [ACCEPT_PIXEL, ACCEPT_BG, "Mismo hierro, óxido, latón y luz que el ancla del HUD"] + accept
    if nine:
        acc.append("Se puede estirar en 9 trozos con márgenes %s px (las esquinas no se deforman y el centro y los "
                   "lados se repiten sin cortes)" % nine)
    return {
        "id": id_, "file": file, "name": name, "batch": batch, "anchor": anchor, "original": original,
        "dest": original.replace("assets/", ""),
        "ask": "lienzo %s; dibujo de %dx%d píxeles a bloques de %d" % (aspect, w, h, k),
        "post": {"size": [w, h], "mode": "ui", "fit": "fill"},
        "prompt": " ".join([GAME, body, pixel(w, h, k), UI_PAL, BG,
                            "Match the attached style board and the attached approved HUD anchor exactly "
                            "(same iron, same rust, same rivets, same lighting)." if not anchor else
                            "Keep the identity of the attached current HUD (style board and enlarged original), "
                            "but make it richer and more hand-crafted."]),
        "refs": refs, "accept": acc,
    }


def fx(id_, file, name, batch, original, size, k, aspect, body, why, accept, frames=None, anchor=False,
       key_ref=None, topdown=False, extra_refs=()):
    w, h = size
    parts = [GAME, body]
    if topdown:
        parts.append(TOPDOWN)
    post = {"size": [w, h], "mode": "index", "fit": "fit"}
    if frames:
        n, cols, rows = frames
        parts.append(grid(n, cols, rows, w, h))
        parts.append(pixel(w * cols, h * rows, k))
        post.update({"size": [w * n, h], "grid": [cols, rows], "frames": n, "frame": [w, h]})
    else:
        parts.append(pixel(w, h, k))
    parts += [INDEX, BG]
    refs = list(REFS_INDEX)
    if not anchor:
        refs.append(ANCHOR_FX)
        parts.append("Match the line quality, dithering and pixel size of the attached approved effect anchor.")
    if key_ref:
        refs.append(key_ref)
        parts.append("The attached keyframe is the brightest, biggest moment of this animation: reuse its exact "
                     "shapes, pixel size and style, and build the other frames from it (growing in, then "
                     "breaking apart and fading out by shrinking and getting darker).")
    refs += list(extra_refs)
    acc = [ACCEPT_PIXEL, ACCEPT_BG, ACCEPT_INDEX] + accept
    if frames:
        acc.append("Los %d fotogramas están en su celda, del mismo tamaño y centrados en el mismo punto (no "
                   "'baila' al reproducirlo)" % frames[0])
    return {
        "id": id_, "file": file, "name": name, "batch": batch, "anchor": anchor, "original": original,
        "dest": "fx/" + file.replace("_v2", ""),
        "ask": "lienzo %s; %s" % (aspect, ("rejilla %dx%d de celdas de %dx%d píxeles a bloques de %d" % (
            frames[1], frames[2], w, h, k)) if frames else "dibujo de %dx%d píxeles a bloques de %d" % (w, h, k)),
        "post": post, "why": why, "prompt": " ".join(parts), "refs": refs, "accept": acc,
    }


# --- Las entradas, en orden -----------------------------------------------------------------------------------

ENTRIES = []

# Lote 0: anclas de estilo -------------------------------------------------------------------------------------

ENTRIES.append(ui(
    "A1", "hud_orb_socket_v2.png", "Marco de los orbes de vida y maná (ancla del HUD)", 0,
    "assets/ui/kit/orb_socket.png", (96, 96), 10, "1:1 (1024x1024)",
    "Draw the round iron socket that frames a health/mana orb in the HUD: a thick circular ring of riveted, "
    "blackened iron (outer radius 46 art pixels, the ring about 10 art pixels wide) with a thin brass lip on the "
    "inside edge, eight round rivets evenly spaced around it, small forged details or engraved notches between "
    "the rivets and a little rust. The inside of the ring (a circle of radius 34 art pixels in the exact center) "
    "is EMPTY and filled with the magenta background, because the liquid of the orb is drawn there by the game. "
    "At the very top of the ring leave a small flat seat (about 13 art pixels wide) where a gem is mounted later.",
    ["El agujero del centro es un círculo de 68 px de diámetro (radio 34) centrado: el líquido del orbe encaja "
     "sin huecos ni solapes", "El aro cabe en 96x96 (radio exterior ≤ 46)", "Se lee como hierro forjado, no "
     "como plástico ni piedra"],
    anchor=True, extra_refs=["orb_socket_x8.png"]))

ENTRIES.append({
    "id": "A2", "file": "icon_dagger_v2.png", "name": "Icono de la daga (ancla de iconos)", "batch": 0,
    "anchor": True, "original": "assets/ui/icons/dagger.png", "dest": "ui/icons/dagger.png",
    "ask": "lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56 (el juego lo pone a 48x48, x3)",
    "post": {"size": [48, 48], "mode": "icon", "fit": "fill", "art": [16, 16]},
    "prompt": " ".join([GAME,
        "Draw an inventory icon of a single steel dagger: a short double-edged blade with a central fuller line, "
        "a small brass crossguard, a wrapped dark leather grip and a round brass pommel. The dagger lies "
        "diagonally from bottom-left (pommel) to top-right (blade tip), centered, using about 14 of the 16 art "
        "pixels in each direction. Crisp highlight along the upper edge of the blade, the lower edge one tone "
        "darker.", pixel(16, 16, 56), ICON_PAL, BG,
        "Same family as the attached item icons (fireball, shield): same outline, same 5-tone shading, same "
        "chunky pixel size; much cleaner and more readable than the attached current dagger icon (a blurry "
        "3D render)."]),
    "refs": REFS_ICON + ["reference/upscaled/dagger_x16.png", "reference/upscaled/t_agilidad_dagger_x48.png"],
    "accept": [ACCEPT_PIXEL, ACCEPT_BG, "16x16 exactos (x3 = 48x48), en diagonal abajo-izquierda → arriba-derecha",
               "Se reconoce como daga a 48x48 en el hueco de la bolsa", "Contorno #090807 de 1 px alrededor",
               "≤ 14 colores, todos de la paleta"],
})

ENTRIES.append(fx(
    "A3", "fx_star4_v2.png", "Destello de 4 puntas (ancla de partículas)", 0,
    "forma STAR de src/combat/fx/shaders/fx_sprite_*.gdshader (hit_spark, hit_crit, charge_full, block_spark…)",
    (32, 32), 28, "1:1 (1024x1024)",
    "Draw a single four-pointed impact flash (a sharp sparkle star), used as the core flash when a weapon hits. "
    "Four long thin rays (up, down, left, right) tapering to one-pixel tips, the vertical and horizontal rays "
    "about 30 art pixels from tip to tip, a small diamond-shaped white-hot core, and short secondary rays on the "
    "diagonals only 4-6 art pixels long. Perfectly symmetric.",
    "Sprite suelto: lo ponen las CPUParticles3D que ya existen (cuadrado que mira a la cámara) con el color de "
    "su rampa; un dibujo sirve para dorado, azul, rojo… y el tramado queda igual que ahora.",
    ["Simétrica en los 4 ejes", "Las puntas acaban en 1 px", "El centro es #fafafa y los extremos #323232"],
    anchor=True, extra_refs=["reference/fx/sword_2.2.png"]))

ENTRIES.append({
    "id": "A4", "file": "mob_brute_skin_v2.png", "name": "Piel del Bruto (ancla de bichos)", "batch": 0,
    "anchor": True,
    "original": "assets/models/quaternius/Universal Base Characters[Standard]/Base Characters/Godot - UE/"
                "T_Superhero_Male_Dark.png",
    "dest": "models/mobs/brute_skin.png",
    "ask": "lienzo 1:1 (1024x1024), repintando la plantilla adjunta",
    "post": {"size": [256, 256], "mode": "skin", "fit": "stretch", "colors": 32},
    "prompt": " ".join([GAME,
        "Repaint the attached character body texture (a UV texture atlas of a male body: face in the top-left, "
        "torso, arms, hands and legs unwrapped flat) as the skin of a BRUTE, a hulking orc-like raider. Keep "
        "EVERY body part in exactly the same place, size and shape as in the attached texture (the image is wrapped "
        "onto a 3D model, so nothing may move). Grey-green leathery skin with darker green shadows, scars, crude "
        "red war paint stripes on chest and face, a heavy brow, small tusks painted on the lower face, dirty "
        "brown leather wraps on forearms and shins, ragged dark trousers where the original has black shorts. "
        "Painted like hand-made pixel-art texture: flat areas of color, 4-5 tones per material, simple shapes, "
        "no photographic detail, no tiny noise (it is seen at 60 pixels tall in the game).",
        "Background: keep the same layout; areas outside the body parts can be flat #FF00FF magenta.",
        "No text, no labels, no watermark."]),
    "refs": ["assets/models/quaternius/Universal Base Characters[Standard]/Base Characters/Godot - UE/"
             "T_Superhero_Male_Dark.png", "reference/screens/mobs/mobs_closeup.png", "reference/style_board.png"],
    "accept": ["Las piezas (cara, torso, brazos, manos, piernas) están en el mismo sitio que en la plantilla "
               "(se comprueba superponiendo ambas al 50 %)", "Puesta en el modelo, no hay costuras raras en "
               "hombros, cuello ni cintura", "En el juego, a ~60 px, se distingue del héroe y de los otros bichos",
               "Colores planos de pocos tonos (tras reducir a 32 colores no se pierde nada importante)"],
    "blocked": "Falta tu decisión sobre los bichos (STYLE.md §8): esta entrada es la opción A, la recomendada.",
})

# Lote 1: HUD ---------------------------------------------------------------------------------------------------

ENTRIES.append(ui(
    "H01", "hud_gem_v2.png", "Gema del orbe (se tiñe roja o azul en el juego)", 1, "assets/ui/kit/gem.png",
    (11, 11), 80, "1:1 (1024x1024)",
    "Draw a small cut gemstone in a diamond (rhombus) shape, faceted, seen from the front. Draw it in NEUTRAL "
    "GREYS ONLY (#707070 #a8a8a8 #e0e0e0 #ffffff plus the #090807 outline), because the game tints it red or blue: "
    "this is the only HUD piece that ignores the iron palette.", ["Gris neutro (al teñirlo de rojo o azul "
    "queda bien)", "Rombo de 11x11 con contorno"], extra_refs=["gem_x69.png"]))

ENTRIES.append(ui(
    "H02", "hud_gem_setting_v2.png", "Engarce de latón de la gema", 1, "assets/ui/kit/gem_setting.png",
    (15, 15), 64, "1:1 (1024x1024)",
    "Draw a small brass claw setting that holds a diamond-shaped gem on top of the orb frame: a brass rhombus "
    "rim with four tiny prongs, the center (a 9x9 diamond) left empty in magenta for the gem.",
    ["El hueco de la gema (rombo de 9x9) queda vacío y centrado"], extra_refs=["gem_setting_x51.png"]))

ENTRIES.append(ui(
    "H03", "hud_bar_frame_v2.png", "Marco de las barras de combo y estamina", 1, "assets/ui/kit/bar_frame.png",
    (32, 14), 28, "16:9 (1344x768)",
    "Draw a short horizontal iron frame for a resource bar: an iron rim 2-3 art pixels thick with a riveted end "
    "cap on the left and on the right (each cap 8 art pixels wide), and a dark recessed channel inside (rows 5 "
    "to 8, columns 8 to 23) where the liquid of the bar is drawn by the game: that inner channel must be flat "
    "#0a0909 dark inset, no details. The middle part must be plain and repeatable because it is stretched.",
    ["El canal interior es liso y oscuro (el líquido de la barra se dibuja encima)"], nine="8/5/8/5",
    extra_refs=["bar_frame_x24.png"]))

ENTRIES.append(ui(
    "H04", "hud_tube_frame_v2.png", "Tubo de la experiencia (vertical, a la izquierda de la pantalla)", 1,
    "assets/ui/kit/tube_frame.png", (20, 64), 13, "9:16 (768x1344)",
    "Draw a tall vertical glass-tube holder made of iron, like a reliquary or a spear shaft: two thin iron side "
    "rails (4 art pixels wide each) running top to bottom with small rivets, a forged cap at the top and at the "
    "bottom (the top 18 and bottom 18 art pixels) ending in a spear-like point, and the space between the rails "
    "(10 art pixels wide) EMPTY in magenta because the purple liquid is drawn there by the game. The middle "
    "section must be plain and repeatable because it is stretched vertically.",
    ["Entre los raíles queda hueco (10 px de ancho) para el líquido", "El tramo del medio se repite en "
     "vertical sin cortes"], nine="0/18/0/18", extra_refs=["tube_frame_x12.png"]))

ENTRIES.append(ui(
    "H05", "hud_slot_v2.png", "Hueco de objeto (HUD, bolsa y equipo)", 1, "assets/ui/kit/slot.png",
    (24, 24), 40, "1:1 (1024x1024)",
    "Draw a square item slot: a thin iron rim 3-4 art pixels wide with tiny corner rivets around a deep, dark "
    "recessed square (from art pixel 4 inward), darker at the top-left inner edge (inner shadow) and very "
    "slightly lighter at the bottom-right inner edge. The recess must be almost flat because item icons sit on it.",
    ["El hueco interior es oscuro y casi liso (los iconos se leen encima)"], nine="6/6/6/6",
    extra_refs=["slot_x32.png"]))

ENTRIES.append(ui(
    "H06", "hud_box_frame_v2.png", "Caja de hierro (puente entre los orbes y cajas pequeñas)", 1,
    "assets/ui/kit/box_frame.png", (32, 32), 28, "1:1 (1024x1024)",
    "Draw a square riveted iron box frame: an iron border 6-8 art pixels thick with a rivet in each corner and a "
    "dark panel background inside (#100f0e/#151312 with a subtle dither). This frame is stretched to make the "
    "bridge between the two orbs, so the edges between the corners must be plain and repeatable.",
    ["Bordes repetibles en horizontal y vertical"], nine="8/8/8/8", extra_refs=["box_frame_x24.png"]))

ENTRIES.append(ui(
    "H07", "hud_slot_glow_v2.png", "Brillo del borde del hueco (se tiñe con el color de la rareza)", 1,
    "assets/ui/kit/slot_glow.png", (24, 24), 40, "1:1 (1024x1024)",
    "Draw only a square glowing rim for an item slot, 2 art pixels thick, in PURE WHITE and light grey "
    "(#ffffff, #d0d0d0) with small brighter corner sparks, everything else magenta: the game tints it with the "
    "rarity color (green, blue, purple, orange). This piece ignores the iron palette.",
    ["Solo blanco y gris claro (se tiñe)", "Mismo marco que el hueco H05 (encajan uno sobre otro)"],
    nine="6/6/6/6", extra_refs=["slot_glow_x32.png"]))

# Lote 2: partículas (sprites sueltos en grises) ---------------------------------------------------------------

WHY_SPRITE = ("Sprite suelto en grises: lo usan las CPUParticles3D actuales (cuadrado que mira a la cámara) y el "
              "shader lo colorea con la rampa del efecto. Un dibujo vale para todos los colores; el movimiento "
              "sigue en Godot, que es más limpio que animarlo a mano.")

ENTRIES.append(fx(
    "P01", "fx_spark_v2.png", "Chispa alargada (sale volando del golpe)", 2,
    "forma de src/combat/fx/shaders/fx_streak*.gdshader (chispas de hit_spark, hit_crit, block_spark…)",
    (8, 32), 24, "9:16 (768x1344)",
    "Draw a single elongated spark streak pointing straight UP: a bright white-hot head at the top (2-3 art "
    "pixels wide) and a tail that gets thinner and darker downward to a 1-pixel tip. Vertical and symmetric left "
    "to right.", WHY_SPRITE + " Se estira en la dirección de la velocidad.",
    ["Apunta hacia arriba", "Cabeza clara arriba, cola fina y oscura abajo"]))

ENTRIES.append(fx(
    "P02", "fx_star6_v2.png", "Estallido de 6 puntas (muertes, carga completa)", 2,
    "forma STAR con rays = 6 (hit_kill)", (32, 32), 28, "1:1 (1024x1024)",
    "Draw a six-pointed burst flash, like the attached four-pointed anchor but with six rays at 60 degrees "
    "(two of them vertical), the rays a bit shorter and thicker, the core a small white-hot hexagon.",
    WHY_SPRITE, ["Seis rayos iguales a 60°", "Mismo grosor de línea que el ancla A3"]))

ENTRIES.append(fx(
    "P03", "fx_ring_v2.png", "Anillo de onda (golpes, bloqueos, teletransporte)", 2, "forma RING",
    (32, 32), 28, "1:1 (1024x1024)",
    "Draw a thin circular shockwave ring, 2-3 art pixels thick, radius 14 art pixels, brighter on the top-left "
    "and slightly broken (two or three tiny gaps and a few loose pixels) so it feels energetic, not a perfect "
    "geometric circle. The inside is empty magenta.", WHY_SPRITE + " Crece con la curva de escala de la partícula.",
    ["Hueco por dentro", "Grosor 2-3 px"]))

ENTRIES.append(fx(
    "P04", "fx_smoke_v2.png", "Humo y polvo (4 variantes)", 2, "forma SMOKE (hit_kill, slam, polvo del jugador)",
    (32, 32), 14, "1:1 (1024x1024)",
    "Draw FOUR different small puffs of smoke/dust, each a rounded cloud made of 3-5 overlapping round lumps, "
    "lit from the top-left (lighter top-left lumps, darker bottom-right). They are 4 variants of the same kind "
    "of puff (not an animation), placed in a 2x2 grid of equal 32x32 cells.",
    WHY_SPRITE + " Cuatro variantes para que el humo no se vea repetido; cada partícula coge una al azar.",
    ["Cuatro nubes distintas, del mismo estilo y tamaño parecido", "Bordes redondeados en escalera, sin "
     "suavizar"], frames=(4, 2, 2)))

ENTRIES.append(fx(
    "P05", "fx_shard_v2.png", "Esquirlas y piedras (4 variantes)", 2,
    "forma SHARD (hit_crit, slam, estados lento/vulnerable)", (16, 16), 28, "1:1 (1024x1024)",
    "Draw FOUR different small sharp shards (broken crystal / rock chips), each an irregular angular polygon "
    "with one bright facet and one darker facet, in a 2x2 grid of equal 16x16 cells. Variants, not an animation.",
    WHY_SPRITE + " Giran en el aire con angular_velocity.", ["Cuatro formas angulosas distintas"],
    frames=(4, 2, 2)))

ENTRIES.append(fx(
    "P06", "fx_drop_v2.png", "Gota (sangrado, líquidos)", 2, "forma DROP (estado sangrando)", (16, 16), 56,
    "1:1 (1024x1024)",
    "Draw a single falling liquid drop: round at the bottom, pointed at the top, with a small bright highlight on "
    "the upper-left of the round part.", WHY_SPRITE, ["Punta arriba, redonda abajo"]))

ENTRIES.append(fx(
    "P07", "fx_glint_v2.png", "Destello pequeño en cruz (motas, brillos del botín)", 2,
    "forma CROSS (teleport_burst, charge_full, motas de zonas)", (16, 16), 56, "1:1 (1024x1024)",
    "Draw a tiny plus-shaped twinkle: a 1-pixel-thin vertical and horizontal line crossing at a 2x2 white-hot "
    "center, arms 6-7 art pixels long fading to the darkest grey at the tips.", WHY_SPRITE,
    ["Brazos de 1 px", "Centro de 2x2"]))

ENTRIES.append(fx(
    "P08", "fx_glow_v2.png", "Bola de luz (núcleos de proyectiles, almas, ascuas)", 2,
    "forma GLOW (núcleos de bala, orbes, almas de hit_kill)", (16, 16), 56, "1:1 (1024x1024)",
    "Draw a small round ball of light: a white-hot round core of about 6 art pixels across, surrounded by "
    "concentric dithered rings stepping down through the greys to the darkest at the edge (radius 7 art "
    "pixels). Round and symmetric.", WHY_SPRITE, ["Redonda y simétrica", "Anillos tramados, no degradado"]))

ENTRIES.append(fx(
    "P09", "fx_slash_v2.png", "Tajo en media luna (golpes de espada)", 2, "forma SLASH", (64, 32), 14,
    "16:9 (1344x768)",
    "Draw a single crescent-shaped sword slash arc, opening downward, like the trail of a blade swung from left "
    "to right: thick and white-hot in the middle of the arc (5-6 art pixels), tapering to sharp 1-pixel points at "
    "both ends, with a few broken pixels on the outer edge suggesting speed.", WHY_SPRITE,
    ["Media luna simétrica, puntas de 1 px"]))

ENTRIES.append(fx(
    "P10", "fx_rune_v2.png", "Círculo de runas (zonas en el suelo, marca encima del enemigo)", 2,
    "forma RUNE (zonas: lluvia de flechas, meditación, marca; estado marcado)", (64, 64), 14, "1:1 (1024x1024)",
    "Draw a magic rune circle: an outer ring and an inner ring (2 art pixels thick each) with eight small angular "
    "runic glyphs between them, a simple six-pointed star inscribed in the inner ring, brightest on the rings.",
    WHY_SPRITE + " Se usa plano en el suelo (zonas) y de cara (marca sobre el enemigo).",
    ["Ocho runas distintas y legibles a 64x64", "Simetría radial"], topdown=True))

ENTRIES.append(fx(
    "P11k", "fx_flame_key_v2.png", "Llama: fotograma clave", 2, "shader fx_fire.gdshader (estado quemado, "
    "lanzallamas, proyectiles de fuego)", (32, 32), 28, "1:1 (1024x1024)",
    "Draw a single small flame, the key pose of a looping fire animation: a teardrop-shaped tongue of fire "
    "leaning slightly, with a white-hot base, two smaller side tongues and one loose ember above it.",
    "Fotograma clave primero (los modelos de imagen no mantienen el estilo entre fotogramas si se piden a la vez).",
    ["Forma de llama clara a 32x32"]))

ENTRIES.append(fx(
    "P11", "fx_flame_v2.png", "Llama en bucle (4 fotogramas)", 2, "shader fx_fire.gdshader", (32, 32), 14,
    "1:1 (1024x1024)",
    "Draw a 4-frame LOOPING flame animation based on the attached keyframe: the flame flickers (tongues sway "
    "left and right, stretch and shrink, embers detach), frame 4 flows back smoothly into frame 1.",
    "Tira en bucle: la llama dibujada a mano se mueve mejor que la fórmula; cada partícula de fuego la reproduce "
    "con su vida.", ["Hace bucle sin salto entre el 4 y el 1"], frames=(4, 2, 2),
    key_ref="incoming/fx_flame_key_v2.png"))

# Lote 3: efectos grandes ---------------------------------------------------------------------------------------

WHY_SHEET = ("Tira de fotogramas: en los momentos grandes compensa una animación dibujada. Primero el "
             "fotograma clave y luego la tira con él de referencia; se reproduce sobre un cuadrado que mira a la "
             "cámara y se colorea con la rampa del efecto.")

for key, sheet, name, orig, size, kk, ks, body_key, body_sheet, frames, acc in [
    ("E01k", "E01", "Impacto de golpe", "hit_spark / hit_crit (estrella + chispas + anillo)", (64, 64), 14, 7,
     "Draw the single brightest moment of a melee weapon IMPACT: a jagged starburst of 6-8 sharp uneven spikes "
     "radiating from a white-hot core, with a broken shockwave ring around it and 4-6 loose sparks flying out.",
     "Draw a 4-frame IMPACT animation based on the attached keyframe: frame 1 a small bright core flash, frame 2 "
     "the full starburst (the keyframe), frame 3 the spikes breaking into sparks and the ring expanding, frame 4 "
     "only a few dim sparks and ring fragments.", (4, 2, 2), "Se lee como un golpe seco y rápido"),
    ("E02k", "E02", "Muerte del enemigo (humo y almas)", "hit_kill (humo, almas, chispas)", (64, 64), 14, 7,
     "Draw the peak moment of an enemy DEATH burst: a round puff of dark smoke with a bright six-pointed flash "
     "in the center and three or four small wisp-like souls rising out of it.",
     "Draw a 6-frame DEATH animation based on the attached keyframe: flash, smoke expands, smoke billows up and "
     "the souls rise, smoke breaks into small puffs, puffs fade, last frame only a couple of tiny wisps.",
     (6, 3, 2), "Se distingue de un golpe normal (más grande y con humo)"),
    ("E03k", "E03", "Explosión (bola de fuego, explosiones de magia)", "fireball_explosion.tscn, "
     "fire_area_explosion.tscn", (96, 96), 10, 5,
     "Draw the peak moment of a magical EXPLOSION: a big round fireball blast with bulging lumpy edges, a "
     "white-hot center, a ring of debris and short flames shooting outward.",
     "Draw a 6-frame EXPLOSION animation based on the attached keyframe: tiny bright core, rapid swelling, full "
     "blast (the keyframe), blast breaking into lumps of smoke, smoke dissipating, a few last embers.",
     (6, 3, 2), "Llena la celda en el pico sin cortarse"),
    ("E04k", "E04", "Polvo al caer y al esquivar", "Dust (player_3d.tscn), launch_burst, slam", (64, 64), 14, 7,
     "Draw the peak moment of a DUST CLOUD kicked up when a character lands: a wide low cloud spreading "
     "sideways along the ground, lumpy top, flat bottom, a few pebbles flying.",
     "Draw a 4-frame DUST animation based on the attached keyframe: a small burst at the feet, the wide low "
     "cloud (the keyframe), the cloud thinning and drifting outward, a few last specks.",
     (4, 2, 2), "Ancho y bajo (pegado al suelo)"),
]:
    ENTRIES.append(fx(
        key, "fx_%s_key_v2.png" % name.split(" ")[0].lower().replace("ó", "o").replace("í", "i"),
        name + ": fotograma clave", 3, orig, size, kk, "1:1 (1024x1024)", body_key,
        "Fotograma clave primero (la tira sale coherente si se dibuja a partir de él).", [acc]))
ENTRIES[-1]["file"] = "fx_dust_key_v2.png"
for e, f in zip(ENTRIES[-4:], ["fx_impact_key_v2.png", "fx_death_key_v2.png", "fx_explosion_key_v2.png",
                               "fx_dust_key_v2.png"]):
    e["file"] = f
    e["dest"] = "fx/" + f.replace("_v2", "")

for sheet, file, key_file, name, orig, size, k, body, frames, aspect in [
    ("E01", "fx_impact_v2.png", "fx_impact_key_v2.png", "Impacto de golpe (4 fotogramas)", "hit_spark / hit_crit",
     (64, 64), 7, None, (4, 2, 2), "1:1 (1024x1024)"),
    ("E02", "fx_death_v2.png", "fx_death_key_v2.png", "Muerte del enemigo (6 fotogramas)", "hit_kill",
     (64, 64), 7, None, (6, 3, 2), "3:2 (1536x1024)"),
    ("E03", "fx_explosion_v2.png", "fx_explosion_key_v2.png", "Explosión (6 fotogramas)",
     "fireball_explosion.tscn", (96, 96), 5, None, (6, 3, 2), "3:2 (1536x1024)"),
    ("E04", "fx_dust_v2.png", "fx_dust_key_v2.png", "Polvo (4 fotogramas)", "Dust, launch_burst, slam", (64, 64),
     7, None, (4, 2, 2), "1:1 (1024x1024)"),
]:
    key_entry = next(e for e in ENTRIES if e["file"] == key_file)
    body = {"E01": "Draw a 4-frame IMPACT animation based on the attached keyframe: frame 1 a small bright core "
                   "flash, frame 2 the full starburst (the keyframe), frame 3 the spikes breaking into sparks and "
                   "the ring expanding, frame 4 only a few dim sparks and ring fragments.",
            "E02": "Draw a 6-frame DEATH animation based on the attached keyframe: flash, smoke expands, smoke "
                   "billows up and the souls rise, smoke breaks into small puffs, puffs fade, last frame only a "
                   "couple of tiny wisps.",
            "E03": "Draw a 6-frame EXPLOSION animation based on the attached keyframe: tiny bright core, rapid "
                   "swelling, full blast (the keyframe), blast breaking into lumps of smoke, smoke dissipating, a "
                   "few last embers.",
            "E04": "Draw a 4-frame DUST animation based on the attached keyframe: a small burst at the feet, the "
                   "wide low cloud (the keyframe), the cloud thinning and drifting outward, a few last specks."}[sheet]
    ENTRIES.append(fx(sheet, file, name, 3, orig, size, k, aspect, body, WHY_SHEET,
                      ["El fotograma del pico es igual que el clave aprobado"], frames=frames,
                      key_ref="incoming/" + key_file))

ENTRIES.append(fx(
    "E05", "fx_ground_crack_v2.png", "Grieta en el suelo (golpes al suelo)", 3,
    "shader fx_crack.gdshader (slam.tscn)", (128, 128), 7, "1:1 (1024x1024)",
    "Draw a ground CRACK pattern from a heavy impact: a small shattered crater in the center and 7-9 jagged "
    "crack lines radiating outward, branching once or twice, 1-2 art pixels thick. Use the greys as TIME, not as "
    "light: the center is #fafafa and every crack gets darker the farther it is from the center, down to #323232 "
    "at the tips (the game reveals the crack from bright to dark, so it grows outward).",
    "Calco en el suelo: se pone plano y el juego lo inclina; los grises dicen cuándo aparece cada trozo, así la "
    "grieta crece desde el centro sin tener que dibujar fotogramas.",
    ["Del centro a las puntas va de claro a oscuro de forma continua", "Las grietas no tocan el borde"],
    topdown=True))

ENTRIES.append(fx(
    "E06", "fx_ground_ring_v2.png", "Onda en el suelo (golpes de área, botín, subir de nivel)", 3,
    "anillos planos de slam.tscn, loot_ring.gdshader, level_up_fx.tscn", (128, 128), 7, "1:1 (1024x1024)",
    "Draw a flat shockwave ring on the ground: a ring 3-4 art pixels thick at radius 58 art pixels, its leading "
    "outer edge white-hot and the inner edge breaking up into dust specks and small dashes toward the center, "
    "which is empty magenta.", "Calco en el suelo: crece con la escala de la partícula.",
    ["Círculo perfecto visto desde arriba", "Centro vacío"], topdown=True))

ENTRIES.append(fx(
    "E07", "fx_trail_v2.png", "Textura de la estela del arma", 3, "src/combat/fx/shaders/fx_trail.gdshader",
    (128, 16), 9, "21:9 (1536x658)",
    "Draw a horizontal texture strip for a weapon swing trail: the RIGHT end is the newest part (white-hot, full "
    "height of 16 art pixels), and toward the LEFT it thins, darkens and breaks into separate streaks and loose "
    "pixels until it vanishes at the left end. The top edge (the blade tip side) is brighter than the bottom.",
    "Las estelas se estiran con el movimiento, así que siguen siendo código; la textura solo les da trazo de mano.",
    ["Derecha clara y llena, izquierda rota y oscura", "Se lee bien estirada x4 en horizontal"]))

ENTRIES.append(fx(
    "E08", "fx_loot_beam_v2.png", "Haz de luz del botín", 3, "src/loot/fx/loot_beam.gdshader", (16, 128), 9,
    "9:16 (768x1344)",
    "Draw a vertical pillar of light for dropped loot: bright and full at the BOTTOM (where it touches the ground, "
    "14 art pixels wide) and narrowing and breaking into dashes and specks toward the top, a white-hot center line "
    "running up the middle.", "Textura sobre el haz actual (que se tiñe con el color de la rareza).",
    ["Abajo ancho y claro, arriba fino y roto"]))

# Lote 4: números de daño ---------------------------------------------------------------------------------------

DIGITS_BODY = ("Draw a set of 12 chunky pixel-art glyphs for floating damage numbers in this exact order: 0 1 2 "
               "3 4 5 6 7 8 9 ! +, laid out in a 4-column x 3-row grid of equal cells (first row 0 1 2 3, second "
               "4 5 6 7, third 8 9 ! +). Each glyph is bold and heavy, filled with LIGHT GREYS (#ffffff on top, "
               "#e8e8e8 and #c8c8c8 toward the bottom, a 1-pixel #ffffff highlight on the top-left of each "
               "stroke) and surrounded by a thick DARK OUTLINE in #170d12, 2 art pixels wide all around, so it "
               "reads over green grass. The game tints the light part (white for normal hits, gold for critical "
               "hits, green for healing). All glyphs share the same height and baseline and the same stroke "
               "width, in the style of the attached HUD (dark-fantasy, slightly chiselled corners).")

ENTRIES.append({
    "id": "N01", "file": "dmg_digits_v2.png", "name": "Números de daño (golpe normal y curación)", "batch": 4,
    "anchor": False, "original": "src/combat/damage_label_3d.tscn (fuente por defecto de Godot)",
    "dest": "ui/fonts/dmg_digits.png",
    "ask": "lienzo 4:3 (1365x1024); rejilla 4x3 de celdas de 12x16 píxeles a bloques de 24",
    "post": {"size": [12 * 12, 16], "mode": "digits", "fit": "fit", "grid": [4, 3], "frames": 12,
             "frame": [12, 16]},
    "prompt": " ".join([GAME, DIGITS_BODY, "Each cell is 12x16 art pixels (glyph about 9x13 including the "
                        "outline, centered on the baseline).", pixel(48, 48, 24), BG]),
    "refs": REFS_UI + [ANCHOR_UI, "reference/fx/greatsword_3.4.png"],
    "accept": [ACCEPT_PIXEL, ACCEPT_BG, "Los 12 signos en el orden pedido, misma altura y línea base",
               "Se leen a 1x sobre la hierba (captura de prueba en el juego)", "Contorno oscuro de 2 px cerrado"],
})

ENTRIES.append({
    "id": "N02", "file": "dmg_digits_crit_v2.png", "name": "Números de daño de crítico (más grandes)", "batch": 4,
    "anchor": False, "original": "src/combat/damage_label_3d.tscn (crítico: x1,4 y '!')",
    "dest": "ui/fonts/dmg_digits_crit.png",
    "ask": "lienzo 4:3 (1365x1024); rejilla 4x3 de celdas de 16x20 píxeles a bloques de 20",
    "post": {"size": [16 * 12, 20], "mode": "digits", "fit": "fit", "grid": [4, 3], "frames": 12,
             "frame": [16, 20]},
    "prompt": " ".join([GAME, DIGITS_BODY, "These are the CRITICAL HIT version: bigger and more aggressive, with "
                        "slightly slanted strokes and a small sharp notch on each glyph, like the attached normal "
                        "set but more dramatic. Each cell is 16x20 art pixels (glyph about 13x17 including the "
                        "outline).", pixel(64, 60, 20), BG]),
    "refs": REFS_UI + ["incoming/dmg_digits_v2.png"],
    "accept": [ACCEPT_PIXEL, ACCEPT_BG, "Misma familia que N01 pero más grande y agresiva",
               "Los 12 signos en el orden pedido"],
})

# Lote 5: dagas -------------------------------------------------------------------------------------------------

ENTRIES.append({
    "id": "D01", "file": "icon_daggers_v2.png", "name": "Icono de las dagas gemelas", "batch": 5, "anchor": False,
    "original": "assets/ui/icons/daggers.png", "dest": "ui/icons/daggers.png",
    "ask": "lienzo 1:1 (1024x1024); dibujo de 16x16 píxeles a bloques de 56",
    "post": {"size": [48, 48], "mode": "icon", "fit": "fill", "art": [16, 16]},
    "prompt": " ".join([GAME,
        "Draw an inventory icon of TWO identical daggers crossed in an X, both exactly like the attached approved "
        "dagger icon (same blade, crossguard, grip and pommel, same colors), one pointing to the top-right and "
        "the other to the top-left, pommels at the bottom, centered.", pixel(16, 16, 56), ICON_PAL, BG]),
    "refs": REFS_ICON + [ANCHOR_ICON, "reference/upscaled/daggers_x16.png",
                         "reference/upscaled/t_agilidad_crossed_daggers_x48.png"],
    "accept": [ACCEPT_PIXEL, ACCEPT_BG, "Las dos dagas son la del icono A2", "Se lee a 48x48"],
})

ENTRIES.append({
    "id": "D02", "file": "dagger_design_v2.png", "name": "Lámina de diseño de la daga (para el modelo 3D)",
    "batch": 5, "anchor": False, "original": "assets/models/kaykit_adventurers/weapons/dagger.gltf",
    "dest": "(no va al juego: es la referencia para el modelo low poly por código)",
    "ask": "lienzo 16:9 (1344x768); vistas planas, sin rejilla de píxeles",
    "post": {"mode": "design"},
    "prompt": " ".join([GAME,
        "Draw a clean orthographic design sheet of the dagger from the attached approved icon, for building a "
        "low-poly 3D model: FRONT view (flat side of the blade), SIDE view (edge-on, showing thickness) and TOP "
        "view of the crossguard, all at the same scale, laid out left to right with space between them. Flat "
        "colors only (steel #4a4540 #736b61 #aaa194 #d5e6f4, leather #3a2414 #5b3a20, brass #735626 #a07c3b "
        "#cfad66), crisp dark outline #090807, no shading gradients, no perspective. Total length about 4.5 times "
        "the grip length; the blade is a simple low-poly shape with a central ridge.", BG]),
    "refs": ["reference/style_board.png", ANCHOR_ICON, "reference/fx/dagger_2.2.png"],
    "accept": ["Las tres vistas a la misma escala y alineadas", "Coincide con el icono A2 (proporciones y "
               "colores)", "Formas sencillas que se puedan modelar con pocos polígonos"],
})

# Lote 6: bichos de prueba (opción A de STYLE.md §8; esperan a tu decisión) ------------------------------------

for id_, file, name, look in [
    ("M01", "mob_runner_skin_v2.png", "Piel del Corredor", "a RUNNER, a lean feral goblin-like scout: "
     "yellow-green skin, pointed ears painted on the head, a hooded dark-green rag cloak painted on the "
     "shoulders and back, bare wiry arms, leather strip skirt where the original has black shorts, bandaged feet"),
    ("M02", "mob_fatso_skin_v2.png", "Piel del Gordo", "a FATSO, a bloated plague brute: sickly purple-grey "
     "skin with darker blotches, stitched scars across the belly, a dirty leather apron over the belly and "
     "thighs, iron rings in the ears, swollen knuckles"),
    ("M03", "mob_shooter_skin_v2.png", "Piel del Tirador", "a SHOOTER, a bandit slinger: tanned human skin "
     "with blue tribal tattoos, a blue cloth mask over the lower face, a leather vest with a strap for stones on "
     "the chest, blue cloth trousers where the original has black shorts, leather bracers"),
]:
    ENTRIES.append({
        "id": id_, "file": file, "name": name, "batch": 6, "anchor": False,
        "original": ENTRIES[3]["original"], "dest": "models/mobs/" + file.replace("_v2", ""),
        "ask": "lienzo 1:1 (1024x1024), repintando la plantilla adjunta",
        "post": {"size": [256, 256], "mode": "skin", "fit": "stretch", "colors": 32},
        "prompt": " ".join([GAME,
            "Repaint the attached character body texture (a UV texture atlas: face in the top-left, torso, arms, "
            "hands and legs unwrapped flat) as the skin of %s. Keep EVERY body part in exactly the same place, "
            "size and shape as in the attached template (it wraps onto a 3D model). Paint it in exactly the same "
            "way as the attached approved Brute skin: same flat hand-made pixel-art texture look, 4-5 tones per "
            "material, simple shapes, no photographic detail." % look,
            "Areas outside the body parts can be flat #FF00FF magenta. No text, no labels, no watermark."]),
        "refs": [ENTRIES[3]["original"], ANCHOR_MOB, "reference/screens/mobs/mobs_closeup.png"],
        "accept": list(ENTRIES[3]["accept"]) + ["Mismo estilo de pintura que la piel del Bruto (A4)"],
        "blocked": ENTRIES[3]["blocked"],
    })

STATES = ["pendiente", "generado", "aprobado", "repetir"]
