# Armas de la Fase 1 para Gemini (conceptos → modelos de Claude con Sculta)

Encargo del dueño (diciembre 2026). Las armas de la progresión que aún **no tienen modelo**. Lo que vale para el juego
es la lista de **Progresión de objetos** (https://claude.ai/artifact/1o3JVHXZuxGKqGXRMghNkg): si cambia algo allí,
manda el artefacto.

## Qué entregar por arma (igual que el pack anterior, ver `reference/armas/daga_simple/`)

Una carpeta `art_upgrade/reference/armas/<id>/` con:

1. **Lámina ortográfica** `<id>_ref_sheet.png` (fondo gris liso `#808080`): vista de frente, de lado (grosor real) y
   de arriba si hace falta, todas a la misma escala, sin sombras ni perspectiva. Medidas en **metros** escritas.
2. **Punto de agarre** marcado (el centro del mango, donde va la mano). Las arrojadizas también lo llevan.
3. **5 colores planos** + contorno `#090807`. Sin degradados: el juego no tiene brillos y el metal se lee por un borde
   claro en el filo.
4. **Icono 48×48** `icon_<id>_48x48.png`: pixel art nativo, fondo transparente, contorno de 1 px, luz desde arriba a
   la izquierda, el arma en diagonal (empuñadura abajo a la izquierda).
5. **`weapon_meta.json`** con las medidas, el agarre y la paleta (mismo formato que `daga_simple/weapon_meta.json`).

Tamaño real, no de juego: el juego las amplía solo. Low poly: formas claras y pocas piezas, que se lean desde la cámara
isométrica a lo lejos. La silueta es lo que más importa.

## Los tres materiales (escalones)

| Escalón | Cómo se ve | Paleta base (5 tonos) |
|---|---|---|
| **Madera** (Taller) | Madera tallada a mano, vetas oscuras, atada con cáñamo o venda. Como `espada_madera`. | `#2a190e` vetas · `#5b3a20` madera · `#81572f` bisel · `#a07c3b` cáñamo · `#736b61` venda |
| **Mineral cutre** (Yunque) | Hierro ennegrecido, óxido, latón viejo y cuero gastado. Forja chapucera. Como `daga_simple`. | `#22201e` · `#4a4540` · `#736b61` · `#5c321d` óxido/cuero · `#a07c3b` latón |
| **Hierro** («nombre I», Yunque) | **Hierro limpio**: gris frío, no tan brillante como la plata pero ya cuidado, sin óxido. Cada una con un detalle propio. Estética común: líneas rectas y sobrias, remaches pequeños, alguna **banda negra** en el mango. | `#2b2d30` hierro oscuro · `#5f6266` hierro · `#8e9195` filo · `#b9bbbb` brillo del borde · el 5.º tono es el detalle del arma (abajo) |

En el hierro, el **5.º tono** cambia por arma para que no sean todas iguales: cuero negro `#1f1c1b`, madera clara
limpia `#a8794c` o latón limpio `#b08d4a`.

## Madera

### `martillo_madera` · Martillo de madera
Mazo de carpintero grande: cabeza de tronco cilíndrico (más ancha que alta), aros de cáñamo en los dos extremos de la
cabeza para que no se raje y una cuña de madera clavada donde entra el mango. Mango recto con la base envuelta en venda.
Largo ~0,75 m, cabeza ~0,22 × 0,13 m. Golpe de arriba abajo: la cabeza tiene que leerse pesada.

### `vara_madera` · Vara de madera
Bastón de bō recto, ~1,6 m, algo más grueso en el centro. Tres vendas: una en el centro (agarre) y una cerca de cada
punta. Puntas redondeadas y algo más oscuras de usarla. Agarre = el centro.

## Mineral cutre

### `daga_cutre` · Daga cutre
Más tosca que la daga simple: hoja corta y ancha forjada a martillazos (bordes irregulares), sin guarda de verdad (una
tira de hierro doblada), mango de cuero liado con un cordel. ~0,32 m. Apuñalada hacia delante: punta clara.

### `estrella_ninja_1` · Estrella ninja I
Estrella de **cuatro puntas** plana con un agujero en el centro, hierro ennegrecido con el filo de las puntas bruñido
(borde claro). Una punta un poco mellada. ~0,12 m de punta a punta, 4–6 mm de grosor. Se lanza girando y atraviesa: la
silueta de las puntas es lo importante. (En el juego hay un modelo provisional de Claude.)

### `arco_cutre` · Arco cutre
Arco corto de una pieza de madera mal desbastada, con nudos, refuerzos de **chapa de hierro clavada** en las palas y
cuerda de tripa. Agarre de cuero viejo. ~1,1 m de alto. Más pequeño y feo que el arco de madera.

## Hierro («nombre I»)

### `daga_1` · Daga I
**Medio dentada**: un filo liso y el otro con dientes en la mitad cercana a la guarda (como un cuchillo de supervivencia).
Hoja estrecha en punta de aguja, guarda pequeña recta, mango con **banda negra** en espiral y pomo de hierro en gota.
~0,34 m.

### `hacha_pequena_1` · Hacha pequeña I
Hacha de mano con cabeza en barba (el filo baja más que el lomo) y un pico corto detrás. **Mango de madera clara y
limpia**, ligeramente curvado, con una **banda negra** en la base. Dos remaches en el ojo. ~0,45 m.

### `machete_1` · Machete I
Hoja recta y ancha que se ensancha hacia la punta (de tajo, para el golpe de lado), lomo recto con el último tercio en
falso filo. Sin guarda: un tope pequeño. Mango de dos cachas de cuero negro con tres remaches de hierro. ~0,6 m.

### `espada_1` · Espada I
Espada de una mano sobria: hoja recta de doble filo con acanaladura, guarda en cruz recta con las puntas algo caídas,
mango con **banda negra** y pomo de disco. La espada «de manual», limpia. ~0,9 m. Golpe en diagonal.

### `espadon_1` · Espadón I
A dos manos: hoja larga y ancha con un **recazo** (tramo sin filo junto a la guarda, forrado de cuero negro para
agarrarla con la otra mano), guarda ancha recta, mango largo y pomo en pera. ~1,5 m.

### `martillo_1` · Martillo I
**Mezcla**: cabeza de hierro con una cara plana y la otra en **pico corto**, montada en un mango de madera clara con
**langets** (tiras de hierro que bajan desde la cabeza y se clavan en el mango) y una banda negra en la base. ~0,8 m.

### `hacha_1` · Hacha I
Hacha a dos manos de cabeza grande en media luna, con un agujero decorativo en la hoja (aligera y la hace única). **Mango
largo de madera clara y limpia**, con la punta inferior rematada en hierro. ~1,1 m.

### `garrote_1` · Garrote I
Maza simple: cabeza de hierro **con aletas** (6 pestañas verticales) sobre un mango de hierro forrado de cuero negro con
un anillo de latón limpio. ~0,7 m. Silueta compacta y contundente.

### `bomba_1` · Bomba I
Esfera de hierro limpio con **dos bandas cruzadas** y remaches, cuello de latón y mecha trenzada. ~0,17 m de diámetro.
Se lanza en arco y gira en el aire. (En el juego hay un modelo provisional.)

### `granada_1` · Granada I
Granada de mano de hierro: cuerpo ovalado con **gajos** marcados (cuadrícula), tapa con palanca y anilla. ~0,12 m. Se
tira rodando por el suelo. (Modelo provisional en el juego; el verde provisional no es definitivo, que sea hierro.)

### `arco_1` · Arco I
Arco recurvo de madera clara con las **puntas forradas de hierro** y una pletina de hierro en el centro (el agarre),
cuerda clara. Agarre con banda negra. ~1,3 m. Más limpio y elegante que el arco de madera.

### `arco_pesado_1` · Arco pesado I
Arco largo y grueso, casi de la altura del personaje (~1,7 m), con **refuerzos de hierro** en tres puntos de cada pala
y una pletina de apoyo para la flecha. Agarre ancho de cuero negro.

### `rifle_1` · Rifle I
Rifle de cerrojo sencillo: cañón de hierro largo con **abrazaderas** limpias, culata de madera clara recta, cerrojo con
la manilla en bola, guardamonte. Sin óxido. ~1,1 m.

### `lanza_1` · Lanza I
Asta larga de madera clara (~1,8 m) con **punta de hoja de laurel** de hierro y una cruz corta (orejetas) bajo la hoja,
regatón de hierro abajo y una banda negra donde se agarra. Se lanza: la punta tiene que leerse desde arriba. (Modelo
provisional en el juego.)

### `vara_1` · Vara I
Bō de madera oscura con **casquillos de hierro** en las dos puntas y dos anillos de hierro a un tercio de cada extremo.
Centro con banda negra (agarre). ~1,6 m.

### `punos_1` · Puños I
Par de **nudilleras de hierro** con cuatro anillos y la placa de los nudillos con tres puntas romas, sobre una muñequera
de cuero negro. Una por mano (lámina de la derecha; la izquierda es su espejo).

## Las del Troll (falta el diseño del dueño)

`espadon_troll` (Espadón del Troll), `arco_pesado` (Arco pesado del Troll) y `lucero` (Lucero): el dueño las describirá.
No hacerlas todavía.
