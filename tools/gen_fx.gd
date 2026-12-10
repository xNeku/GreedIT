extends SceneTree
## Genera las escenas de efectos de combate (impactos, golpes al suelo, teletransporte, fogonazos, carga, estados).
## Como gen_ui_kit.py: no se editan a mano las partículas una a una, se cambia este script y se vuelve a ejecutar.
## Las escenas que salen se pueden abrir y retocar en el editor igual (pero se pisan al regenerar).
##
## Uso:   godot --headless --path . -s tools/gen_fx.gd [-- --restyle]
##        --restyle: además cambia lo que se ve de los proyectiles, las zonas y el rayo láser (una vez basta).

const ADD := preload("res://src/combat/fx/shaders/fx_sprite_add.gdshader")
const MIX := preload("res://src/combat/fx/shaders/fx_sprite_mix.gdshader")
const STREAK := preload("res://src/combat/fx/shaders/fx_streak.gdshader")
const STREAK_TOP := preload("res://src/combat/fx/shaders/fx_streak_top.gdshader")
const TOP := preload("res://src/combat/fx/shaders/fx_sprite_top.gdshader")
const FIRE := preload("res://src/combat/fx/shaders/fx_fire.gdshader")
const CRACK := preload("res://src/combat/fx/shaders/fx_crack.gdshader")
const TRAIL := preload("res://src/combat/fx/shaders/fx_trail.gdshader")
const GHOST := preload("res://src/combat/fx/shaders/fx_ghost.gdshader")
const BURST := preload("res://src/combat/fx/burst_fx.gd")
const STATUS := preload("res://src/combat/combat_status_3d.gd")

const DIR := "res://src/combat/fx/impacts/"

enum Shape { GLOW, STAR, RING, SMOKE, DROP, SHARD, RUNE, SLASH, CROSS }

const WHITE_HOT := Color(1, 1, 0.92)
const GOLD := Color(1.0, 0.78, 0.25)
const EMBER := Color(1.0, 0.5, 0.15)
const DUST := Color(0.56, 0.48, 0.38)


func _init() -> void:
	_save_materials()
	_hit_spark()
	_hit_crit()
	_hit_kill()
	_launch_burst()
	_slam()
	_teleport_burst()
	_block_spark()
	_muzzle_flash()
	_charge_full()
	_charge_glow()
	_status()
	if "--restyle" in OS.get_cmdline_user_args():
		_projectiles() # cambia escenas que no son solo de efectos: solo si se pide
		_zones()
		_laser_beam()
	print("gen_fx: listo")
	quit()


# --- Piezas -----------------------------------------------------------------------------

func sprite(shader: Shader, shape: int, params := {}) -> ShaderMaterial:
	var mat := ShaderMaterial.new()
	mat.shader = shader
	mat.set_shader_parameter(&"shape", shape)
	for k: String in params:
		mat.set_shader_parameter(StringName(k), params[k])
	return mat


func streak(width: float, params := {}, top := false) -> ShaderMaterial:
	var mat := ShaderMaterial.new()
	mat.shader = STREAK_TOP if top else STREAK
	mat.set_shader_parameter(&"width", width)
	for k: String in params:
		mat.set_shader_parameter(StringName(k), params[k])
	return mat


func quad(mat: Material, size := 1.0, flat := false) -> QuadMesh:
	var q := QuadMesh.new()
	q.size = Vector2(size, size)
	if flat:
		q.orientation = PlaneMesh.FACE_Y
	q.material = mat
	return q


func curve(points: Array, max_value := 1.0) -> Curve:
	var c := Curve.new()
	c.max_value = max_value
	for p: Vector2 in points:
		c.add_point(p)
	return c


func ramp(stops: Array) -> Gradient:
	var g := Gradient.new()
	g.offsets = PackedFloat32Array()
	g.colors = PackedColorArray()
	for s: Array in stops:
		g.add_point(s[0], s[1])
	return g


## Partículas de un disparo. `o` = propiedades de CPUParticles3D; además "curve" (escala en la vida), "ramp"
## (color en la vida) y "fade" (atajo: mismo color que se apaga).
func particles(node_name: String, mesh: Mesh, o: Dictionary) -> CPUParticles3D:
	var p := CPUParticles3D.new()
	p.name = node_name
	p.mesh = mesh
	p.one_shot = true
	p.explosiveness = 1.0
	p.local_coords = false
	p.emitting = false
	p.gravity = Vector3.ZERO
	for k: String in o:
		match k:
			"curve":
				p.scale_amount_curve = o[k]
			"ramp":
				p.color_ramp = o[k]
			"fade":
				var c: Color = o[k]
				p.color_ramp = ramp([[0.0, c], [0.6, c], [1.0, Color(c, 0.0)]])
			_:
				p.set(k, o[k])
	return p


