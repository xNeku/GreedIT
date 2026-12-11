# Guía de estilo de GreedIT (para el arte v2)

Sale de medir el arte actual (`inventory.md`) y las capturas de `reference/`. Es la "ley" que siguen los prompts del
manifest y el script de postproceso: si algo de aquí cambia, se cambia aquí primero.

Láminas para adjuntar a Gemini (las genera `tools/make_refs.py`):
- `reference/palette.png`: todas las rampas de abajo en muestras grandes con su hex.
- `reference/style_board.png`: HUD, iconos y talentos ampliados x4, efectos y bichos en el juego.

---

## 1. Qué es el juego, visualmente

ARPG coop estilo Diablo, **3D con cámara isométrica** pintado a baja resolución para que parezca pixel art de los 90
(Diablo 1-2, Ultima Online), con efectos de golpe muy vistosos. Tono: fantasía oscura, hierro ennegrecido y óxido,
mundo natural y saturado (hierba verde intensa, tierra marrón, empedrado gris). La interfaz es pesada y metálica;
el mundo, vivo y colorido. Los efectos son de **colores sólidos y planos**, no brillos difusos.

## 2. Resolución y tamaño del píxel

| Capa | Resolución base | Píxel del juego en pantalla (1080p) | Tamaño de los assets |
|---|---|---|---|
| Mundo 3D (personajes, efectos, números) | 960x540 | 2x2 px | lo que mida en el mundo: ~40 px por metro |
| Interfaz (HUD, paneles) | 960x540 (rejilla de la UI) | 2x2 px | 1 px del PNG = 1 px de la rejilla |
| Iconos de objeto | 48x48 (dibujo de 16x16 ampliado x3, o render del modelo) | | |
| Iconos de talento y de hueco | 16x16 | | |

Tamaños de referencia en pantalla (a 960x540): personaje ~60-70 px de alto; bicho grande ~80 px; orbe del HUD 96x96;
barra de combo 14 px de alto; hueco de objeto 24x24; chispa de golpe 8-20 px; estallido de muerte ~60 px.

**Regla para Gemini**: nunca le pedimos el tamaño final. Le pedimos **8x** (o 16x para 16x16) con "píxeles gordos"
del mismo tamaño y fondo plano; nosotros reducimos con *nearest neighbor* y ajustamos a la rejilla y a la paleta.

## 3. Paleta (hex)

Todo usa **rampas de 5 tonos** (oscuro → claro) más un contorno casi negro. Ver `reference/palette.png`.

**Contorno común**: `#090807` (la interfaz y los iconos; no el mundo).

Interfaz (metal y fondos):

| Rampa | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|
| Hierro | `#151413` | `#22201e` | `#33302c` | `#4a4540` | `#6c655c` |
| Óxido | `#24140e` | `#3d2215` | `#5c321d` | `#7d4527` | — |
| Latón | `#2a1f10` | `#4a3619` | `#735626` | `#a07c3b` | `#cfad66` |
| Fondo de panel | `#0b0a09` | `#100f0e` | `#151312` | `#1a1816` | — |
| Hueco hundido | `#060605` | `#0a0909` | `#0e0d0c` | `#131110` | — |

Colores con significado (iconos, talentos, HUD, efectos):

| Rampa | 1 | 2 | 3 | 4 | 5 | Se usa en |
|---|---|---|---|---|---|---|
| Fuerza / sangre | `#2a0c0a` | `#5a1712` | `#93261a` | `#c9452a` | `#f08a55` | talentos de fuerza |
| Agilidad / oro | `#2b1d07` | `#5b3e0e` | `#94681a` | `#cf9d33` | `#f3d27a` | talentos de agilidad |
| Combo | `#2a1a03` | `#5e3c08` | `#a66d0f` | `#e0a627` | `#fbe48a` | barra de combo, chispas de golpe |
| Vida / naturaleza | `#0b2110` | `#16441d` | `#25702c` | `#43a344` | `#9ad67a` | talentos de vida, estamina |
| Magia / maná | `#0d1230` | `#1b2a63` | `#2d4a9e` | `#4d7fd6` | `#a3c8f5` | talentos de magia |
| Orbe de vida | `#1c0305` | `#4a0a0d` | `#8c1417` | `#c7301f` | `#f07a4a` | líquido del orbe de vida |
| Barra de estamina | `#05170a` | `#0f3a14` | `#1f6b21` | `#42a33b` | `#a6db73` | líquido de la barra |
| Orbe de maná | `#050a24` | `#0f1f5c` | `#1f43a0` | `#3a7ad6` | `#9cd0f5` | líquido del orbe |
| Fuego | `#3a0c05` | `#7a1d08` | `#c2410e` | `#f2861f` | `#ffd36b` | fuego, quemado, explosiones |
| Rayo | `#10213f` | `#1f4c86` | `#3d8fd0` | `#8fd0f5` | `#f2fbff` | rayos, bloqueo |
| Madera / cuero | `#1e120a` | `#3a2414` | `#5b3a20` | `#81572f` | `#ad8150` | mangos, escudos, arcos |
| Acero | `#1a1918` | `#2d2a27` | `#4a4540` | `#736b61` | `#aaa194` | hojas de armas en pixel art |
| Oro (puntos) | `#2a1f10` | `#5a4119` | `#8e6a2c` | `#c49a48` | `#f0d58c` | punto de Legado, monedas |

