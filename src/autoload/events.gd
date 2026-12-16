extends Node
## Bus de eventos global.
## Los sistemas que reaccionan a lo que pasa en combate (talentos, afijos de forja,
## brebajes, logros...) se conectan aquí en vez de tocar el código del arma.

## Un golpe ha impactado. `target` es el nodo dueño del Hurtbox.
signal hit_landed(hit: HitData, target: Node)
## Petición de vibración de cámara.
signal camera_shake_requested(strength: float, duration: float)
## Tirón de zoom de la cámara (golpes fuertes, críticos, muertes): `amount` = parte del zoom que se acerca (0.05 = 5%).
signal camera_punch_requested(amount: float)
## Petición de "hitstop" (congelar el juego unos milisegundos para dar peso al golpe).
signal hitstop_requested(duration: float)
## El jugador que controla este ordenador ya está en el mundo (para enganchar HUD, cámara...).
signal local_player_ready(player: Player3D)
## Un bicho ha muerto (solo en el host, que es quien lo simula): botín y experiencia.
signal mob_died(mob: Node)

## Ha caído un árbol talado (solo en el host): el botín suelta su madera.
@warning_ignore("unused_signal")
signal tree_felled(at: Vector3, tree: TreeData)