func burst_root(root_name: String, lifetime: float) -> Node3D:
	var root := Node3D.new()
	root.name = root_name
	root.set_script(BURST)
	root.set(&"lifetime", lifetime)
	return root


func save(root: Node, file: String) -> void:
	_own(root, root)
	var packed := PackedScene.new()
	packed.pack(root)
	var err := ResourceSaver.save(packed, DIR + file)
	print("  ", file, " -> ", error_string(err))
	root.free()


func _own(node: Node, root: Node) -> void:
	for child in node.get_children():
		child.owner = root
		_own(child, root)


func flash(color: Color, size: float, life: float, rays := 4, angle := 0.0, top := false) -> CPUParticles3D:
	return particles("Flash", quad(sprite(TOP if top else MIX, Shape.STAR, {"rays": rays, "hot": 0.5})), {
		"amount": 1, "lifetime": life, "scale_amount_min": size, "scale_amount_max": size,
		"curve": curve([Vector2(0, 1), Vector2(0.4, 0.8), Vector2(1, 0.2)]),
		"fade": color, "angle_min": angle, "angle_max": angle,
	})


func ring(color: Color, size: float, life: float, thickness := 0.3, flat := false, top := false) -> CPUParticles3D:
	var mat := sprite(TOP if top else MIX, Shape.RING, {"thickness": thickness, "billboard": not flat, "hot": 0.75})
	return particles("Ring", quad(mat, 1.0, flat), {
		"amount": 1, "lifetime": life, "scale_amount_min": size, "scale_amount_max": size,
		"curve": curve([Vector2(0, 0.2), Vector2(0.35, 0.8), Vector2(1, 1)]), "fade": color,
	})


func sparks(count: int, color: Color, speed: Vector2, life: float, spread := 50.0, length := 0.55,
		width := 0.06, top := false) -> CPUParticles3D:
	return particles("Sparks", quad(streak(width, {}, top)), {
		"amount": count, "lifetime": life, "direction": Vector3(0, 0, -1), "spread": spread,
		"initial_velocity_min": speed.x, "initial_velocity_max": speed.y, "damping_min": 10.0, "damping_max": 22.0,
		"gravity": Vector3(0, -9, 0), "particle_flag_align_y": true,
		"scale_amount_min": length * 0.6, "scale_amount_max": length,
		"curve": curve([Vector2(0, 1), Vector2(1, 0.15)]),
		"ramp": ramp([[0.0, WHITE_HOT], [0.25, color], [0.8, color.darkened(0.3)], [1.0, Color(color, 0)]]),
		"randomness": 0.3,
	})


func smoke(count: int, color: Color, size: Vector2, life: float) -> CPUParticles3D:
	return particles("Smoke", quad(sprite(MIX, Shape.SMOKE, {"hot": 9.0, "bands": 2.0})), {
		"amount": count, "lifetime": life, "emission_shape": CPUParticles3D.EMISSION_SHAPE_SPHERE,
		"emission_sphere_radius": 0.35, "direction": Vector3(0, 1, 0), "spread": 180.0, "flatness": 0.6,
		"initial_velocity_min": 1.0, "initial_velocity_max": 3.0, "damping_min": 3.0, "damping_max": 6.0,
		"gravity": Vector3(0, 0.8, 0), "scale_amount_min": size.x, "scale_amount_max": size.y,
		"curve": curve([Vector2(0, 0.5), Vector2(0.3, 1), Vector2(1, 1.15)], 2.0),
		"ramp": ramp([[0.0, color.lightened(0.15)], [0.5, color], [1.0, Color(color, 0.0)]]),
		"angle_min": 0.0, "angle_max": 360.0, "randomness": 0.4,
	})


# --- Materiales sueltos (los usan nodos de otras escenas) --------------------------------

func _save_materials() -> void:
	var trail := ShaderMaterial.new()
	trail.shader = TRAIL
	ResourceSaver.save(trail, "res://src/combat/fx/weapon_trail_material.tres")
	var ghost := ShaderMaterial.new()
	ghost.shader = GHOST
	ResourceSaver.save(ghost, "res://src/combat/fx/ghost_material.tres")


# --- Impactos -------------------------------------------------------------------------------

func _hit_spark() -> void:
	var root := burst_root("HitSpark", 0.5)
	root.add_child(flash(Color(1, 0.86, 0.45), 1.7, 0.13, 4, 45.0, true))
	root.add_child(sparks(12, GOLD, Vector2(7, 13), 0.28, 55.0, 0.8, 0.08, true))
	root.add_child(ring(Color(1, 0.9, 0.6), 1.9, 0.16, 0.3, false, true))
	save(root, "hit_spark.tscn")


