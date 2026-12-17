# Backlog

Leyenda: `[ ]` pendiente · `[~]` en curso (pon tu nombre) · `[x]` hecho

## Hito 0: Sandbox de combate (hecho)

- [x] Proyecto Godot 4.7 pixel-perfect (960x540, nearest, snap a píxel)
- [x] Personaje por capas a partir del arte original (chico y chica), manos separadas
- [x] Movimiento con inercia, dash, salto hacia el cursor (estilo Conquer) con sombra
- [x] Sistema de armas: combo al pulsar, carga o ráfaga al mantener, clic derecho, ataque aéreo + caída en picado
- [x] Puños, espada, daga (lanzable), maza, arco (disparo cargado que perfora, triple, lluvia aérea)
- [x] Hitbox / Hurtbox / HitData + bus `Events` (base para talentos y afijos)
- [x] Muñeco de entrenamiento: tambaleo de muelle, flash, paja, números de daño, DPS
- [x] Hitstop, vibración de cámara, cámara que se adelanta al ratón
- [x] Sandbox con luces, sombras (columnas), braseros con fuego y hotbar 1-5
- [x] Test de humo headless (`tests/smoke_test.tscn`)

## Hito 0.2: Sensación y profesiones (hecho)

- [x] Manos siempre derechas (antes rotaban con el arma) y reposo a los costados como en el dibujo
- [x] El personaje mira hacia donde corre; al atacar se gira al ratón
- [x] Andar más vivo: pisadas con polvo, inclinación, cabeza con retardo, giros más secos
- [x] Salto hacia donde corres, con anticipación (se agacha), piernas encogidas en la cima y aterrizaje con squash
- [x] Armas más curradas: estelas, partículas de carga, estocadas con destello, chispas al golpear, más desplazamiento
- [x] Maza: mantener clic derecho = salto aplastante hacia el cursor
- [x] Arco: clic derecho = salto atrás con triple disparo
- [x] Nueva arma: vara bō (alcance largo, molinillo, remolino, salto con pértiga)
- [x] Recolección infinita con tecla E: minería (pico), herboristería (hoz) y pesca (caña con minijuego)
- [x] Inventario de materiales + panel en el HUD + texto "+1 ..." al recoger

## Hito 0.3: Sprite más vivo y magia (hecho)

- [x] Vistas del personaje: frente, lado (3/4 con ojos y pelo girados) y espalda (pelo, nuca y espalda nuevos)
- [x] Zancada al andar de lado, parpadeo y respiración en reposo
- [x] Maná con regeneración + barra en el HUD
- [x] Bola de fuego con clic de la rueda: gesto de la mano libre, proyectil con luz y estela, explosión en área

## Hito 0.4: Primeros mobs (hecho)

- [x] Goblin (rápido, embiste), esqueleto (guarda distancia y lanza huesos) y zombi (lento, aguanta, aplasta en área)
- [x] IA por estados con aviso antes de atacar, aturdimiento, knockback, barra de vida y muerte
- [x] Botín directo al inventario (oreja de goblin, hueso, carne podrida) y reaparición con `MobSpawner`
- [x] Vida del jugador: hurtbox, invulnerabilidad tras golpe, esquivar saltando o con dash, regeneración, muerte y reaparición

## Hito 0.5: Armas a la espalda y 8 direcciones (hecho)

- [x] Arma guardada a la espalda cuando no se usa; se desenfunda al atacar/lanzar y se guarda sola
- [x] Manos libres con balanceo al andar y brazos arriba al saltar
- [x] 5 vistas (8 direcciones con el volteo): frente, diagonal abajo, lado, diagonal arriba, espalda
- [x] Empuñadura real: mano debajo del mango y dedos encima (de espaldas, al revés)

## Hito 0.6: Coop y base de movimiento (hecho)

- [x] Coop de 2 a 4 jugadores: menú (solo / crear partida / unirse por IP), red ENet
- [x] Todo el juego preparado para red: jugadores, armas, hechizos, mobs, muñecos, botín, recolección
- [x] Test de red automático (host + cliente en dos procesos)
- [x] Sprites en 8 direcciones estilo Diablo/PoE: 3/4 de frente, perfil y 3/4 de espaldas dibujados
- [x] Movimiento más rápido y con respuesta inmediata; carrera con zancada, inclinación y brazos;
      arrancar, frenar y girar con peso

