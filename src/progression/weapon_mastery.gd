class_name WeaponMastery
extends Node
## Maestría del jugador: experiencia y nivel por familia de armas, y las piezas que ha puesto en sus casillas de combo
## (por arma y postura). Vive en el ordenador del dueño, como la bolsa: las copias de los demás no la necesitan, porque
## los ataques viajan por red con su clave original ("0:combo2") y la copia los busca en el arma.
## Lo usa PlayerCombat3D para saber qué golpes salen con el clic izquierdo y qué extras están abiertos.

signal changed
signal level_up(family: FamilyData, level: int)

## Prueba y tests: todo abierto, con el combo entero del arma.
@export var unlock_all := false

var _xp := {} # family id -> experiencia dentro del nivel
var _levels := {} # family id -> nivel
var _loadouts := {} # "ruta del arma#postura" -> Array[int] (índices del combo; -1 = casilla vacía)


func level_of(family: FamilyData) -> int:
	return _levels.get(family.id, 0) if family else 0


func xp_of(family: FamilyData) -> int:
	return _xp.get(family.id, 0) if family else 0


func slots_for(family: FamilyData) -> int:
	return family.slots_at(level_of(family)) if family else 0


## Suma experiencia a una familia (y sube de nivel las veces que haga falta).
func add_xp(family: FamilyData, amount: int) -> void:
	if family == null or amount <= 0:
		return
	var level := level_of(family)
	if level >= family.max_level:
		return
	var xp := xp_of(family) + amount
	while level < family.max_level and xp >= family.xp_to_next(level):
		xp -= family.xp_to_next(level)
		level += 1
		_levels[family.id] = level
		level_up.emit(family, level)
	_xp[family.id] = 0 if level >= family.max_level else xp
	changed.emit()


## Nivel de familia que pide la pieza `index` del combo.
static func piece_level(a: Attack3D, index: int) -> int:
	return a.unlock_level if a.unlock_level >= 0 else index


## true si la pieza `index` del combo de `moves` ya está desbloqueada.
func piece_unlocked(weapon: Weapon3DData, moves: Weapon3DData, index: int) -> bool:
	if unlock_all or weapon == null or weapon.family == null:
		return true
	return index < moves.combo.size() and piece_level(moves.combo[index], index) <= level_of(weapon.family)


## Las casillas de combo de un arma y postura (índices del combo, -1 = vacía), tantas como da el nivel.
func loadout(weapon: Weapon3DData, stance: int) -> Array[int]:
	var moves := _moves(weapon, stance)
	var out: Array[int] = []
	if moves == null:
		return out
	if unlock_all or weapon.family == null:
		for i in moves.combo.size():
			out.append(i)
		return out
	var key := _key(weapon, stance)
	if not _loadouts.has(key):
		var first: Array[int] = [0] # empiezas con la primera pieza
		_loadouts[key] = first
	var saved: Array[int] = _loadouts[key]
	var slots := slots_for(weapon.family)
	var used := 0
	for i in saved:
		if i >= 0 and i < moves.combo.size() and piece_unlocked(weapon, moves, i):
			var cost := moves.combo[i].slot_cost
			if used + cost > slots:
				break
			out.append(i)
			used += cost
	return out


## Casillas que ocupan las piezas puestas.
func used_slots(weapon: Weapon3DData, stance: int) -> int:
	var moves := _moves(weapon, stance)
	var used := 0
	for i in loadout(weapon, stance):
		used += moves.combo[i].slot_cost
	return used


## Pone una pieza al final del combo (si cabe). Devuelve false si no cabe o no está desbloqueada.
func add_piece(weapon: Weapon3DData, stance: int, index: int) -> bool:
	var moves := _moves(weapon, stance)
	if moves == null or weapon.family == null or unlock_all or not piece_unlocked(weapon, moves, index):
		return false
	if used_slots(weapon, stance) + moves.combo[index].slot_cost > slots_for(weapon.family):
		return false
	var list := loadout(weapon, stance)
	list.append(index)
	_loadouts[_key(weapon, stance)] = list
	changed.emit()
	return true


## Quita la pieza de la posición `at` del combo (siempre queda al menos una).
func remove_piece(weapon: Weapon3DData, stance: int, at: int) -> bool:
	var list := loadout(weapon, stance)
	if weapon == null or weapon.family == null or unlock_all or list.size() <= 1 or at < 0 or at >= list.size():
		return false
	list.remove_at(at)
	_loadouts[_key(weapon, stance)] = list
	changed.emit()
	return true


## Extras del arma que abre el nivel de familia: &"hold", &"alt_extra", &"nth", &"stances", &"sequences".
func allows(weapon: Weapon3DData, what: StringName) -> bool:
	if unlock_all or weapon == null or weapon.family == null:
		return true
	var f := weapon.family
	var need := 0
	match what:
		&"hold": need = f.hold_level
		&"alt_extra": need = f.alt_extra_level
		&"nth": need = f.nth_level
		&"stances": need = f.stance_level
		&"sequences": need = f.sequence_level
	return level_of(f) >= need


func _moves(weapon: Weapon3DData, stance: int) -> Weapon3DData:
	if weapon == null:
		return null
	if not weapon.stances.is_empty():
		return weapon.stances[clampi(stance, 0, weapon.stances.size() - 1)]
	return weapon


func _key(weapon: Weapon3DData, stance: int) -> String:
	return "%s#%d" % [weapon.resource_path, stance]