func _hit_crit() -> void:
	var root := burst_root("HitCrit", 0.8)
	root.add_child(flash(Color(1, 0.8, 0.3), 3.4, 0.17, 4, 0.0, true))
	var cross := flash(Color(1, 0.95, 0.7), 2.2, 0.13, 4, 45.0, true)
	cross.name = "Flash2"
	root.add_child(cross)
	root.add_child(sparks(24, GOLD, Vector2(9, 18), 0.34, 65.0, 1.0, 0.1, true))
	root.add_child(ring(Color(1, 0.75, 0.3), 3.4, 0.22, 0.22, false, true))
	var shards := particles("Shards", quad(sprite(TOP, Shape.SHARD, {"hot": 0.7})), {
		"amount": 8, "lifetime": 0.5, "direction": Vector3(0, 0.6, -1), "spread": 70.0,
		"initial_velocity_min": 4.0, "initial_velocity_max": 9.0, "gravity": Vector3(0, -18, 0),
		"scale_amount_min": 0.22, "scale_amount_max": 0.36, "angle_min": 0.0, "angle_max": 360.0,
		"angular_velocity_min": -720.0, "angular_velocity_max": 720.0, "fade": GOLD,
	})
	root.add_child(shards)
	save(root, "hit_crit.tscn")


func _hit_kill() -> void:
	var root := burst_root("HitKill", 1.3)
	root.add_child(flash(Color(1, 0.95, 0.8), 3.8, 0.18, 6, 0.0, true))
	root.add_child(ring(Color(1, 0.9, 0.7), 4.2, 0.3, 0.18, false, true))
	var puff := smoke(9, Color(0.24, 0.2, 0.26), Vector2(0.9, 1.5), 0.9)
	root.add_child(puff)
	var wisps := particles("Wisps", quad(sprite(MIX, Shape.GLOW, {"hot": 0.55})), {
		"amount": 10, "lifetime": 1.1, "emission_shape": CPUParticles3D.EMISSION_SHAPE_SPHERE,
		"emission_sphere_radius": 0.5, "direction": Vector3(0, 1, 0), "spread": 25.0,
		"initial_velocity_min": 1.5, "initial_velocity_max": 4.0, "damping_min": 1.0, "damping_max": 2.0,
		"gravity": Vector3(0, 1.5, 0), "scale_amount_min": 0.12, "scale_amount_max": 0.24,
		"curve": curve([Vector2(0, 1), Vector2(1, 0.3)]), "fade": Color(0.7, 0.95, 1.0),
		"tangential_accel_min": -3.0, "tangential_accel_max": 3.0,
	})
	root.add_child(wisps)
	root.add_child(sparks(16, Color(1, 0.85, 0.6), Vector2(6, 13), 0.35, 180.0, 0.7))
	save(root, "hit_kill.tscn")


func _launch_burst() -> void:
	var root := burst_root("LaunchBurst", 0.8)
	root.add_child(ring(Color(1, 0.95, 0.85), 2.4, 0.22, 0.25, true))
	var up := sparks(8, Color(1, 0.95, 0.8), Vector2(8, 14), 0.22, 18.0, 0.9)
	up.direction = Vector3(0, 1, 0)
	up.gravity = Vector3.ZERO
	root.add_child(up)
	var dust := smoke(8, DUST, Vector2(0.6, 1.0), 0.6)
	dust.flatness = 1.0
	dust.direction = Vector3(1, 0, 0)
	dust.initial_velocity_min = 3.0
	dust.initial_velocity_max = 5.0
	root.add_child(dust)
	save(root, "launch_burst.tscn")