## Decisión: personaje 2D o 3D (hecho → 3D real)

- [x] Prototipo A: personaje 3D (vóxeles generados desde los sprites) horneado a sprites en 8 direcciones
- [x] Prototipo B: el mismo personaje en un mundo 3D real (giro libre, luces y sombras 3D)
- [x] Elegido: **3D en tiempo real** (estilo "HD" con modelos de Blender), para que el arte lo pueda hacer el
      dueño del proyecto en Blender y los equipos/armaduras encajen solos en cualquier animación

## Hito 3D.0: Base del juego en 3D (hecho)

- [x] Modelos de muestra CC0 (KayKit Adventurers y Dungeon) en `assets/models/`, hasta tener los propios
- [x] `Avatar3D`: personaje con esqueleto + AnimationPlayer; 4 personajes (caballero, bárbaro, maga, pícara)
- [x] Equipo por ranuras (`EquipmentData`): armas pegadas a los huesos de la mano, casco/capa de serie,
      escudo, y **armadura con esqueleto** que se viste sobre cualquier personaje (`skinned`)
- [x] `Player3D`: movimiento con inercia, giro hacia donde corre, salto, esquiva con invulnerabilidad
- [x] 7 armas (`Weapon3DData`): puños, espada y escudo, mandoble (giro), hacha (remolino), dagas dobles,
      ballesta (abanico de virotes) y bastón (proyectil mágico + nova)
- [x] Hitbox3D / Hurtbox3D / Projectile3D con las mismas reglas de red que el 2D
- [x] Muñeco 3D (tambaleo, destello, paja, números de daño, DPS)
- [x] Mazmorra de prueba con antorchas, sombras, niebla, glow; cámara en diagonal que sigue al jugador
- [x] Coop desde el principio: test de humo 3D y test de red 3D (host + cliente)
- [x] Menú: elegir mundo 3D (nuevo) o 2D pixel art, y personaje

## Hito 3D.0b: Estilo pixel art (hecho)

- [x] Mundo a baja resolución con escalado entero, cámara ortográfica pegada a la rejilla de píxeles
- [x] Luz por bandas (toon), texturas nearest y contorno de 1 px en todos los modelos (script de importación)
- [x] Filtro final: paleta reducida, tramado, tinte de sombras (`pixel_post_material.tres`)
- [x] Cabeza más pequeña en los personajes de muestra (`BoneScaleModifier`)

## Hito 3D.0c: Combate del 2D en 3D, movimiento y cámara (hecho)

- [x] Ataques por datos (`Attack3D`): combo con avance, carga (mantener), ráfaga, clic derecho, mantener clic
      derecho (salto aplastante), ataque aéreo con caída en picado y golpe al aterrizar, salto atrás con abanico
- [x] Bola de fuego con maná (clic de la rueda), explosión en área; barra de maná y chuleta del arma en el HUD
- [x] Movimiento más directo, relativo a la cámara; salto estilo Conquer con agachada, aterrizaje y polvo
- [x] Interpolación de física (adiós a los tirones); menos luces con sombra; sin luz que sigue al jugador
- [x] Cámara isométrica estilo Diablo (Tab para comparar con la diagonal), más lejos y con zoom (+ / -)
- [x] Menos granulado: mundo a 960x540, sin tramado ni paleta reducida

## Hito 3D.0d: Personajes con proporciones de adulto (hecho)

- [x] Packs CC0 de Quaternius: ropa modular (explorador y campesino) + Universal Animation Library
- [x] Retarget al humanoide de Godot: las animaciones de armas de KayKit valen para el esqueleto de Quaternius
- [x] Ropa y capucha como equipo de serie (OUTFIT / HEAD), armas en un agarre colocable a mano (GripR / GripL)
- [x] Repo adelgazado (425 MB -> 36 MB): de los packs de Quaternius solo queda lo que usa el juego; fuera la ropa
  modular y sus `.tres` (ranger_outfit, ranger_hood, peasant_outfit). Siguen en el historial de git.
- [x] Sin normal maps ni brillos al importar (luz por bandas limpia) y contorno más fino