Efectos sueltos: blanco caliente `#fffceb`, polvo `#8f7a61`, humo `#3d3342`, hielo `#73bfff`, violeta
(teletransporte) `#9e80ff`, sangre `#c70f1a`, veneno/vulnerable `#bf59ff`.

Rarezas (bordes y nombres): común `#dbdbd6`, poco común `#4de652`, raro `#4794ff`, épico `#b852ff`,
legendario `#ff8c1a`.

Mundo (solo referencia, no se cuantiza): hierba `#142c1f #174a1b #256719 #3b831e #7b9262`, tierra
`#24191c #36251d #462b23 #57402a`, piedra `#16171b #4f5b40` + grises del empedrado.

## 4. Contorno

- **Interfaz e iconos: sí**, 1 px de `#090807` por fuera de la silueta (los marcos de hierro tienen además un filo
  claro arriba-izquierda).
- **Mundo, personajes y efectos: no**. Los efectos se recortan con bordes **tramados** (Bayer 4x4) en vez de
  contorno; los modelos 3D no llevan línea.
- **Números de daño: sí** (contorno grueso `#170d12`, hoy de 6 px de la rejilla) para leerse sobre la hierba.

## 5. Luz

- Interfaz e iconos: luz fija desde **arriba a la izquierda** (vector del kit: x −0,55, y −0,65, z 0,52). Brillo en el
  borde de arriba-izquierda, sombra abajo-derecha.
- Mundo: el sol se mueve (ciclo de día), así que los sprites del mundo **no llevan sombra pintada** ni luz con
  dirección fuerte; como mucho un sombreado suave de arriba abajo.
- Efectos: emiten luz propia: **núcleo blanco caliente** (`#fffceb`) que pasa a su color y se oscurece al morir.
  Mezcla normal, no aditiva (lo aditivo se quema a blanco sobre la hierba).

## 6. Proporciones del personaje y los bichos

- Humano de proporciones realistas, ~7 cabezas (Quaternius), en pantalla 60-70 px de alto: la cara son 3-5 px.
  **Siluetas claras y legibles a ese tamaño** valen más que el detalle.
- Bichos: mismo esqueleto que el héroe (comparten animaciones). Lo que los distingue es la **silueta (escala),
  el color y la piel/ropa**: Bruto (rojizo, normal), Corredor (verde, delgado), Gordo (violeta, ancho 1,4x),
  Tirador (azul, tira piedras).

## 7. Perspectiva y nivel de detalle

- Cámara **isométrica 2:1** (giro 45°, 30° desde el suelo), ortográfica. Lo que va en el mundo se ve desde arriba
  en diagonal; los anillos y grietas del suelo se ven como **elipses 2:1**.
- Iconos de objeto: el objeto **en diagonal**, de abajo-izquierda a arriba-derecha (hoja arriba), centrado, ocupando
  ~80 % del hueco, sin fondo.
- Detalle: **pocos colores** (iconos pixel 6-9; efectos 2-4 tonos + blanco), rampas de 5 tonos con **tramado
  ordenado** en las transiciones grandes, sin degradados suaves, sin antialias, sin brillos de foto.
- Norma del dueño: **pocos elementos y bien hechos** (juego masivo: muchas cosas en pantalla a la vez).

## 8. Qué puede hacer Gemini con cada cosa (y qué propongo)

Como el juego es 3D, el flujo "spritesheet 2D" solo encaja con parte del arte:

