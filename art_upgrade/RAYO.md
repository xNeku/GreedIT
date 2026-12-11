# Lote 7: magia de rayo (guía para Gemini y para revisar)

El diseño es del dueño (Notion, página «magias»). El rayo juega a **encadenar, dar críticos y aturdir según
probabilidades**: es rápido y fuerte. Este lote pide todo el arte que el juego necesita para montarlo con rayos
**de verdad** (canales quebrados con ramas, como una foto de una tormenta), no con chispitas de partículas.

| Habilidad (Notion) | Qué hace | Piezas del lote |
|---|---|---|
| **Lord of Thunder** (bufo) | te rodean rayos: más velocidad de movimiento y de ataque; cada crítico alarga el bufo | aura R09, arcos finos R02 por el cuerpo, chispazos R06, icono I01 |
| **Queen of Thunder** (imbuir) | el arma absorbe el rayo: cada golpe rebota a otros enemigos (5 % del daño, n rebotes) | estela R12, arcos finos R02 (rebotes), contacto R11, chispazos R06 en el arma, icono I02 |
| **Clic izquierdo** (dos manos de rayo) | mientras mantienes, lanzas rayos que encadenan; pueden aturdir 0,1 s | bola en la mano R08, tramos R01 (cadena), contacto R11, electrocutado R10, icono I03 |
| **Clic derecho** | caen rayos del cielo donde está el ratón | rayo del cielo R03, marca en el suelo R04, contacto R11, icono I04 |
| **Wang** (hechizo) | las energías convergen: círculo eléctrico en el suelo que aturde 1,5 s y, al acabar, hace daño | sello R05, tramos R01 doblados en círculo, electrocutado R10, icono I05 |
| **Voltaje** (hechizo) | barrido de rayos hacia donde miras, con forma de espadazo | barrido R07, contacto R11, icono I06 |

## Orden

1. **R00 primero**: un concepto pintado encima de una captura del juego. Con él el dueño decide el **color** y el
   aspecto. La propuesta es el azul que ya usan los iconos de rayo (`#10213f #1f4c86 #3d8fd0 #8fd0f5 #f2fbff`). Si
   elige otro, se reescriben los iconos (I01–I06); las piezas en grises no cambian, porque las colorea el juego.
2. **Los fotogramas clave antes que su tira**: R01k → R01 y R02, R03k → R03, R07k → R07, R08k → R08.
3. **I01 antes que los otros iconos**: es el ancla del juego de iconos.

## Cómo monta el juego cada pieza (para que Gemini entienda por qué se pide así)

- **Tramos de rayo (R01, R02)**: el juego calcula un camino quebrado de verdad entre dos puntos (la mano y cada
  enemigo de la cadena, o un círculo en el suelo, o el arco del Voltaje) y pone el tramo a lo largo, repetido.
  Por eso **cada tramo entra y sale justo por la mitad de sus bordes**: así empalman sin cortes a cualquier
  distancia. Cambiar de variante cada 2 o 3 fotogramas hace que el rayo parpadee. R01 es el gordo (cadena, rayo del
  cielo, borde del círculo) y R02 el fino (rebotes del arma, arcos que corren por el cuerpo).
- **Rayo del cielo (R03)**: tira de 4 fotogramas, siempre con el punto de impacto abajo en el centro de la celda.
  Al caer, el juego pone la marca R04 en el suelo y el contacto R11 en el impacto.
- **Calcos de suelo (R04, R05)**: vistos desde arriba. **Los grises son tiempo, no luz**: el juego enseña primero
  lo `#fafafa` y lo último lo `#323232`. En R04 la marca se abre del centro hacia fuera; en R05 la energía va **de
  fuera hacia dentro** (el borde aparece primero y el centro al final: «las energías convergen»).
- **Chispazos (R06)**: 12 dibujos sueltos; cada partícula coge uno al azar y vive muy poco. Sirven para el aura del
  héroe, el arma imbuida, la mano y los enemigos electrocutados.
- **Auras (R09, R10)**: tiras en bucle del tamaño del héroe en el juego (unos 64 píxeles de alto; la silueta verde
  de `reference/rayo/aura_guide.png`). R09 es **poder** (ordenada, sube hacia arriba); R10 es **sufrimiento**
  (caótica, a tirones, los arcos agarran el cuerpo). R10 se escala al tamaño de cada bicho.
- **Bola en la mano (R08)**: va pegada a la mano mientras cargas o mantienes el clic.
- **Todo en 5 grises** (menos R00 y los iconos): el juego los colorea con la rampa del rayo, así un mismo dibujo vale
  para otra variante (por ejemplo, un rayo morado para la reina).

## Láminas guía (`reference/rayo/`)

- `scene_base.png`: captura del juego (el héroe con orcos y elfos), base del concepto R00 y escala de todo.
- `scene_guide.png`: la misma captura con marcas verdes de dónde va cada efecto en R00.
- `bolt_tile_guide.png`: la celda de 128x24 del tramo, con los puntos de entrada y salida, y tres seguidas.
- `strike_guide.png`: la celda de 48x192 del rayo del cielo, con el punto de impacto.
- `aura_guide.png`: la celda de 48x84 de las auras, con la silueta del héroe a escala.

**Lo verde de las guías nunca se dibuja.** Las vuelve a hacer `tools/make_magic_refs.py` (con una captura nueva
como argumento para la escena).