## Hito 3D.1: Limpieza (hecho)

- [x] Fuera el sandbox 2D, los prototipos, el horneador de sprites, los personajes cabezones y la mazmorra
      (siguen en el historial de git si hace falta recuperar algo: enemigos 2D, recolección, etc.)
- [x] Un solo personaje (cuerpo base en ropa interior), cámara solo isométrica, menú simplificado
- [x] HUD: orbe de vida estilo Diablo + barra de 8 huecos con iconos (hueco vacío = puños)
- [x] Bō (bastón largo para pegar) en vez del bastón mágico; ataques en el aire sin caída en picado
- [x] Muñecos con saltito al recibir golpes (knockup); muerte y reaparición del jugador
- [x] Rendimiento: hitboxes apagadas cuando no golpean, sin luces con sombra de más, interpolación en el proyecto

## Hito 3D.2: Look y mundo de inicio (hecho)

- [x] Look Lab (artefacto) para elegir luz, sombreado, imagen y color de día y de noche
- [x] Look elegido en el juego: luz suave de día, por bandas de noche, sin contorno, filtro de color y viñeta
- [x] Ciclo de día y noche con el sol y la luna moviéndose (sombras que giran), antorchas de noche
- [x] Mundo más amplio con el pack de entorno: bosquecillos, rocas, troncos, montañas en el borde
- [x] Zona de salida con 4 muñecos y 4 antorchas

## Hito 3D.3: Luces, menú y rendimiento (hecho)

- [x] Sol dinámico con colores por hora (amanecer y atardecer cálidos), noche más clara
- [x] Bandas de noche solo en el sol/la luna: antorchas y hechizos con luz suave
- [x] Menú de Esc con hora del día, luces e imagen en directo
- [x] Rendimiento: entidades que duermen, decoración agrupada (MultiMesh), suelo sin sombras, mallas low poly,
      precalentado de shaders, test de rendimiento (`tests/perf_test.tscn`)

## Siguiente

- [x] **Armas del Notion** (página "Armas" del dueño): motor de combate `PlayerCombat3D` (posturas con 1/2/3, guardia
  y furia, canalizar, carrerilla, marcas y teletransportes, zonas, giros y volteretas procedurales, estados en los
  enemigos) y 13 armas en la bolsa: daga, dagas gemelas, espada de estilo, espada, espadas del berserk, espadón,
  vara (mono/toro/serpiente), arco corto, arco largo, pistola láser, rifle, lanzallamas, artista marcial (sin arma:
  puños/palmas/patadas + 6 secuencias). Escudo: guardia y golpe de escudo (`shield_moves.tres`).
- [ ] Armas: modelos propios de arco, rifle, pistola láser y lanzallamas (ahora ballestas, varita y bomba de humo) e
  iconos propios (ahora se repiten)
- [ ] Armas: animaciones que faltan (mortal atrás, patadas variadas, palmas, arco, nunchaku): ahora se usan las que
  hay + giros y volteretas procedurales (`spin_turns`, `flip_turns`)
- [ ] Armas: iconos de estados en los enemigos (ahora puntos de color) y en el HUD la postura, la furia y el calor
- [ ] Armas: lo que el Notion deja abierto (ver la lista de dudas que se le pasó al dueño): explosión de la meditación
  por umbral de vida, perder progreso de artista marcial al usar otras armas, maza y escudo (páginas vacías)
- [ ] Equilibrar daños, costes y tiempos de las armas nuevas jugando
- [ ] **Magia** (Notion: página Greedit, "Magia (novedades)", y subpágina "magias"; esperando a que el dueño acabe
  "magias"). Decidido: con arma, un elemento y sus dos hechizos de apoyo (bufo e imbuición) en **Q y E**, los clics
  siguen siendo del arma; los magos (talento +1 elemento, sin armas) lanzan con los clics, un elemento por mano, y
  tienen modos en 1, 2, 3. Pergaminos que caen y se ligan con clic derecho en la bolsa; maestría por uso de cada
  elemento; rayo, fuego, hielo y luz (luz cura y bufa; mucha luz desbloquea oscuridad). El dial para elegir el
  elemento de cada mano: provisional con los huecos del panel C, el aspecto lo decide el dueño después.