| Qué | Cómo está hoy | Propuesta para v2 | Por qué |
|---|---|---|---|
| **HUD** (marco de los orbes, barras, tubo, huecos, puente, paneles) | PNG generados por `gen_ui_kit.py` | ✅ **Gemini dibuja los PNG** a 8x; los líquidos siguen siendo shader (se pueden afinar sus rampas) | son imágenes planas: el caso ideal |
| **Partículas** (chispa, estrella, anillo, humo, esquirla, gota, runa, tajo, cruz) | forma pintada por fórmula en un shader | ✅ **texturas sueltas pequeñas** (32x32 o 64x64) que el mismo shader usa en vez de la fórmula (se mantiene el tramado, el color por rampa y las `CPUParticles3D`) | Gemini dibuja bien un objeto suelto; animar en Godot es más limpio que un spritesheet |
| **Efectos grandes** (explosión, humo de muerte, fuego, grieta del suelo) | partículas + shader | ✅ **tira de 4-6 fotogramas**, un fotograma clave primero y luego las variaciones con él de referencia | aquí sí compensa la animación dibujada; de una en una sale más coherente |
| **Números de daño** | fuente por defecto de Godot | ✅ **hoja de dígitos bitmap** 0-9, "!" y "+" (normal, crítico y cura) → `FontFile` de imagen | es lo que más desentona hoy |
| **Dagas** | modelo 3D KayKit + iconos 48x48 | ✅ **iconos 48x48 nuevos** (daga y dagas gemelas). El modelo 3D no lo puede hacer Gemini: le pido una **lámina de diseño** (vistas de frente y perfil) y yo hago el modelo low poly por código con esos colores | Gemini no hace 3D |
| **Enemigos de prueba** | maniquí amarillo tintado | ⚠️ **decisión tuya** (abajo) | |
| Personaje, armas, suelo, árboles, fuentes | | ⏸ fuera de este lote | lo pediste así |

**Decisión que necesito para los enemigos** (no la tomo yo, es de arte):

- **A. Pieles nuevas sobre el cuerpo base (recomendada).** El cuerpo de Universal Base Characters tiene una textura
  con su plantilla UV (`T_Superhero_Male_Dark.png`). Le paso esa plantilla a Gemini y le pido "repinta esta textura
  manteniendo exactamente la distribución": orco, esqueleto, zombi, bandido… Se queda el mismo esqueleto y todas las
  animaciones; cada bicho se ve distinto. Riesgo: que Gemini mueva las piezas de la plantilla (se revisa).
- **B. Sprites 2D (billboards).** Dibujos planos en 4-8 direcciones con sus animaciones. Encaja con el flujo de
  Gemini pero es muchísimo trabajo, sale inconsistente y choca con el héroe en 3D.
- **C. Solo diseño.** Gemini hace láminas de concepto de cada bicho y luego se modelan (en Blender o por código).

¿Cuántos enemigos de prueba? Propongo **4** (uno por tipo actual: Bruto, Corredor, Gordo, Tirador).

## 9. Qué mejorar sin perder la identidad

1. **Números de daño en pixel art** con contorno, como la interfaz (ahora son la fuente de serie).
2. **Partículas con dibujo de mano** (la chispa, el humo y las esquirlas por fórmula se ven "de programador"): mismas
   formas, colores y tamaños, pero con trazo pixel art de verdad.
3. **Marco de los orbes y barras con más carácter**: remaches, grabados, algo de latón (hoy es un anillo de hierro
   liso); que el puente entre orbes tenga forma propia en vez de una caja.
4. **Enemigos distinguibles** a primera vista (hoy son el mismo maniquí amarillo).
5. **Iconos de armas renderizados** (~200 colores, borrosos) → pixel art de 6-12 colores como los del kit, empezando
   por las dagas.
6. Mantener: la paleta de rampas, el hierro con óxido, el contorno `#090807`, los efectos sólidos sin aditivo, la luz
   arriba-izquierda en la UI y la regla de "pocos elementos y bien hechos".

## 10. Restricciones que van en todos los prompts

- Pixel art, píxeles cuadrados del mismo tamaño, sin antialias, sin degradados suaves, sin desenfoque, sin brillo
  de foto, sin texto ni firmas.
- Colores solo de la paleta indicada (se la adjuntamos).
- Fondo de **un color plano** para quitarlo: **magenta `#FF00FF`** (no aparece en el juego); si el asset es
  magenta/violeta, **verde `#00FF00`**.
- Un solo objeto centrado con margen; en tiras, cada fotograma en su celda, del mismo tamaño y alineados.