## Golpe al suelo: onda, polvo, piedras, grieta y destello. Su tamaño lo da `power` (radio del área / 2).
func _slam() -> void:
	var root := burst_root("Slam", 1.6)
	root.add_child(flash(Color(1, 0.85, 0.5), 2.2, 0.1, 4, 45.0))
	var fast := ring(Color(1, 0.97, 0.88), 5.0, 0.22, 0.12, true)
	fast.name = "Wave"
	root.add_child(fast)
	var slow := ring(Color(1, 0.7, 0.35), 3.6, 0.4, 0.35, true)
	slow.name = "Wave2"
	root.add_child(slow)
	var dust := smoke(16, DUST, Vector2(0.8, 1.3), 0.8)
	dust.emission_sphere_radius = 0.6
	dust.flatness = 1.0
	dust.direction = Vector3(1, 0, 0)
	dust.radial_accel_min = 18.0
	dust.radial_accel_max = 30.0
	dust.damping_min = 8.0
	dust.damping_max = 12.0
	root.add_child(dust)
	var debris := particles("Debris", quad(sprite(MIX, Shape.SHARD, {"hot": 0.85, "bands": 2.0})), {
		"amount": 12, "lifetime": 0.75, "emission_shape": CPUParticles3D.EMISSION_SHAPE_SPHERE,
		"emission_sphere_radius": 0.7, "direction": Vector3(0, 1, 0), "spread": 40.0,
		"initial_velocity_min": 5.0, "initial_velocity_max": 10.0, "gravity": Vector3(0, -26, 0),
		"scale_amount_min": 0.12, "scale_amount_max": 0.26, "angle_min": 0.0, "angle_max": 360.0,
		"angular_velocity_min": -540.0, "angular_velocity_max": 540.0,
		"ramp": ramp([[0.0, Color(0.42, 0.34, 0.28)], [0.85, Color(0.32, 0.26, 0.22)], [1.0, Color(0.3, 0.24, 0.2, 0)]]),
	})
	root.add_child(debris)
	var crack_mat := ShaderMaterial.new()
	crack_mat.shader = CRACK
	crack_mat.resource_local_to_scene = true
	crack_mat.set_shader_parameter(&"glow", 0.35)
	crack_mat.set_shader_parameter(&"seed", 0.37)
	var crack := MeshInstance3D.new()
	crack.name = "Crack"
	crack.mesh = quad(null, 3.2, true)
	crack.material_override = crack_mat
	crack.position = Vector3(0, 0.03, 0)
	crack.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	root.add_child(crack)
	var anim := Animation.new()
	anim.length = 1.5
	var track := anim.add_track(Animation.TYPE_VALUE)
	anim.track_set_path(track, ^"Crack:material_override:shader_parameter/life")
	anim.track_insert_key(track, 0.0, 0.0)
	anim.track_insert_key(track, 0.5, 0.25)
	anim.track_insert_key(track, 1.5, 1.0)
	var lib := AnimationLibrary.new()
	lib.add_animation(&"play", anim)
	var player := AnimationPlayer.new()
	player.name = "AnimationPlayer"
	player.add_animation_library(&"", lib)
	root.add_child(player)
	save(root, "slam.tscn")


func _teleport_burst() -> void:
	var root := burst_root("TeleportBurst", 0.6)
	var violet := Color(0.62, 0.5, 1.0)
	root.add_child(flash(Color(0.75, 0.7, 1.0), 1.8, 0.12, 4, 0.0))
	root.add_child(ring(violet, 2.4, 0.22, 0.2))
	var up := sparks(12, violet, Vector2(4, 10), 0.3, 25.0, 0.9, 0.05)
	up.direction = Vector3(0, 1, 0)
	up.gravity = Vector3.ZERO
	up.emission_shape = CPUParticles3D.EMISSION_SHAPE_SPHERE
	up.emission_sphere_radius = 0.5
	root.add_child(up)
	var glints := particles("Glints", quad(sprite(MIX, Shape.CROSS, {"hot": 0.6})), {
		"amount": 8, "lifetime": 0.45, "emission_shape": CPUParticles3D.EMISSION_SHAPE_SPHERE,
		"emission_sphere_radius": 0.9, "scale_amount_min": 0.25, "scale_amount_max": 0.45,
		"curve": curve([Vector2(0, 0.2), Vector2(0.3, 1), Vector2(1, 0)]), "fade": Color(0.85, 0.85, 1.0),
		"explosiveness": 0.6,
	})
	root.add_child(glints)
	save(root, "teleport_burst.tscn")


func _block_spark() -> void:
	var root := burst_root("BlockSpark", 0.45)
	var steel := Color(0.6, 0.85, 1.0)
	root.add_child(flash(Color(0.8, 0.92, 1.0), 2.0, 0.12, 4, 0.0, true))
	root.add_child(sparks(16, steel, Vector2(7, 14), 0.28, 75.0, 0.7, 0.07, true))
	root.add_child(ring(steel, 2.2, 0.16, 0.25, false, true))
	save(root, "block_spark.tscn")


## Fogonazo de las armas de proyectil (sale hacia -Z).
func _muzzle_flash() -> void:
	var root := burst_root("MuzzleFlash", 0.5)
	root.add_child(flash(Color(1, 0.85, 0.45), 0.9, 0.06, 4, 45.0))
	root.add_child(sparks(5, GOLD, Vector2(9, 15), 0.1, 14.0, 0.5, 0.05))
	var puff := smoke(3, Color(0.5, 0.48, 0.46), Vector2(0.3, 0.5), 0.4)
	puff.direction = Vector3(0, 0.3, -1)
	puff.spread = 20.0
	puff.emission_sphere_radius = 0.1
	root.add_child(puff)
	save(root, "muzzle_flash.tscn")