- [ ] Pantalla de créditos en el juego (el pack de entorno es CC BY 4.0: hay que citar a k0rveen)
- [ ] Reloj o indicador de la hora (si el dueño lo quiere)
- [~] (Claude) Ajustar el agarre de cada arma, la mano cerrada y el moveset desde el Weapon Lab
  (https://claude.ai/artifact/FH12LDbC4rbF4S6QiZcRhB): el dueño manda la receta y se pasa a los `.tres`
  (falta: escala y offsets de la otra mano en el equipo, cerrar dedos en el juego, animación de correr por arma)
- [x] La voltereta de la esquiva ya no se corta a medias (cabe en la esquiva + `dodge_recovery`)
- [~] (Claude) **Combat Lab** (https://claude.ai/artifact/UpMmvDnRqbyfmvAqeSaKRs): portada = vídeos de cada ataque de cada arma
  grabados en el juego (`tests/combat_reel.tscn`), con el juice nuevo; el simulador de antes sigue en `sim.html`. Simulador: cada ataque como en el juego contra el
  muñeco + editor de efectos por capas (fantasma, impacto, sangre, polvo, rotura del suelo; magias de fuego, rayo, agua
  y viento). Cada parámetro de capa es uno de GPUParticles3D/ParticleProcessMaterial. Esperando la receta del dueño
  para pasar los efectos al juego (escenas de partículas + fantasmas + rayos) y los cambios de los ataques.
- [~] (Claude) **Anim Lab** (https://claude.ai/artifact/FReje7SL6c8AXZjAZzMhkn): golpe inicial de las armas de la Fase 1
  fotograma a fotograma (vista del juego y de lado) para pulir las animaciones con el dueño. Hecha: daga (paso + brazo
  recto, `Dagger_Step_Stab`). Esperando sus comentarios del resto;
  después, los bichos y jefes con el mismo método (`tests/anim_lab.tscn` + `tools/anim_lab_sheets.py`)
- [x] Fuera los efectos inventados de giro y golpe al suelo (whirl, slam)
- [x] (de prueba, con BinbunVFX) Rueda del ratón = cambiar de magia (bola de fuego, llamarada, bola de rayo, rayo);
  aura roja tras la esquiva; área de fuego bajo los pies en el golpe cargado del mandoble. Pendiente: que el dueño
  elija qué efectos se quedan y para qué.
- [ ] Números de daño en el HUD (nítidos) en vez de Label3D pixelado
- [ ] Personaje propio hecho en Blender (mismo esqueleto, ver AGENTS.md)
- [ ] Enemigos 3D (la IA del 2D está en el historial: enemy.gd)
- [ ] Recolección 3D (minería, herboristería, pesca) e inventario
- [ ] Armas a la espalda cuando no se usan
- [x] (Claude) Juice del combate por código: estelas de arma, fantasmas, impactos, críticos, muertes, golpe al suelo,
  bloqueo, carga, fogonazos, estados con efectos, proyectiles y zonas restilizados, zoom de golpe (ver AGENTS.md)
- [x] (Claude) Modelos de prueba por código (arco corto, arco largo, rifle, pistola láser, lanzallamas) e iconos
- [ ] Sonidos de combate
- [ ] Mando: apuntado con stick (ya existe `Player3D.aim_target_override`)

## Hito 2: Enemigos y progresión

- [x] Bichos de prueba (bruto, corredor, gordo, tirador) que aparecen sin parar fuera de la zona segura de la base,
  más fuertes según la zona, con daño en red; test de humo y de red los cubren
- [x] Animaciones de la Universal Animation Library 2 (repo zombieresurrection) en armas y bichos
- [ ] Ajustar números de los bichos jugando (vida, daño, velocidad, cuántos salen)
- [x] Botín y experiencia al matar: el botín cae al suelo (estilo Diablo) con 5 rarezas de colores y animaciones
  (`src/loot/`), se recoge pasando por encima, nombre en el HUD y lista de lo recogido; experiencia repartida entre
  los jugadores cercanos, niveles (1 punto de Legado por nivel) con efecto al subir. Tecla L = tirar una de cada.
- [x] Barra de experiencia: tubo vertical a la izquierda (`src/ui/hud/xp_tube.tscn`); las otras opciones, borradas
- [ ] Sonidos de caída por rareza (`RarityData.land_sound`, ahora vacío)
- [x] Panel de personaje (C): equipo alrededor del muñeco 3D, bolsa de 40 huecos, estadísticas; arrastrar o clic
  derecho para equiparse lo recogido
- [ ] Objetos para los huecos vacíos (cabeza, pecho, anillos, talismanes, brebajes...): ahora solo hay armas (escudos quitados por ahora)
- [ ] Guardar el personaje (equipo, bolsa, nivel, talentos) entre partidas
- [ ] Que la rareza cambie el objeto (afijos de la forja, ver GDD §5); ahora solo es el aspecto
- [ ] Botín propio por bicho (`MobData.loot`) cuando haya objetos de verdad (ahora todos usan `test_loot.tres`)
- [x] Cuerpos para los bichos: orcos y elfos de Quaternius Fantasy Races (`src/enemies/bodies/`)
- [ ] Que cada tipo de bicho salga con variantes de color al azar (las texturas ya están en `Fantasy Races/Textures`)

- [ ] Pathfinding (NavigationAgent3D) cuando haya obstáculos de verdad
- [ ] Primer boss

## Hito 3: Mundo (diseño en GDD §2)

- [~] (Claude) **World Lab** (https://claude.ai/artifact/N2H9aTAHKYeqoNqyyE3R6k): prototipo 2D de la forma de los tres
  mundos (biomas con pesos, cordilleras con pasos, sitios, caminos, zonas de dificultad). Esperando la receta del dueño.
- [x] Generador del World Lab en Godot (`src/world/gen`): mapa grande por semilla (<1 s, guardado en disco), mundo
  por trozos de 32 m, montañas que no se suben, decoración por bioma (de prueba), recorte de lo que tapa al jugador,
  mapa de prueba con la M
- [ ] Sitios en el mundo (entradas de dungeon, campamentos, bosses...): ahora solo salen en el mapa de la M
- [x] Caminos dibujados en el suelo (los del mapa, suavizados y serpenteando)
- [ ] Semilla elegida por el host al crear el mundo y mandada a los clientes (ahora va fija en la escena)
- [x] **Suelos por bioma** (https://claude.ai/artifact/CfXXEhpv7dnYhTYm6WzKnr): suelo pixel art por código, montañas,
  árboles y agua/lava por bioma. Decisiones apuntadas en GDD §2 "Aspecto del mundo".
- [x] Pasar el suelo del laboratorio al generador: `GroundVariant` por versión (paletas del laboratorio), suelo calculado
  en el shader con máscaras por trozo, versiones de cada bioma como subzonas que se mezclan; desierto sin caminos
- [x] Cordilleras de picos cubiertos del mismo suelo (sin pared de roca), con pared invisible para no subirlas
- [x] Árboles y cactus por código con textura pixel art (robles, pinos, pinos nevados, árboles secos, cactus) y matas
- [ ] Aspecto de la **jungla** y la **montaña**: ahora llevan paletas provisionales (el laboratorio no las tenía): que
  las elija el dueño
- [ ] Afinar con el dueño en el juego: densidad de árboles/matas/sueltos (la norma: pocos y bien hechos), altura de las
  montañas (6 m), luz del suelo frente al personaje (`light_gain`, `sun_gain`, `tree_light_gain` de `Land`)
- [ ] Bioma infierno (ceniza y lava) cuando haya mundo del infierno
- [ ] Al acercarse a un árbol que tapa al jugador, el recorte deja ver el hueco de dentro: probar otra forma (fundido)
- [ ] Ríos y lagos conectados: malla a lo largo de la curva + shader de agua / hielo / lava del laboratorio
  (el desierto no lleva agua)
- [ ] Bocas de cueva hechas a mano que el generador pone al pie de las montañas
- [ ] Estructuras hechas a mano (escenas) que coloca el generador
- [ ] Dungeons por pisos con salas hechas a mano, pantalla de carga al entrar, se regeneran al cambiar de dificultad
- [ ] Guardado del mundo (persistente) y de lo que cambia (cofres, vetas, bosses muertos)
- [ ] Piedra del primer boss: canalizarla te devuelve a la base
- [ ] Generación por semilla con `FastNoiseLite` por chunks
- [ ] Bioma bosque + cueva
- [ ] Punto de spawn (cofre infinito, hamaca) y área de estaciones
- [ ] Vetas de distintos minerales por bioma (ahora solo cobre)
- [ ] Profesiones con nivel (más rápido / mejor botín al subir)

## Coop (mejoras)

- [ ] Suavizado de la posición de los jugadores/mobs remotos (interpolación) para conexiones con lag
- [ ] Nombre de jugador y lista de conectados en el HUD
- [ ] Chunks del mundo cargados por jugador (cuando exista el mundo generado)

## Magia (siguiente)

- [ ] Más hechizos (rayo, escarcha, curación...) y un hueco de hechizo seleccionable
- [ ] Estados elementales (quemado, congelado...) a través de `HitData.tags`
- [ ] Rama de Magia del árbol de talentos que modifique los hechizos

## Diseño y progresión (fuente: Notion «Progreso»)

El diseño del dueño vive en Notion (Greedit › 🗺️ Progreso, ⚙️ Sistemas) y se ve en el **mapa de progreso**
(https://claude.ai/artifact/Dj6ocnWYdrGEZc1XNHdzW5, código en `docs/progreso/`). Lo que choca con lo hecho está en
Notion «❓ Preguntas y contradicciones».

- [x] (Claude) Notion ordenado: Progreso › Fase 1 (8 páginas en orden), base de datos Objetos, Sistemas, Archivo
- [x] (Claude) Mapa de progreso (artefacto): fases del mundo y camino de la Fase 1 con fichas, objetos y probabilidades
- [ ] Fase 1 en el juego, en este orden: base (hoguera, agujero, hamaca, Paisano) → bichos del bosque por ecosistema
  (día/noche) → niveles por familia de arma y casillas de combo → taller a las 100 bajas y crafteo → bajadas y minería →
  horno, yunque y gemas → ritual del altar (166) y Troll de sangre
- [x] (Claude) Loot estilo Terraria: materiales apilables (`ItemData.max_stack`, número en el hueco), tabla del bosque
  (pieles de lobo y oso, rara vez un arma), tala con cualquier golpe cuerpo a cuerpo (madera; el árbol vuelve a salir),
  contador de bajas (`Player3D.kills`, para todos los que hicieron daño), empezar con espada + arco (armas de prueba con F7)
  - Pendiente: iconos de los materiales provisionales (madera, pieles); los árboles talados no se sincronizan a quien
    entra tarde
- [x] (Claude) Escudos quitados (el dueño los quiere fuera por ahora): objeto, guardia de escudo y `allows_shield`
- [ ] Tamaño por vida: el personaje (y su arma) crece con la vida, tope +15 % en todo el juego; las áreas de los
  ataques suben aparte del modelo. Pendiente de los números de vida
- [x] (Claude) Maestría por familia y casillas de combo: `FamilyData` (Ligeras, Pesadas, Rango, Marcial), nivel con
  golpes y bajas, 1 casilla a nivel 0 y una más por nivel, piezas (`Attack3D.unlock_level`, `slot_cost`) y extras
  (mantener, clic derecho avanzado, especial, posturas, secuencias) por nivel; panel del Maestro de armas (K)
  - Pendiente (diseño del dueño): elegir el clic derecho, la opción «Solo 2», qué familia sube con las manos de rayo,
    nombres de los golpes (`Attack3D.display_name`), guardar la maestría (no hay partidas guardadas aún), curva de
    experiencia y niveles de cada extra (están a ojo en `src/progression/families/`)

## Sistemas de build (diseño pendiente)

- [ ] Maestría por familia de arma (Ligeras, Pesadas, Lanzables, Rango, Marcial) con casillas de combo (ver Notion): se
  empieza con un clic izquierdo y uno derecho, sin combos recomendados; los golpes de cada arma son piezas que se colocan
- [ ] Pico y caña: se hacen una vez en el taller; luego cambian de skin con el nivel de la profesión
- [ ] Loot del Troll: espadón o arco (50/50), gema piedra (una por jugador; qué es, por decidir), núcleo de sangre
  (material de crafteo/mejora), cabeza (trofeo) y un único (el otro arma 50 %, lucero 30 %, collar 18 %, hombrera 2 %;
  en el Troll + 40/30/25/5)
- [x] Árbol de Legado (T): 4 columnas (Fuerza, Agilidad, Vida, Magia), rangos, requisitos por fila y por talento,
  talento clave abajo; suma estadísticas al jugador (`src/progression/`)
- [ ] Talentos de verdad (los de ahora son de ejemplo; el diseño es del dueño). Quitar desaprender gratis (clic derecho)
- [ ] Qué da la racha de golpes (barra de combo amarilla; ahora solo cuenta)
- [ ] Peso de armas vs fuerza (penalización suave)
- [ ] Dual wield
- [ ] Agarre a dos manos para armas pesadas (ahora todas van a una mano; la mano libre flota)
- [ ] Gemas en el yunque (mods, kits, brillo por rareza). Lo crafteado tiene stats base y solo se mejora con gemas
- [ ] Brebajes: ingredientes con propiedades por bioma

## Arte

- [~] **Arte v2 con Gemini** (Claude): Claude prepara y revisa, Gemini genera. Todo en `art_upgrade/` (no se tocan los
  originales; lo aprobado va a `assets_v2/`). Primer lote: HUD, partículas, efectos, números de daño, dagas y bichos
  de prueba (armas no).
  - [x] Fase 1: inventario (`art_upgrade/inventory.md`) y capturas de referencia (`art_upgrade/reference/`,
    `tests/mob_shots.tscn`)
  - [x] Fase 2: guía de estilo (`art_upgrade/STYLE.md`) y láminas (`art_upgrade/tools/make_refs.py`)
  - [x] Bichos: opción A (repintar las texturas de los orcos y elfos de Fantasy Races, STYLE.md §8)
  - [x] Fase 3: manifest de generación (`art_upgrade/manifest.md`, 42 entradas; lo escribe
    `tools/build_manifest.py` desde `tools/manifest_data.py`; estados en `status.json`; instrucciones `GEMINI.md`)
  - [ ] Esperando a Gemini: que deje las imágenes en `art_upgrade/incoming/`
  - [x] Herramientas listas (probadas con imágenes falsas): `tools/postprocess.py` (fondo, paleta, rejilla, tiras;
    `--approve` copia a `assets_v2/`), tecla F9 (`ArtSwap`), `tools/build_compare.py` → `compare.html`,
    `tests/art_swap_shots.tscn` (capturas antes/después) y sprites en grises en `fx_sprite_*`
  - [ ] Fase 4: revisar lo que mande Gemini (lote 0 primero)
  - [ ] F9 aún no cambia: chispas alargadas (P01, `fx_streak`), llama (P11, `fx_fire`), tiras grandes (E01-E04),
    grieta y onda del suelo (E05, E06), estela (E07) y haz del botín (E08): cada uno necesita su textura en su shader
  - [x] Lote 7, magia de rayo (23 entradas: concepto R00, tramos de rayo que empalman, rayo del cielo, calcos, Wang,
    Voltaje, bola en la mano, auras del héroe y del enemigo electrocutado, contacto, estela e iconos I01-I06); guía
    `art_upgrade/RAYO.md` y láminas en `reference/rayo/` (`tools/make_magic_refs.py`). Recibido (azul) y montado en el juego
  - [x] Lotes 8 (fuego, 21 entradas) y 9 (hielo, 19 entradas): guías `FUEGO.md` y `HIELO.md`, láminas en `reference/fuego|hielo/`.
    Esperando a Gemini (conceptos F00 y G00 primero)
- [x] (Claude) Magia de rayo con el arte del lote 7 (`assets/vfx/rayo/`, `src/magic/fx/`): Manos de rayo (cadena al clic
  y canalizada, rayo del cielo y tormenta), Wang y Voltaje en la rueda, Lord of Thunder (Q) y Queen of Thunder (E), enemigo
  electrocutado. Capturas: `tests/magic_shots.tscn`
  - [ ] Equilibrar jugando (daños, maná, probabilidad de aturdir)
  - [x] Queen of Thunder rebota con el 35 % del daño (el 5 % del Notion sacaba "1"; el dueño dijo que se subiera)
  - [x] HUD de Q y E (`HudEffectSlot`): tecla, brillo y tiempo que queda, enfriamiento con segundos
  - [x] Estela del arma imbuida con el dibujo R12 en el filo
  - [x] Sin destellos ni estrellas amarillas en los golpes de rayo
  - [ ] Chispazos R06 saltando del arma imbuida
  - [ ] Voltaje y el sello de Wang van a 2x píxeles (el dibujo a 1:1 se queda pequeño para el alcance): ¿dibujarlos más grandes?
  - [ ] Pergaminos, elementos por mano, maestría (diseño del Notion) y los otros elementos (fuego y hielo cuando llegue su arte)
- [x] (Claude) Armas de Gemini modeladas con Sculta: Daga simple y Karambit cutre (`tools/sculta/`, `assets/models/greedit_weapons/`)
  - [ ] Ataques propios (ahora usan los de la daga) y si el karambit va en agarre invertido
  - [x] Filo metálico: el metal va en tres capas (plancha, filo claro y brillo en el borde)
- [x] (Claude) Pack de armas de Gemini con Sculta: espada de madera (arma inicial), hacha, espadón, machete de carnicero,
  martillo (ataques nuevos), cuchilla de carnicero, arco de madera y rifle de caza; las tres dagas en versión sola y doble.
  Quitadas las armas viejas de KayKit y las de prueba por código; quitadas sin sustituto: vara (bō), ballesta (arco corto),
  pistola láser, lanzallamas y espadas del berserk (sus ataques, en el commit e3784b9)
  - [ ] Modelos que faltan para volver a meter: vara = bastón (familia Marcial, con sus posturas como antes), ballesta/arco corto, pistola láser, espadas del berserk (el lanzallamas se ha eliminado del diseño)
    (dos espadas), escudo propio (sigue el de KayKit) y flechas propias
  - [ ] Iconos propios para las versiones dobles de las dagas (ahora usan el de la sola)
  - [ ] Martillo: probar y ajustar sus ataques (barrido, martillazo, giro, terremoto, salto aplastante, molino)
  - [ ] Agarre a dos manos de martillo y espadón (la mano izquierda flota)
- [x] (Claude) Armas recortadas a su golpe inicial (pedido del dueño): fuera combos largos, mantener, clic derecho,
  guardia, hacha y dagas dobles; los ataques de antes guardados en `archive/armas/`. Lanza I (Rango, se lanza) y
  lanzables (estrella ninja I atraviesa girando, bomba I en arco, granada I rodando); cuchillas quitadas
  - [x] Armas de la Fase 1 de Gemini modeladas (`tools/sculta/gen_fase1.py`): daga, espada, espadón, martillo, garrote,
    hachas, varas, arcos (cutre, I, pesado), rifle I, lanza cutre y lanzables; quitado el rifle de caza cutre
  - [x] Hachas: tajo de lado por el medio. Garrote fuera de la progresión: queda como «Lucero (pruebas)» en la bolsa de prueba
  - [ ] Si la vara lleva posturas
  - [ ] Agarre a dos manos de hacha, espadón y arco pesado (la mano izquierda flota)
  - [ ] Ver en el juego cómo vuelan (punta de la lanza, altura de la granada al rodar) y mejorar sus iconos provisionales
  - [ ] Diseño de los lanzables (mejoras «que acaban haciendo movidas bien locas», lo hablará el dueño)
- [ ] `src/magic/magic_spell.gd` (MagicSpell) se ha quedado sin usar: la magia va con Spell3DData y Weapon3DData
- [ ] Paleta de piel/pelo intercambiable por shader (en vez de `self_modulate`)
- [ ] Vistas de espalda y perfil del personaje (ahora solo hay frontal)
- [ ] Sprites de armas definitivos y más armas (hacha, lanza, bastón)
- [x] Fuente pixel para la UI (Jacquard 12 títulos, Jersey 10 texto) e interfaz pixel art generada (`tools/gen_ui_kit.py`)
- [ ] Números de daño con la fuente pixel del HUD
- [ ] Sonidos de la interfaz (abrir paneles, equipar, aprender talento)
- [ ] Tileset de suelo y paredes de mazmorra
