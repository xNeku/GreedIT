class_name HitData
extends RefCounted
## Información de un golpe. La crea el arma al impactar y viaja hasta el Hurtbox.
## Además del daño lleva lo que le hace a la víctima (lanzarla al aire, aturdirla, marcarla...): lo aplica quien manda
## sobre ella (el host en los bichos) con su CombatStatus3D.

var amount: int = 0
var is_crit: bool = false
var knockback: Vector2 = Vector2.ZERO
var source: Node = null
var attack_name: StringName = &""
var tags: PackedStringArray = PackedStringArray()

# --- Lo que le hace a la víctima (0 / vacío = nada) ---
## Velocidad hacia arriba (m/s): la manda al aire.
var launch := 0.0
## Segundos que se queda flotando arriba (golpes que la dejan colgada).
var hang := 0.0
## Segundos aturdida (sin moverse ni atacar).
var stun := 0.0
## Estamparla contra el suelo (si está en el aire, cae de golpe y se queda aturdida).
var slam := false
## Atraerla hacia este punto (agrupar enemigos). INF = no.
var pull_to := Vector3.INF
## Sangrado y quemadura: daño por segundo y segundos.
var bleed := 0.0
var burn := 0.0
var dot_time := 0.0
## Marca que le deja (la usan otros ataques: teletransporte, críticos, explosiones).
var mark: StringName = &""
## Marca que se gasta con este golpe.
var consume_mark: StringName = &""
## Segundos en que recibe más daño (resistencias rotas).
var vulnerable := 0.0
## Segundos ralentizada.
var slow := 0.0
## Segundos electrocutada (solo se ve).
var shock := 0.0


## Crea un golpe tirando el crítico. `base * multiplier`, ±10% de variación.
static func roll(base: float, multiplier: float, crit_chance: float, crit_multiplier: float) -> HitData:
	var hit := HitData.new()
	hit.is_crit = randf() < crit_chance
	var damage := base * multiplier * randf_range(0.9, 1.1)
	if hit.is_crit:
		damage *= crit_multiplier
	hit.amount = maxi(1, roundi(damage))
	return hit


## Copia lo que el ataque le hace a la víctima.
func apply_attack(attack: Attack3D) -> HitData:
	if attack == null:
		return self
	launch = attack.launch
	hang = attack.hang_time
	stun = attack.stun if attack.stun_chance >= 1.0 or randf() < attack.stun_chance else 0.0
	shock = attack.shock
	slam = attack.slam
	bleed = attack.bleed
	burn = attack.burn
	dot_time = attack.dot_time
	mark = attack.mark
	vulnerable = attack.vulnerable
	slow = attack.slow
	return self


## Para mandarlo por red (solo lo que no está vacío).
func to_dict() -> Dictionary:
	var d := {
		"amount": amount, "crit": is_crit, "kb": knockback, "name": attack_name, "tags": tags,
		"source": String(source.get_path()) if source and source.is_inside_tree() else "",
	}
	for key in ["launch", "hang", "stun", "bleed", "burn", "dot_time", "vulnerable", "slow", "shock"]:
		if get(key) != 0.0:
			d[key] = get(key)
	if slam:
		d["slam"] = true
	if pull_to != Vector3.INF:
		d["pull_to"] = pull_to
	if mark != &"":
		d["mark"] = mark
	if consume_mark != &"":
		d["consume_mark"] = consume_mark
	return d


static func from_dict(data: Dictionary, context: Node) -> HitData:
	var hit := HitData.new()
	hit.amount = data.get("amount", 0)
	hit.is_crit = data.get("crit", false)
	hit.knockback = data.get("kb", Vector2.ZERO)
	hit.attack_name = data.get("name", &"")
	hit.tags = data.get("tags", PackedStringArray())
	for key in ["launch", "hang", "stun", "bleed", "burn", "dot_time", "vulnerable", "slow", "shock"]:
		hit.set(key, data.get(key, 0.0))
	hit.slam = data.get("slam", false)
	hit.pull_to = data.get("pull_to", Vector3.INF)
	hit.mark = data.get("mark", &"")
	hit.consume_mark = data.get("consume_mark", &"")
	var source_path: String = data.get("source", "")
	if source_path != "":
		hit.source = context.get_node_or_null(NodePath(source_path))
	return hit