## Destello al tener la carga completa.
func _charge_full() -> void:
	var root := burst_root("ChargeFull", 0.5)
	root.add_child(flash(Color(1, 0.95, 0.7), 2.0, 0.12, 4, 0.0))
	root.add_child(ring(Color(1, 0.9, 0.5), 2.6, 0.2, 0.15))
	var glints := particles("Glints", quad(sprite(MIX, Shape.CROSS, {"hot": 0.6})), {
		"amount": 6, "lifetime": 0.35, "emission_shape": CPUParticles3D.EMISSION_SHAPE_SPHERE_SURFACE,
		"emission_sphere_radius": 0.8, "scale_amount_min": 0.3, "scale_amount_max": 0.5,
		"curve": curve([Vector2(0, 1), Vector2(1, 0)]), "fade": WHITE_HOT,
	})
	root.add_child(glints)
	save(root, "charge_full.tscn")


## Mientras se carga: chispas que se juntan hacia el personaje (no es de un disparo: lo enciende el combate).
func _charge_glow() -> void:
	var root := Node3D.new()
	root.name = "ChargeGlow"
	var gather := particles("Gather", quad(streak(0.05)), {
		"one_shot": false, "explosiveness": 0.0, "amount": 14, "lifetime": 0.32,
		"emission_shape": CPUParticles3D.EMISSION_SHAPE_SPHERE_SURFACE, "emission_sphere_radius": 1.4,
		"radial_accel_min": -60.0, "radial_accel_max": -40.0, "particle_flag_align_y": true,
		"scale_amount_min": 0.3, "scale_amount_max": 0.5, "curve": curve([Vector2(0, 0.3), Vector2(1, 1)]),
		"ramp": ramp([[0.0, Color(1, 0.8, 0.35, 0)], [0.3, Color(1, 0.8, 0.35)], [1.0, WHITE_HOT]]),
	})
	gather.position = Vector3(0, 1.0, 0)
	root.add_child(gather)
	var embers := particles("Embers", quad(sprite(MIX, Shape.GLOW, {"hot": 0.5})), {
		"one_shot": false, "explosiveness": 0.0, "amount": 8, "lifetime": 0.6,
		"emission_shape": CPUParticles3D.EMISSION_SHAPE_RING, "emission_ring_axis": Vector3(0, 1, 0),
		"emission_ring_radius": 0.6, "emission_ring_inner_radius": 0.4, "emission_ring_height": 0.0,
		"direction": Vector3(0, 1, 0), "spread": 10.0, "initial_velocity_min": 1.5, "initial_velocity_max": 3.0,
		"scale_amount_min": 0.08, "scale_amount_max": 0.14, "fade": GOLD,
	})
	embers.position = Vector3(0, 0.1, 0)
	root.add_child(embers)
	save(root, "charge_glow.tscn")


# --- Estados (combat_status.tscn) --------------------------------------------------------------
## El nodo va encima de la cabeza; el cuerpo queda ~1,5 m por debajo.

func looping(p: CPUParticles3D) -> CPUParticles3D:
	p.one_shot = false
	p.explosiveness = 0.0
	return p


