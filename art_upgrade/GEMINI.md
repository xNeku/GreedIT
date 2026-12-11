# Instrucciones para Gemini (generador de imágenes del arte v2)

Hola, Gemini. En este proyecto (GreedIT, un ARPG isométrico en Godot) **tú generas las imágenes** y Claude dirige,
prepara y revisa. Todo lo que necesitas está en esta carpeta `art_upgrade/`.

## Qué hacer

1. Lee `STYLE.md` (la guía de estilo) y mira `reference/style_board.png` (cómo es el juego ahora).
2. Abre `manifest.md`. Cada entrada (A1, H01, P01...) es **una imagen**. Para cada una:
   - Usa el **Prompt** tal cual (está en inglés y ya lleva el estilo, la paleta y las restricciones).
   - **Adjunta las imágenes de "Adjuntar"** como referencia. Las rutas son relativas a `art_upgrade/`, salvo las
     que empiezan por `assets/`, que están en la raíz del proyecto.
   - Genera la imagen con el lienzo de "Pedir" (relación de aspecto y rejilla de píxeles gordos).
   - Guarda el resultado en **`art_upgrade/incoming/`** con el **nombre exacto** del archivo (p. ej.
     `incoming/hud_orb_socket_v2.png`), en PNG.
3. **Orden: por lotes**, empezando por el **lote 0 (anclas)**. Las demás entradas usan las anclas como referencia
   (`incoming/hud_orb_socket_v2.png`, `incoming/icon_dagger_v2.png`, `incoming/fx_star4_v2.png`,
   `incoming/mob_brute_skin_v2.png`): adjunta tu propia ancla ya generada.
   - Los **fotogramas clave** (`..._key_v2.png`, entradas `P11k`, `E01k`...) van **antes** que su tira: la tira se
     dibuja a partir del clave.
   - `N02` usa `N01` y `D01`/`D02` usan `A2` del mismo modo.
4. **No toques** nada fuera de `art_upgrade/incoming/`: ni los assets originales, ni `manifest.md`, ni
   `status.json` (los estados los cambia Claude al revisar).
5. **Lotes de magia** (7 rayo, 8 fuego, 9 hielo): lee también su guía (`RAYO.md`, `FUEGO.md`, `HIELO.md`: qué
   es cada pieza y cómo la monta el juego) y mira las láminas guía de `reference/rayo|fuego|hielo/`. Lo verde de
   las guías nunca se dibuja. El concepto de cada lote (R00, F00, G00) va primero.
6. Si una imagen no te sale como pide el prompt, guárdala igual con su nombre y apunta qué falló en
   `incoming/NOTAS.md` (una línea por entrada: `P04: los humos se tocan entre celdas`).

## Reglas que más fallan (repásalas en cada imagen)

- **Fondo magenta plano `#FF00FF`** (sin sombra, degradado ni textura) en todo menos las pieles de los bichos.
- **Píxeles gordos y alineados**: todos los bloques del mismo tamaño, en una sola rejilla, sin suavizar ni difuminar.
- **Solo los colores del prompt**. Las partículas y efectos (P, E y A3) van en **5 grises**, nunca en color: el
  juego las colorea.
- **Nada de texto**, letras, firmas ni marcas de agua (salvo los números de N01/N02, que son el dibujo).
- **Tiras de fotogramas**: cada fotograma en su celda, todos del mismo tamaño y centrados en el mismo punto.
- **Pieles de bichos** (A4, M01-M03): es un atlas UV que se envuelve en un modelo 3D. **No muevas nada** de sitio:
  solo se repinta por dentro de cada isla.

## Después

Claude pasa el postproceso (`tools/postprocess.py`: quita el fondo, reduce al tamaño exacto, ajusta a la paleta y
monta las tiras), revisa cada imagen contra sus criterios y la marca como `aprobado` o `repetir`. Las de `repetir`
vuelven con el prompt reescrito explicando qué falló.