func _status() -> void:
	var root := Node3D.new()
	root.name = "Status"
	root.set_script(STATUS)
	# aturdido: tres estrellas que giran alrededor de la cabeza
	var stun := Node3D.new()
	stun.name = "Stun"
	stun.position = Vector3(0, -0.35, 0)
	stun.visible = false
	root.add_child(stun)
	for i in 3:
		var star := MeshInstance3D.new()
		star.name = "Star%d" % i
		star.mesh = quad(sprite(MIX, Shape.STAR, {"particles": false, "rays": 4, "hot": 0.55,
			"tint": Color(1, 0.88, 0.3)}), 0.42)
		var ang := TAU * i / 3.0
		star.position = Vector3(cos(ang) * 0.45, 0, sin(ang) * 0.45)
		star.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		stun.add_child(star)
	# quemándose: llamas por el cuerpo
	var burn := looping(particles("Burn", quad(_fire_mat()), {
		"amount": 16, "lifetime": 0.55, "emission_shape": CPUParticles3D.EMISSION_SHAPE_BOX,
		"emission_box_extents": Vector3(0.3, 0.65, 0.3), "direction": Vector3(0, 1, 0), "spread": 10.0,
		"initial_velocity_min": 1.0, "initial_velocity_max": 2.2, "scale_amount_min": 0.4, "scale_amount_max": 0.7,
		"curve": curve([Vector2(0, 0.6), Vector2(0.3, 1), Vector2(1, 0.5)]),
		"ramp": ramp([[0.0, Color.WHITE], [0.8, Color.WHITE], [1.0, Color(1, 1, 1, 0)]]),
	}))
	burn.position = Vector3(0, -1.55, 0)
	root.add_child(burn)
	# sangrando: gotas que caen
	var bleed := looping(particles("Bleed", quad(sprite(MIX, Shape.DROP, {"hot": 0.8, "hot_color": Color(1, 0.45, 0.45)})), {
		"amount": 7, "lifetime": 0.7, "emission_shape": CPUParticles3D.EMISSION_SHAPE_BOX,
		"emission_box_extents": Vector3(0.28, 0.5, 0.28), "direction": Vector3(0, 1, 0), "spread": 60.0,
		"initial_velocity_min": 0.5, "initial_velocity_max": 1.5, "gravity": Vector3(0, -12, 0),
		"scale_amount_min": 0.13, "scale_amount_max": 0.2, "fade": Color(0.78, 0.06, 0.1),
	}))
	bleed.position = Vector3(0, -1.3, 0)
	root.add_child(bleed)
	# lento: esquirlas de hielo que caen despacio girando
	var slow := looping(particles("Slow", quad(sprite(MIX, Shape.SHARD, {"hot": 0.75, "hot_color": Color(0.9, 1, 1)})), {
		"amount": 9, "lifetime": 1.0, "emission_shape": CPUParticles3D.EMISSION_SHAPE_BOX,
		"emission_box_extents": Vector3(0.45, 0.7, 0.45), "gravity": Vector3(0, -1.6, 0),
		"scale_amount_min": 0.14, "scale_amount_max": 0.24, "angle_min": 0.0, "angle_max": 360.0,
		"angular_velocity_min": -180.0, "angular_velocity_max": 180.0,
		"curve": curve([Vector2(0, 0), Vector2(0.2, 1), Vector2(1, 0.4)]), "fade": Color(0.45, 0.75, 1.0),
	}))
	slow.position = Vector3(0, -1.4, 0)
	root.add_child(slow)
	# vulnerable: trozos morados que se desprenden (armadura rota)
	var vuln := looping(particles("Vulnerable", quad(sprite(MIX, Shape.SHARD, {"hot": 0.8, "hot_color": Color(1, 0.85, 1)})), {
		"amount": 6, "lifetime": 0.8, "emission_shape": CPUParticles3D.EMISSION_SHAPE_RING,
		"emission_ring_axis": Vector3(0, 1, 0), "emission_ring_radius": 0.45, "emission_ring_inner_radius": 0.35,
		"emission_ring_height": 0.8, "direction": Vector3(0, 1, 0), "spread": 40.0,
		"initial_velocity_min": 1.5, "initial_velocity_max": 2.5, "gravity": Vector3(0, -6, 0),
		"radial_accel_min": 2.0, "radial_accel_max": 4.0, "scale_amount_min": 0.15, "scale_amount_max": 0.22,
		"angle_min": 0.0, "angle_max": 360.0, "fade": Color(0.75, 0.35, 1.0),
	}))
	vuln.position = Vector3(0, -1.2, 0)
	root.add_child(vuln)
	# marcado: runa dorada que gira encima de la cabeza
	var mark := MeshInstance3D.new()
	mark.name = "Mark"
	mark.mesh = quad(sprite(MIX, Shape.RUNE, {"particles": false, "hot": 0.85, "thickness": 0.2,
		"spin_speed": 1.6, "hot_color": Color(1, 1, 0.8), "tint": Color(1, 0.78, 0.22)}), 0.8)
	mark.position = Vector3(0, 0.15, 0)
	mark.visible = false
	mark.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	root.add_child(mark)
	_own(root, root)
	var packed := PackedScene.new()
	packed.pack(root)
	print("  combat_status.tscn -> ", error_string(ResourceSaver.save(packed, "res://src/combat/combat_status.tscn")))
	root.free()


func _fire_mat() -> ShaderMaterial:
	var mat := ShaderMaterial.new()
	mat.shader = FIRE
	return mat


# --- Proyectiles y zonas: se cambia solo lo que se ve de sus escenas (el resto se queda) --------------------

func mesh_sprite(node_name: String, shape: int, color: Color, size: float, params := {}, flat := false) -> MeshInstance3D:
	var p := {"particles": false, "tint": color, "billboard": not flat}
	p.merge(params, true)
	var m := MeshInstance3D.new()
	m.name = node_name
	m.mesh = quad(sprite(MIX, shape, p), size, flat)
	m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return m


## Estela recta detrás de un proyectil (que vuela hacia su -Z): la cabeza en el centro y la cola detrás.
func tracer(color: Color, length: float, width: float, params := {}) -> MeshInstance3D:
	var p := {"tint": color}
	p.merge(params, true)
	var m := MeshInstance3D.new()
	m.name = "Tracer"
	m.mesh = quad(streak(width, p))
	m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	m.transform = Transform3D(Basis(Vector3.RIGHT, -PI / 2).scaled(Vector3(1, length, 1)), Vector3(0, 0, length * 0.5))
	return m


func spark_trail(color: Color, amount := 10, size := 0.18, shape := Shape.CROSS) -> CPUParticles3D:
	var p := particles("Sparkles", quad(sprite(MIX, shape, {"hot": 0.6})), {
		"one_shot": false, "explosiveness": 0.0, "amount": amount, "lifetime": 0.3,
		"emission_shape": CPUParticles3D.EMISSION_SHAPE_SPHERE, "emission_sphere_radius": 0.12,
		"direction": Vector3(0, 1, 0), "spread": 180.0, "initial_velocity_min": 0.3, "initial_velocity_max": 1.0,
		"scale_amount_min": size * 0.6, "scale_amount_max": size, "curve": curve([Vector2(0, 1), Vector2(1, 0)]),
		"fade": color,
	})
	p.emitting = true
	return p


func restyle(path: String, drop: Array[String], add: Array[Node]) -> void:
	var packed := load(path) as PackedScene
	var root := packed.instantiate(PackedScene.GEN_EDIT_STATE_INSTANCE)
	for n in drop:
		var node := root.get_node_or_null(n)
		if node:
			root.remove_child(node)
			node.free()
	for node in add:
		var old := root.get_node_or_null(NodePath(node.name))
		if old:
			root.remove_child(old)
			old.free()
		root.add_child(node)
		node.owner = root
		_own(node, root)
	var out := PackedScene.new()
	out.pack(root)
	print("  ", path.get_file(), " -> ", error_string(ResourceSaver.save(out, path)))
	root.free()


func _projectiles() -> void:
	var P := "res://src/combat/projectiles/"
	var gold := Color(1, 0.8, 0.3)
	var cyan := Color(0.3, 0.9, 1.0)
	restyle(P + "bullet.tscn", ["Core", "Trail"], [
		mesh_sprite("Core", Shape.GLOW, gold, 0.28, {"hot": 0.45}), tracer(gold, 1.6, 0.07, {"hot_head": 0.3})])
	restyle(P + "piercing_bullet.tscn", ["Core", "Trail"], [
		mesh_sprite("Core", Shape.STAR, Color(0.7, 0.9, 1), 0.6, {"hot": 0.45, "rays": 4}),
		tracer(Color(0.6, 0.85, 1), 2.6, 0.12, {"hot_head": 0.25, "core": 0.3})])
	var sticky := mesh_sprite("Core", Shape.GLOW, Color(1, 0.25, 0.2), 0.42, {"hot": 0.4})
	restyle(P + "sticky_bullet.tscn", ["Core", "Trail"], [sticky, tracer(Color(1, 0.3, 0.2), 0.9, 0.09),
		spark_trail(Color(1, 0.35, 0.2), 8, 0.16)])
	restyle(P + "laser_bolt.tscn", ["Core", "Trail"], [
		mesh_sprite("Core", Shape.GLOW, cyan, 0.5, {"hot": 0.5}),
		tracer(cyan, 2.0, 0.16, {"hot_head": 0.2, "core": 0.35})])
	var ring_spin := mesh_sprite("Ring", Shape.RUNE, cyan, 1.0, {"hot": 0.8, "thickness": 0.16, "spin_speed": 6.0})
	restyle(P + "laser_orb.tscn", ["Core", "Trail"], [
		mesh_sprite("Core", Shape.GLOW, cyan, 0.75, {"hot": 0.45}), ring_spin, spark_trail(cyan, 14, 0.22)])
	var flames := particles("Fire", quad(_fire_mat()), {
		"one_shot": false, "explosiveness": 0.0, "amount": 12, "lifetime": 0.32,
		"emission_shape": CPUParticles3D.EMISSION_SHAPE_SPHERE, "emission_sphere_radius": 0.2,
		"direction": Vector3(0, 1, 0), "spread": 30.0, "initial_velocity_min": 0.5, "initial_velocity_max": 1.5,
		"scale_amount_min": 0.6, "scale_amount_max": 1.0, "curve": curve([Vector2(0, 0.4), Vector2(0.4, 1), Vector2(1, 1.3)], 2.0),
		"ramp": ramp([[0.0, Color.WHITE], [0.8, Color.WHITE], [1.0, Color(1, 1, 1, 0)]]),
	})
	flames.emitting = true
	restyle(P + "flame.tscn", ["Core", "Trail"], [flames])
	restyle(P + "bolt.tscn", ["Trail"], [tracer(Color(0.85, 1, 0.8), 1.3, 0.05)])
	restyle(P + "heavy_arrow.tscn", ["Trail"], [tracer(Color(0.6, 1, 0.5), 2.4, 0.12, {"core": 0.25}),
		mesh_sprite("Glow", Shape.STAR, Color(0.6, 1, 0.5), 0.8, {"hot": 0.5, "rays": 4}),
		spark_trail(Color(0.6, 1, 0.5), 10, 0.2)])
	restyle(P + "thrown_sword.tscn", [], [spark_trail(Color(0.45, 0.8, 1), 14, 0.24),
		mesh_sprite("Glow", Shape.RING, Color(0.45, 0.8, 1), 1.5, {"hot": 0.85, "thickness": 0.12})])
	restyle(P + "thrown_dagger.tscn", [], [spark_trail(Color(1, 0.85, 0.5), 8, 0.16)])
	restyle(P + "marking_dagger.tscn", [], [spark_trail(Color(0.8, 0.45, 1), 12, 0.2),
		tracer(Color(0.8, 0.45, 1), 1.2, 0.06)])


func _zones() -> void:
	var Z := "res://src/combat/zones/"
	for z: Array in [["zone_mark", Color(0.4, 0.75, 1), 0.6], ["meditation", Color(1, 0.8, 0.3), 0.5],
			["arrow_rain", Color(1, 0.45, 0.3), 0.3]]:
		var path: String = Z + z[0] + ".tscn"
		var probe := (load(path) as PackedScene).instantiate()
		var ring := probe.get_node("Ring") as MeshInstance3D
		var size := maxf(ring.get_aabb().size.x, ring.get_aabb().size.z) * ring.scale.x
		var y := ring.position.y
		probe.free()
		var rune := mesh_sprite("Ring", Shape.RUNE, z[1], size, {"hot": 0.9, "thickness": 0.12, "spin_speed": z[2]}, true)
		rune.position.y = maxf(y, 0.04)
		var add: Array[Node] = [rune]
		if z[0] == "meditation":
			var motes := particles("Motes", quad(sprite(MIX, Shape.CROSS, {"hot": 0.6})), {
				"one_shot": false, "explosiveness": 0.0, "amount": 16, "lifetime": 1.2,
				"emission_shape": CPUParticles3D.EMISSION_SHAPE_RING, "emission_ring_axis": Vector3(0, 1, 0),
				"emission_ring_radius": size * 0.45, "emission_ring_inner_radius": size * 0.1, "emission_ring_height": 0.0,
				"direction": Vector3(0, 1, 0), "spread": 5.0, "initial_velocity_min": 1.0, "initial_velocity_max": 2.0,
				"scale_amount_min": 0.15, "scale_amount_max": 0.25, "curve": curve([Vector2(0, 0), Vector2(0.3, 1), Vector2(1, 0)]),
				"fade": Color(1, 0.85, 0.4),
			})
			motes.emitting = true
			add.append(motes)
		restyle(path, [], add)


func _laser_beam() -> void:
	var path := "res://src/combat/fx/laser_beam.tscn"
	var root := (load(path) as PackedScene).instantiate(PackedScene.GEN_EDIT_STATE_INSTANCE)
	var beam := root.get_node("Beam") as MeshInstance3D
	beam.mesh = null
	for child in beam.get_children():
		beam.remove_child(child)
		child.free()
	var ray := MeshInstance3D.new()
	ray.name = "Ray"
	ray.mesh = quad(streak(0.32, {"tint": Color(0.3, 0.9, 1), "fade_along": 0.0, "core": 0.35, "flicker": 0.3, "hot_head": 0.0}))
	ray.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	ray.transform = Transform3D(Basis(Vector3.RIGHT, PI / 2).scaled(Vector3(1, 14, 1)), Vector3.ZERO)
	beam.add_child(ray)
	ray.owner = root
	var flash_node := flash(Color(0.5, 0.95, 1), 1.4, 0.12, 4, 45.0)
	flash_node.position = Vector3(0, 1.2, 0.4)
	root.add_child(flash_node)
	flash_node.owner = root
	var out := PackedScene.new()
	out.pack(root)
	print("  laser_beam.tscn -> ", error_string(ResourceSaver.save(out, path)))
	root.free()
