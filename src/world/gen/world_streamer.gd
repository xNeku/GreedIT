class_name WorldStreamer
extends Node3D
## El mundo generado, cargado por trozos alrededor de los jugadores (el aspecto del laboratorio de suelos):
##   - suelo pixel art por capas (ground.gdshader) con las versiones de cada bioma mezcladas como subzonas
##   - caminos dibujados en el suelo (los del mapa grande, suavizados)
##   - cordilleras de picos cubiertos del mismo suelo, que no se pueden cruzar (pared invisible en la colisión)
##   - árboles y cactus por código (TreeBuilder) y matas de hierba, en MultiMesh: pocas llamadas de dibujo
##   - decoración hecha a mano de cada bioma (DecorationData; ahora ninguna)
## El mapa grande (WorldMap) sale de la semilla, así que todos los peers ven lo mismo sin mandarlo por red. Se guarda
## en disco (user://worlds) para no recalcularlo cada vez.
## Lo pesado de cada trozo se calcula en otro hilo (sin tirones al andar). Las reglas y los colores se editan en los
## recursos (WorldSettings, BiomeData, GroundVariant, TreeData), no aquí.

signal map_ready(map: WorldMap)

const MAX_VARIANTS := 24

@export var settings: WorldSettings
@export var world_seed := 1234
## Lado de cada trozo (m).
@export var chunk_size := 32
## Trozos alrededor de cada jugador que se mantienen cargados.
@export var view_radius := 3
## Trozos que se calculan a la vez en otros hilos.
@export var parallel_chunks := 2
## Guardar el mapa grande en disco para no recalcularlo.
@export var cache_to_disk := true
@export_group("Suelo")
@export var ground_shader: Shader
@export var tree_shader: Shader
@export var tuft_shader: Shader
## Los dibujos de los árboles (corteza, hojas, agujas, cactus) de tools/gen_ground.py.
@export var tree_patterns: Texture2D
## Las tres matas de hierba de tools/gen_ground.py.
@export var tuft_patterns: Texture2D
## Texels del suelo por metro (24 = más o menos un píxel de pantalla).
@export var texel_density := 24.0
## Formas distintas de cada tipo de árbol.
@export var tree_variants := 5
@export_group("Luz del suelo, árboles y matas")
## Calibración con el laboratorio de suelos, que tenía más luz que el juego: multiplica toda la luz que reciben.
@export var light_gain := 1.0
## Y además la del sol/la luna (el contraste entre sol y sombra del laboratorio).
@export var sun_gain := 2.0
## Lo mismo para árboles y cactus (en el laboratorio se veían más claros que el suelo).
@export var tree_light_gain := 1.8
@export_group("Caminos")
## Cuánto serpentean los caminos (m).
@export var road_wiggle := 4.0
@export_group("Montañas")
## Desde cuánta montaña (0..1) hay pared invisible: no se suben.
@export_range(0.0, 1.0, 0.01) var wall_from := 0.55
## Alto de esa pared (m, solo colisión).
@export var wall_height := 30.0

var map: WorldMap

var _chunks := {} # Vector2i -> Node3D (null mientras se calcula en otro hilo)
var _jobs := {} # task id -> Vector2i
var _results := {} # Vector2i -> Dictionary (calculado, falta montarlo)
var _mutex := Mutex.new()

var _detail: FastNoiseLite
var _warp: FastNoiseLite
var _ridge: FastNoiseLite
var _zones: FastNoiseLite
var _patch_1: FastNoiseLite
var _patch_2: FastNoiseLite
var _tone: FastNoiseLite
var _clumps: FastNoiseLite

var _variants: Array[GroundVariant] = []
var _biome_variants: Array[PackedInt32Array] = [] # por bioma: índices en _variants
var _ground_material: ShaderMaterial
var _tree_material: ShaderMaterial
var _tuft_material: ShaderMaterial
var _tree_rows := {} # TreeData -> Vector2i(fila de la madera, fila del follaje)
var _tree_meshes := {} # TreeData -> Array[ArrayMesh]
var _tuft_mesh: QuadMesh
var _road_buckets := {} # Vector2i -> PackedVector2Array (pares de puntos: segmentos)
var _meshes := {} # PackedScene -> Array[[Mesh, Transform3D]]
var _shapes := {} # radio -> CylinderShape3D
# tala: cada árbol montado tiene un id fijo ("cx,cz,i": sale de la semilla, igual en todos los peers)
var _trees := {} # Vector2i -> Array[Dictionary] {id, td, pos, mm, index, xf, collider}
var _tree_by_id := {} # id -> Dictionary (el mismo de _trees)
var _felled := {} # id -> msec en que vuelve a salir
var _tree_hp := {} # id -> golpes que le quedan (solo el host)
var _regrow_check := 0.0


## Genera (o carga) el mapa y monta los trozos alrededor del inicio. Llamar antes de crear a los jugadores.
func prepare() -> void:
	add_to_group(&"land")
	map = _load_or_generate()
	_detail = _noise(world_seed + 101, 0.035, 3, FastNoiseLite.TYPE_SIMPLEX_SMOOTH)
	_warp = _noise(world_seed + 104, 0.02, 2, FastNoiseLite.TYPE_SIMPLEX_SMOOTH)
	_ridge = _noise(world_seed + 103, 1.0, 1, FastNoiseLite.TYPE_VALUE)
	_patch_1 = _noise(world_seed + 111, 1.0, 3, FastNoiseLite.TYPE_VALUE)
	_patch_2 = _noise(world_seed + 121, 1.0, 3, FastNoiseLite.TYPE_VALUE)
	_tone = _noise(world_seed + 131, 1.0, 2, FastNoiseLite.TYPE_VALUE)
	_clumps = _noise(world_seed + 105, 1.0, 2, FastNoiseLite.TYPE_VALUE)
	_zones = FastNoiseLite.new()
	_zones.seed = world_seed + 141
	_zones.noise_type = FastNoiseLite.TYPE_CELLULAR
	_zones.frequency = 1.0
	_zones.cellular_return_type = FastNoiseLite.RETURN_CELL_VALUE
	_zones.fractal_type = FastNoiseLite.FRACTAL_NONE
	_setup_ground()
	_setup_roads()
	for cell in _wanted([Vector3.ZERO], 2):
		_chunks[cell] = null
		_mount(cell, _compute(cell))
	map_ready.emit(map)


func _noise(seed: int, frequency: float, octaves: int, type: FastNoiseLite.NoiseType) -> FastNoiseLite:
	var noise := FastNoiseLite.new()
	noise.seed = seed
	noise.noise_type = type
	noise.frequency = frequency
	noise.fractal_type = FastNoiseLite.FRACTAL_FBM if octaves > 1 else FastNoiseLite.FRACTAL_NONE
	noise.fractal_octaves = octaves
	return noise


## Ruido de 0 a 1 (FastNoiseLite da de -1 a 1).
static func _n01(noise: FastNoiseLite, x: float, z: float) -> float:
	return noise.get_noise_2d(x, z) * 0.5 + 0.5


func _load_or_generate() -> WorldMap:
	var path := "user://worlds/%s_%d_%d.res" % [settings.display_name.to_snake_case(), world_seed, _settings_hash()]
	if cache_to_disk and ResourceLoader.exists(path):
		var cached := load(path) as WorldMap
		if cached:
			return cached
	var generated := WorldGenerator.generate(settings, world_seed)
	if cache_to_disk:
		DirAccess.make_dir_recursive_absolute("user://worlds")
		ResourceSaver.save(generated, path)
	return generated


## Si cambian las reglas del mundo, el mapa guardado ya no vale.
func _settings_hash() -> int:
	var parts: Array = [settings.size_km, settings.cells, settings.start_in_center, settings.border_warp,
		settings.logical_climate, settings.start_biome, settings.ranges, settings.range_length,
		settings.range_thickness, settings.passes_per_range, settings.dungeons, settings.mines, settings.caves,
		settings.camps, settings.bosses, settings.events, WorldGenerator.VERSION]
	for b in settings.biomes:
		parts.append_array([b.id, b.weight, b.climate, b.rocky])
	return absi(str(parts).hash())


# --- Trozos que se cargan y descargan -----------------------------------------------------------------------

func _process(delta: float) -> void:
	if map == null:
		return
	_regrow_check -= delta
	if _regrow_check <= 0.0:
		_regrow_check = 1.0
		_regrow_trees()
	# monta lo que ya se ha calculado en otro hilo
	for id: int in _jobs.keys():
		if WorkerThreadPool.is_task_completed(id):
			WorkerThreadPool.wait_for_task_completion(id)
			var cell: Vector2i = _jobs[id]
			_jobs.erase(id)
			_mutex.lock()
			var result: Dictionary = _results.get(cell, {})
			_results.erase(cell)
			_mutex.unlock()
			if _chunks.has(cell) and _chunks[cell] == null and not result.is_empty():
				_mount(cell, result)
	var targets: Array[Vector3] = []
	for node in get_tree().get_nodes_in_group(&"players"):
		targets.append((node as Node3D).global_position)
	if targets.is_empty():
		targets.append(Vector3.ZERO)
	for cell in _wanted(targets, view_radius):
		if _jobs.size() >= parallel_chunks:
			break
		if not _chunks.has(cell):
			_chunks[cell] = null
			_jobs[WorkerThreadPool.add_task(_compute_threaded.bind(cell), false, "Trozo del mundo")] = cell
	# fuera lo que queda lejos (con un trozo de margen para no montar y desmontar en el borde)
	var keep := {}
	for cell in _wanted(targets, view_radius + 1):
		keep[cell] = true
	for cell: Vector2i in _chunks.keys():
		if not keep.has(cell) and not _jobs.values().has(cell):
			if _chunks[cell]:
				(_chunks[cell] as Node).queue_free()
			_chunks.erase(cell)
			for rec: Dictionary in _trees.get(cell, []):
				_tree_by_id.erase(rec.id)
			_trees.erase(cell)


## true si el trozo de ese punto ya está montado (con su suelo y su colisión).
func is_ready_at(x: float, z: float) -> bool:
	var cell := Vector2i(floori(x / chunk_size), floori(z / chunk_size))
	return _chunks.get(cell) != null


func _exit_tree() -> void:
	for id: int in _jobs.keys():
		WorkerThreadPool.wait_for_task_completion(id)
	_jobs.clear()


## Trozos alrededor de unos puntos, los más cercanos primero.
func _wanted(points: Array[Vector3], radius: int) -> Array[Vector2i]:
	var found := {}
	var out: Array[Vector2i] = []
	var dist := {}
	for p in points:
		var center := Vector2i(floori(p.x / chunk_size), floori(p.z / chunk_size))
		for dz in range(-radius, radius + 1):
			for dx in range(-radius, radius + 1):
				var cell := center + Vector2i(dx, dz)
				var d := Vector2(dx, dz).length()
				if not found.has(cell) or d < dist[cell]:
					dist[cell] = d
				if not found.has(cell):
					found[cell] = true
					out.append(cell)
	out.sort_custom(func(a: Vector2i, b: Vector2i) -> bool: return dist[a] < dist[b])
	return out


# --- Altura -------------------------------------------------------------------------------------------------

## Altura del suelo en un punto y cuánta montaña hay (0..1). Es la misma función para el dibujo y la colisión.
func sample(x: float, z: float) -> Vector2:
	var wx := x + _warp.get_noise_2d(x, z) * 14.0
	var wz := z + _warp.get_noise_2d(x + 517.0, z - 291.0) * 14.0
	var m := smoothstep(0.38, 0.62, map.mountain_at(wx, wz))
	var h := _detail.get_noise_2d(x, z) * settings.relief
	if m > 0.0:
		# cordillera: picos de ruido "ridged" que suben con la montaña (como en el laboratorio)
		var t := 0.0
		var a := 0.5
		var f := 1.0 / settings.peak_size
		for i in 4:
			var n := 1.0 - absf(_ridge.get_noise_2d(x * f + i * 31.7, z * f - i * 17.3))
			t += a * n * n
			a *= 0.5
			f *= 2.1
		h += settings.mountain_height * pow(m, 1.3) * (0.45 + 0.55 * pow(t / 0.9375, 1.0 + settings.mountain_steep * 1.6))
	var from_base := sqrt(x * x + z * z)
	if from_base < settings.base_radius * 1.8:
		h *= smoothstep(settings.base_radius, settings.base_radius * 1.8, from_base)
	return Vector2(h, m)


func height_at(x: float, z: float) -> float:
	return sample(x, z).x


# --- Suelo: versiones de cada bioma -------------------------------------------------------------------------

## Junta las versiones del suelo de todos los biomas en texturas para el shader (patrones, paletas y ajustes).
func _setup_ground() -> void:
	_variants.clear()
	_biome_variants.clear()
	for b in settings.biomes:
		var ids := PackedInt32Array()
		for gv in b.ground:
			if gv == null:
				continue
			if not _variants.has(gv):
				_variants.append(gv)
			ids.append(_variants.find(gv))
		_biome_variants.append(ids)
	assert(_variants.size() <= MAX_VARIANTS, "Demasiadas versiones de suelo (máximo %d)" % MAX_VARIANTS)
	var count := maxi(1, _variants.size())
	var patterns := Image.create_empty(512, 128 * count, false, Image.FORMAT_R8)
	var palettes := Image.create_empty(8, 5 * count, false, Image.FORMAT_RGBA8)
	var tuft_palettes := Image.create_empty(8, count, false, Image.FORMAT_RGBA8)
	var edge := PackedVector4Array()
	var misc := PackedVector4Array()
	var heights := PackedVector4Array()
	var more := PackedVector4Array()
	edge.resize(MAX_VARIANTS)
	misc.resize(MAX_VARIANTS)
	heights.resize(MAX_VARIANTS)
	more.resize(MAX_VARIANTS)
	for vi in _variants.size():
		var gv := _variants[vi]
		var layers := gv.patterns()
		for li in 4:
			if layers[li]:
				patterns.blit_rect(_r8(layers[li]), Rect2i(0, 0, 128, 128), Vector2i(li * 128, vi * 128))
		var ramps := gv.ramps()
		for li in 5:
			_paint_row(palettes, vi * 5 + li, ramps[li])
		_paint_row(tuft_palettes, vi, gv.tuft_ramp)
		edge[vi] = Vector4(gv.rough, gv.dither, gv.path_fringe, gv.joint_amount)
		misc[vi] = Vector4(gv.rim, int(gv.joint), int(gv.loose), gv.loose_amount)
		heights[vi] = gv.layer_heights
		more[vi] = Vector4(gv.variation, int(gv.mountain_cover), maxi(1, gv.loose_ramp.size()), 0)
	_ground_material = ShaderMaterial.new()
	_ground_material.shader = ground_shader
	_ground_material.set_shader_parameter(&"patterns", ImageTexture.create_from_image(patterns))
	_ground_material.set_shader_parameter(&"palettes", ImageTexture.create_from_image(palettes))
	_ground_material.set_shader_parameter(&"v_edge", edge)
	_ground_material.set_shader_parameter(&"v_misc", misc)
	_ground_material.set_shader_parameter(&"v_height", heights)
	_ground_material.set_shader_parameter(&"v_more", more)
	_ground_material.set_shader_parameter(&"density", texel_density)
	_light(_ground_material)
	_tuft_material = ShaderMaterial.new()
	_tuft_material.shader = tuft_shader
	var tufts := tuft_patterns.get_image()
	tufts.decompress()
	tufts.convert(Image.FORMAT_RGBA8)
	_tuft_material.set_shader_parameter(&"tufts", ImageTexture.create_from_image(tufts))
	_tuft_material.set_shader_parameter(&"palettes", ImageTexture.create_from_image(tuft_palettes))
	_light(_tuft_material)
	_tuft_mesh = QuadMesh.new()
	_tuft_mesh.size = Vector2(0.3, 0.25)
	_tuft_mesh.center_offset = Vector3(0, 0.125, 0)
	_setup_trees()


## Paletas y mallas de todos los árboles que salen en alguna versión del suelo.
func _setup_trees() -> void:
	var all: Array[TreeData] = []
	for gv in _variants:
		for td in gv.trees:
			if td and not all.has(td):
				all.append(td)
	var palettes := Image.create_empty(8, maxi(1, all.size() * 2), false, Image.FORMAT_RGBA8)
	for i in all.size():
		var td := all[i]
		_paint_row(palettes, i * 2, td.wood_ramp, td.snow_color)
		_paint_row(palettes, i * 2 + 1, td.foliage_ramp, td.snow_color)
		_tree_rows[td] = Vector2i(i * 2, i * 2 + 1)
		var meshes: Array[ArrayMesh] = []
		for k in tree_variants:
			meshes.append(TreeBuilder.build(td, k))
		_tree_meshes[td] = meshes
	_tree_material = ShaderMaterial.new()
	_tree_material.shader = tree_shader
	_tree_material.set_shader_parameter(&"patterns", ImageTexture.create_from_image(_r8(tree_patterns, false)))
	_tree_material.set_shader_parameter(&"palettes", ImageTexture.create_from_image(palettes))
	_tree_material.set_shader_parameter(&"density", texel_density)
	_light(_tree_material, tree_light_gain)


func _light(material: ShaderMaterial, gain := light_gain) -> void:
	material.set_shader_parameter(&"light_gain", gain)
	material.set_shader_parameter(&"sun_gain", sun_gain)


## Un patrón gris como imagen R8 (128x128 salvo que se pida el tamaño original).
func _r8(texture: Texture2D, tile := true) -> Image:
	var img := texture.get_image()
	img.decompress()
	img.convert(Image.FORMAT_R8)
	if tile and img.get_size() != Vector2i(128, 128):
		img.resize(128, 128, Image.INTERPOLATE_NEAREST)
	return img


## Una rampa de color en una fila de la paleta (5 tonos y, en la columna 5, la nieve).
func _paint_row(img: Image, row: int, ramp: PackedColorArray, extra := Color.WHITE) -> void:
	for c in 8:
		var color := Color.MAGENTA
		if ramp.size() > 0:
			color = ramp[mini(c, ramp.size() - 1)]
		if c == 5:
			color = extra
		img.set_pixel(c, row, color)


## Versión del suelo en un punto (índice en _variants): el bioma (con el borde deformado) y su subzona.
func variant_at(x: float, z: float) -> int:
	var cell := map.cell_at(x + _warp.get_noise_2d(x - 77.0, z) * 12.0, z + _warp.get_noise_2d(x, z + 93.0) * 12.0)
	var b := map.biome[map.index(cell)]
	var ids := _biome_variants[b]
	if ids.is_empty():
		return 0
	if ids.size() == 1:
		return ids[0]
	var size := settings.biomes[b].ground_zone_size
	var wx := x + _warp.get_noise_2d(x + 311.0, z) * size * 0.4
	var wz := z + _warp.get_noise_2d(x, z - 177.0) * size * 0.4
	var t := _n01(_zones, wx / size, wz / size)
	var total := 0.0
	for i in ids:
		total += _variants[i].weight
	var acc := 0.0
	for i in ids:
		acc += _variants[i].weight / maxf(total, 0.001)
		if t <= acc:
			return i
	return ids[ids.size() - 1]


func biome_has_roads(x: float, z: float) -> bool:
	return settings.biomes[map.biome[map.index(map.cell_at(x, z))]].has_roads


# --- Caminos ------------------------------------------------------------------------------------------------

## Los caminos del mapa grande (celdas) suavizados y serpenteando, guardados por trozos para dibujarlos rápido.
func _setup_roads() -> void:
	_road_buckets.clear()
	var seen := {}
	var margin := 6.0
	for path in map.road_paths:
		var pts := PackedVector2Array()
		for c in path:
			var p := map.cell_center(Vector2i(c))
			pts.append(Vector2(p.x, p.z))
		for i in 3:
			pts = _chaikin(pts)
		pts = _wiggle(pts)
		for i in pts.size() - 1:
			var a := pts[i]
			var b := pts[i + 1]
			# los caminos que salen de la base comparten tramos: cada tramo, una vez
			var id := [Vector2i(a.round()), Vector2i(b.round())]
			if seen.has(id):
				continue
			seen[id] = true
			var lo := Vector2(minf(a.x, b.x), minf(a.y, b.y)) - Vector2.ONE * margin
			var hi := Vector2(maxf(a.x, b.x), maxf(a.y, b.y)) + Vector2.ONE * margin
			for bz in range(floori(lo.y / chunk_size), floori(hi.y / chunk_size) + 1):
				for bx in range(floori(lo.x / chunk_size), floori(hi.x / chunk_size) + 1):
					var key := Vector2i(bx, bz)
					var list: PackedVector2Array = _road_buckets.get(key, PackedVector2Array())
					list.append_array([a, b])
					_road_buckets[key] = list


func _chaikin(pts: PackedVector2Array) -> PackedVector2Array:
	if pts.size() < 3:
		return pts
	var out := PackedVector2Array([pts[0]])
	for i in pts.size() - 1:
		out.append(pts[i].lerp(pts[i + 1], 0.25))
		out.append(pts[i].lerp(pts[i + 1], 0.75))
	out.append(pts[pts.size() - 1])
	return out


## Cada pocos metros, un punto movido de lado con ruido (los caminos no van rectos).
func _wiggle(pts: PackedVector2Array) -> PackedVector2Array:
	var out := PackedVector2Array()
	var step := 5.0
	for i in pts.size() - 1:
		var a := pts[i]
		var b := pts[i + 1]
		var length := a.distance_to(b)
		var dir := (b - a) / maxf(length, 0.001)
		var side := Vector2(-dir.y, dir.x)
		var n := maxi(1, ceili(length / step))
		for k in n:
			var p := a.lerp(b, float(k) / n)
			out.append(p + side * _warp.get_noise_2d(p.x * 3.0 + 50.0, p.y * 3.0) * road_wiggle)
	out.append(pts[pts.size() - 1])
	return out


## Distancia (m) al camino más cercano (INF si no hay ninguno cerca).
func road_distance(x: float, z: float) -> float:
	var segs: PackedVector2Array = _road_buckets.get(Vector2i(floori(x / chunk_size), floori(z / chunk_size)),
		PackedVector2Array())
	var best := INF
	var p := Vector2(x, z)
	for i in range(0, segs.size(), 2):
		best = minf(best, _segment_distance(p, segs[i], segs[i + 1]))
	return best


static func _segment_distance(p: Vector2, a: Vector2, b: Vector2) -> float:
	var ab := b - a
	var t := clampf((p - a).dot(ab) / maxf(ab.length_squared(), 0.0001), 0.0, 1.0)
	return p.distance_to(a + ab * t)


## Distancia al camino en cada muestra de un trozo (g x g muestras cada 0,5 m desde `start`): cada tramo solo
## toca las muestras de su alrededor.
func _road_field(start: Vector2, g: int, reach: float) -> PackedFloat32Array:
	var field := PackedFloat32Array()
	field.resize(g * g)
	field.fill(INF)
	var key := Vector2i(floori((start.x + 1.0) / chunk_size), floori((start.y + 1.0) / chunk_size))
	var segs: PackedVector2Array = _road_buckets.get(key, PackedVector2Array())
	for k in range(0, segs.size(), 2):
		var a := segs[k]
		var b := segs[k + 1]
		var i0 := clampi(floori((minf(a.x, b.x) - reach - start.x) * 2.0), 0, g - 1)
		var i1 := clampi(ceili((maxf(a.x, b.x) + reach - start.x) * 2.0), 0, g - 1)
		var j0 := clampi(floori((minf(a.y, b.y) - reach - start.y) * 2.0), 0, g - 1)
		var j1 := clampi(ceili((maxf(a.y, b.y) + reach - start.y) * 2.0), 0, g - 1)
		for j in range(j0, j1 + 1):
			for i in range(i0, i1 + 1):
				var d := _segment_distance(Vector2(start.x + i * 0.5, start.y + j * 0.5), a, b)
				if d < field[j * g + i]:
					field[j * g + i] = d
	return field


# --- Cálculo de un trozo (en otro hilo) ---------------------------------------------------------------------

func _compute_threaded(cell: Vector2i) -> void:
	var result := _compute(cell)
	_mutex.lock()
	_results[cell] = result
	_mutex.unlock()


## Todo lo que lleva tiempo de un trozo: alturas, máscaras del suelo, árboles y matas. No toca la escena.
func _compute(cell: Vector2i) -> Dictionary:
	var size := chunk_size
	var origin := Vector3(cell.x * size, 0.0, cell.y * size)
	var rng := RandomNumberGenerator.new()
	rng.seed = hash([world_seed, cell.x, cell.y])
	# alturas cada metro, con un metro de margen (para las normales)
	var row := size + 3
	var heights := PackedFloat32Array()
	var mountains := PackedFloat32Array()
	heights.resize(row * row)
	mountains.resize(row * row)
	for z in row:
		for x in row:
			var s := sample(origin.x + x - 1, origin.z + z - 1)
			heights[z * row + x] = s.x
			mountains[z * row + x] = s.y
	# máscaras del suelo cada 0,5 m (de -1 m a size + 2 m), como el laboratorio
	var g := size * 2 + 5
	var ctrl_a := Image.create_empty(g, g, false, Image.FORMAT_RGBAH)
	var ctrl_b := Image.create_empty(g, g, false, Image.FORMAT_R8)
	var vids := PackedInt32Array()
	var masks := PackedVector4Array()
	vids.resize(g * g)
	masks.resize(g * g)
	var roads := _road_field(Vector2(origin.x - 1.0, origin.z - 1.0), g, 6.0)
	for j in g:
		for i in g:
			var x := origin.x - 1.0 + i * 0.5
			var z := origin.z - 1.0 + j * 0.5
			var vi := variant_at(x, z)
			var gv := _variants[vi] if vi < _variants.size() else null
			var m := Vector4(-9.0, -9.0, 0.5, -9.0)
			if gv:
				if gv.patch_1_amount > 0.0:
					m.x = _n01(_patch_1, x / gv.patch_size, z / gv.patch_size) - (0.72 - gv.patch_1_amount * 0.44)
				if gv.patch_2_amount > 0.0:
					m.y = _n01(_patch_2, x / 2.2 + 9.0, z / 2.2) - (0.74 - gv.patch_2_amount * 0.42)
				m.z = _n01(_tone, x / 5.0, z / 5.0)
				if gv.path_width > 0.0 and biome_has_roads(x, z):
					m.w = maxf(-9.0, gv.path_width * 0.5 - roads[j * g + i])
			vids[j * g + i] = vi
			masks[j * g + i] = m
			ctrl_a.set_pixel(i, j, Color(m.x, m.y, m.z, m.w))
			ctrl_b.set_pixel(i, j, Color(vi / 255.0, 0, 0))
	var result := {
		"origin": origin, "heights": heights, "mountains": mountains, "ctrl_a": ctrl_a, "ctrl_b": ctrl_b,
	}
	var ground := {"vids": vids, "masks": masks, "g": g, "origin": origin, "heights": heights, "mountains": mountains}
	result["trees"] = _place_trees(rng, ground)
	result["tufts"] = _place_tufts(rng, ground)
	return result


## Lo que hay en el suelo en un punto del trozo: versión, máscaras, altura y montaña.
func _ground_at(ground: Dictionary, x: float, z: float) -> Dictionary:
	var origin: Vector3 = ground.origin
	var g: int = ground.g
	var i := clampi(roundi((x - origin.x + 1.0) * 2.0), 0, g - 1)
	var j := clampi(roundi((z - origin.z + 1.0) * 2.0), 0, g - 1)
	var row := chunk_size + 3
	var hx := clampi(roundi(x - origin.x + 1.0), 0, row - 1)
	var hz := clampi(roundi(z - origin.z + 1.0), 0, row - 1)
	var heights: PackedFloat32Array = ground.heights
	var mountains: PackedFloat32Array = ground.mountains
	var h := heights[hz * row + hx]
	var slope := absf(heights[hz * row + mini(hx + 1, row - 1)] - h) + absf(heights[mini(hz + 1, row - 1) * row + hx] - h)
	return {"v": (ground.vids as PackedInt32Array)[j * g + i], "m": (ground.masks as PackedVector4Array)[j * g + i],
		"mountain": mountains[hz * row + hx], "slope": slope}


## Árboles del trozo: [TreeData, forma, Transform3D local] (los grupos con claros, lejos de caminos y montañas).
func _place_trees(rng: RandomNumberGenerator, ground: Dictionary) -> Array:
	var origin: Vector3 = ground.origin
	var placed: Array = []
	var spots: Array[Vector2] = []
	var tries := int(chunk_size * chunk_size * 0.05)
	for k in tries:
		var x := origin.x + rng.randf() * chunk_size
		var z := origin.z + rng.randf() * chunk_size
		var here := _ground_at(ground, x, z)
		var vi: int = here.v
		if vi >= _variants.size():
			continue
		var gv := _variants[vi]
		if gv.trees.is_empty() or rng.randf() > gv.tree_density / 0.05 * 1.8:
			continue
		var m: Vector4 = here.m
		if m.w > -1.3 or here.mountain > 0.02 or here.slope > 0.7:
			continue
		if x * x + z * z < settings.base_radius * settings.base_radius:
			continue
		if _n01(_clumps, x / 7.0, z / 7.0) < gv.tree_clumping:
			continue
		var p := Vector2(x, z)
		var crowded := false
		for s in spots:
			if s.distance_to(p) < gv.tree_spacing:
				crowded = true
				break
		if crowded:
			continue
		spots.append(p)
		var td := _pick_tree(gv, rng)
		if td == null:
			continue
		var h := height_at(x, z)
		var scale := td.size * rng.randf_range(0.8, 1.2)
		var xf := Transform3D(Basis(Vector3.UP, rng.randf() * TAU).scaled(Vector3.ONE * scale),
			Vector3(x, h - 0.05, z) - origin)
		placed.append([td, rng.randi() % tree_variants, xf])
	return placed


func _pick_tree(gv: GroundVariant, rng: RandomNumberGenerator) -> TreeData:
	var total := 0.0
	for i in gv.trees.size():
		total += gv.tree_weight(i)
	var q := rng.randf() * total
	for i in gv.trees.size():
		q -= gv.tree_weight(i)
		if q <= 0.0:
			return gv.trees[i]
	return gv.trees[gv.trees.size() - 1]


## Matas del trozo: [Transform3D local, fila de su paleta, cuál de las tres].
func _place_tufts(rng: RandomNumberGenerator, ground: Dictionary) -> Array:
	var origin: Vector3 = ground.origin
	var out: Array = []
	var tries := int(chunk_size * chunk_size * 1.2)
	for k in tries:
		var x := origin.x + rng.randf() * chunk_size
		var z := origin.z + rng.randf() * chunk_size
		var here := _ground_at(ground, x, z)
		var vi: int = here.v
		if vi >= _variants.size():
			continue
		var gv := _variants[vi]
		if gv.tuft_layer < 0 or rng.randf() > gv.tuft_amount:
			continue
		if here.mountain > 0.02 or here.slope > 0.3:
			continue
		var m: Vector4 = here.m
		var layer := 0
		if m.y > 0.0:
			layer = 1
		if m.w > -gv.path_fringe and m.w <= 0.0:
			layer = 1
		if m.x > 0.0 and m.w < -0.15:
			layer = 2
		if m.w > 0.0:
			layer = 3
		if layer != gv.tuft_layer:
			continue
		if gv.tuft_layer == 0 and _n01(_clumps, x / 3.0, z / 3.0) < 0.55:
			continue
		var basis := Basis(Vector3.UP, PI / 4.0).scaled(Vector3.ONE * rng.randf_range(0.8, 1.3))
		out.append([Transform3D(basis, Vector3(x, height_at(x, z), z) - origin), vi, rng.randi() % 3])
	return out


# --- Montar un trozo en la escena (hilo principal) ----------------------------------------------------------

func _mount(cell: Vector2i, data: Dictionary) -> void:
	var size := chunk_size
	var origin: Vector3 = data.origin
	var chunk := Node3D.new()
	chunk.name = "Chunk_%d_%d" % [cell.x, cell.y]
	chunk.position = origin
	add_child(chunk)
	_chunks[cell] = chunk
	var heights: PackedFloat32Array = data.heights
	var mountains: PackedFloat32Array = data.mountains
	var row := size + 3
	# malla del suelo: un vértice por metro, con normales suaves
	var verts := PackedVector3Array()
	var normals := PackedVector3Array()
	var indices := PackedInt32Array()
	for z in size + 1:
		for x in size + 1:
			var k := (z + 1) * row + x + 1
			verts.append(Vector3(x, heights[k], z))
			normals.append(Vector3(heights[k - 1] - heights[k + 1], 2.0, heights[k - row] - heights[k + row]).normalized())
	var w := size + 1
	for z in size:
		for x in size:
			var a := z * w + x
			indices.append_array([a, a + 1, a + w + 1, a, a + w + 1, a + w])
	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = verts
	arrays[Mesh.ARRAY_NORMAL] = normals
	arrays[Mesh.ARRAY_INDEX] = indices
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	var material := _ground_material.duplicate() as ShaderMaterial
	var g: int = (data.ctrl_a as Image).get_width()
	material.set_shader_parameter(&"ctrl_a", ImageTexture.create_from_image(data.ctrl_a))
	material.set_shader_parameter(&"ctrl_b", ImageTexture.create_from_image(data.ctrl_b))
	material.set_shader_parameter(&"ctrl_origin", Vector2(origin.x - 1.0, origin.z - 1.0))
	material.set_shader_parameter(&"ctrl_size", float(g))
	var terrain := MeshInstance3D.new()
	terrain.name = "Terrain"
	terrain.mesh = mesh
	terrain.material_override = material
	terrain.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	chunk.add_child(terrain)
	# colisión: el suelo y, donde hay bastante montaña, una pared invisible
	var body := StaticBody3D.new()
	body.name = "Collision"
	chunk.add_child(body)
	var collision := PackedFloat32Array()
	collision.resize((size + 1) * (size + 1))
	for z in size + 1:
		for x in size + 1:
			var k := (z + 1) * row + x + 1
			collision[z * (size + 1) + x] = heights[k] + (wall_height if mountains[k] > wall_from else 0.0)
	var shape := HeightMapShape3D.new()
	shape.map_width = size + 1
	shape.map_depth = size + 1
	shape.map_data = collision
	var collider := CollisionShape3D.new()
	collider.shape = shape
	collider.position = Vector3(size * 0.5, 0.0, size * 0.5)
	body.add_child(collider)
	_mount_trees(chunk, body, data.trees, cell)
	_mount_tufts(chunk, data.tufts)
	_scatter(chunk, cell, origin, body)


func _mount_trees(chunk: Node3D, body: StaticBody3D, trees: Array, cell: Vector2i) -> void:
	var groups := {} # ArrayMesh -> Array[[Transform3D, Color, registro]]
	var records: Array[Dictionary] = []
	for i in trees.size():
		var t: Array = trees[i]
		var td: TreeData = t[0]
		var mesh: ArrayMesh = (_tree_meshes[td] as Array)[t[1]]
		var xf: Transform3D = t[2]
		var rows: Vector2i = _tree_rows[td]
		var rec := {}
		if td.wood:
			rec = {id = "%d,%d,%d" % [cell.x, cell.y, i], td = td, pos = chunk.position + xf.origin, xf = xf}
			records.append(rec)
			_tree_by_id[rec.id] = rec
		if not groups.has(mesh):
			groups[mesh] = []
		(groups[mesh] as Array).append([xf, Color(rows.x / 255.0, rows.y / 255.0, 1.0 if td.snow else 0.0, 0.0), rec])
		if td.block_radius > 0.0:
			var collider := CollisionShape3D.new()
			collider.shape = _cylinder(snappedf(td.block_radius * xf.basis.get_scale().x, 0.05))
			collider.position = xf.origin + Vector3(0, 1.0, 0)
			body.add_child(collider)
			if not rec.is_empty():
				rec.collider = collider
	for mesh: ArrayMesh in groups:
		var list: Array = groups[mesh]
		var mm := MultiMesh.new()
		mm.transform_format = MultiMesh.TRANSFORM_3D
		mm.use_custom_data = true
		mm.mesh = mesh
		mm.instance_count = list.size()
		for i in list.size():
			mm.set_instance_transform(i, list[i][0])
			mm.set_instance_custom_data(i, list[i][1])
			var rec: Dictionary = list[i][2]
			if not rec.is_empty():
				rec.mm = mm
				rec.index = i
		var mmi := MultiMeshInstance3D.new()
		mmi.name = "Trees"
		mmi.multimesh = mm
		mmi.material_override = _tree_material
		chunk.add_child(mmi)
	_trees[cell] = records
	for rec in records:
		if _felled.has(rec.id):
			_show_tree(rec, false)


# --- Tala ------------------------------------------------------------------------------------------------------

## El árbol talable más cercano a `at` dentro de `radius` (su id, o "" si no hay).
func tree_near(at: Vector3, radius: float) -> String:
	var best := ""
	var best_d := INF
	var c := Vector2i(floori(at.x / chunk_size), floori(at.z / chunk_size))
	for dx in range(-1, 2):
		for dz in range(-1, 2):
			for rec: Dictionary in _trees.get(c + Vector2i(dx, dz), []):
				if _felled.has(rec.id):
					continue
				var p: Vector3 = rec.pos
				var d := Vector2(p.x - at.x, p.z - at.z).length() - (rec.td as TreeData).block_radius
				if d < radius and d < best_d:
					best_d = d
					best = rec.id
	return best


## Un jugador le ha dado a un árbol: lo cuenta el host (todos los golpes cuerpo a cuerpo valen lo mismo).
@rpc("any_peer", "call_local", "reliable")
func request_chop(id: String) -> void:
	if not multiplayer.is_server():
		return
	var rec: Dictionary = _tree_by_id.get(id, {})
	if rec.is_empty() or _felled.has(id):
		return
	var td: TreeData = rec.td
	var hp: int = _tree_hp.get(id, td.chop_hits) - 1
	_tree_hp[id] = hp
	if hp > 0:
		_tree_hit.rpc(id, false)
		return
	_tree_hp.erase(id)
	_tree_hit.rpc(id, true)
	Events.tree_felled.emit(rec.pos, td)


## Efecto del golpe en todos: se sacude, o cae y desaparece.
@rpc("authority", "call_local", "reliable")
func _tree_hit(id: String, felled: bool) -> void:
	var rec: Dictionary = _tree_by_id.get(id, {})
	if felled:
		var td: TreeData = rec.td if not rec.is_empty() else null
		_felled[id] = Time.get_ticks_msec() + int((td.regrow_time if td else 300.0) * 1000.0)
	if rec.is_empty() or not rec.has("mm"):
		return
	var mm: MultiMesh = rec.mm
	var i: int = rec.index
	var xf: Transform3D = rec.xf
	var side := Vector3(randf_range(-1.0, 1.0), 0.0, randf_range(-1.0, 1.0)).normalized()
	if side == Vector3.ZERO:
		side = Vector3.RIGHT
	var axis := side.cross(Vector3.UP).normalized()
	var tween := create_tween()
	if felled:
		if rec.has("collider"):
			(rec.collider as CollisionShape3D).set_deferred(&"disabled", true)
		# cae hacia un lado (girando sobre la base), se hunde y desaparece
		tween.tween_method(func(t: float) -> void:
			if rec.get("mm") == mm:
				var b := Basis(axis, t * t * PI * 0.5) * xf.basis
				mm.set_instance_transform(i, Transform3D(b, xf.origin - Vector3(0, maxf(t - 0.8, 0.0) * 4.0, 0))),
			0.0, 1.05, 0.9)
		tween.tween_callback(func() -> void:
			if rec.get("mm") == mm and _felled.has(id):
				_show_tree(rec, false))
	else:
		tween.tween_method(func(t: float) -> void:
			if rec.get("mm") == mm:
				var b := Basis(axis, sin(t * TAU * 2.0) * (1.0 - t) * 0.09) * xf.basis
				mm.set_instance_transform(i, Transform3D(b, xf.origin)),
			0.0, 1.0, 0.35)


func _show_tree(rec: Dictionary, visible_now: bool) -> void:
	if rec.has("mm"):
		var xf: Transform3D = rec.xf
		(rec.mm as MultiMesh).set_instance_transform(rec.index, xf if visible_now else Transform3D(Basis.from_scale(Vector3.ONE * 0.0001), xf.origin))
	if rec.has("collider"):
		(rec.collider as CollisionShape3D).set_deferred(&"disabled", not visible_now)


## Los árboles talados vuelven a salir pasado su `regrow_time` (cada peer con su reloj: da igual un segundo arriba o abajo).
func _regrow_trees() -> void:
	if _felled.is_empty():
		return
	var now := Time.get_ticks_msec()
	for id: String in _felled.keys():
		if now >= int(_felled[id]):
			_felled.erase(id)
			var rec: Dictionary = _tree_by_id.get(id, {})
			if not rec.is_empty():
				_show_tree(rec, true)


func _mount_tufts(chunk: Node3D, tufts: Array) -> void:
	if tufts.is_empty():
		return
	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.use_custom_data = true
	mm.mesh = _tuft_mesh
	mm.instance_count = tufts.size()
	for i in tufts.size():
		mm.set_instance_transform(i, tufts[i][0])
		mm.set_instance_custom_data(i, Color(tufts[i][1] / 255.0, tufts[i][2] / 255.0, 0.0, 0.0))
	var mmi := MultiMeshInstance3D.new()
	mmi.name = "Tufts"
	mmi.multimesh = mm
	mmi.material_override = _tuft_material
	mmi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	chunk.add_child(mmi)


# --- Decoración hecha a mano (DecorationData) ---------------------------------------------------------------

func _scatter(chunk: Node3D, cell: Vector2i, origin: Vector3, body: StaticBody3D) -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = hash([world_seed, cell.x, cell.y, 7])
	var area := chunk_size * chunk_size / 100.0
	var transforms := {} # Mesh -> Array[Transform3D]; shadows por malla
	var shadows := {}
	var present := {}
	for corner in map.corners(origin.x + chunk_size * 0.5, origin.z + chunk_size * 0.5):
		present[map.biome[corner[0]]] = true
	var jobs: Array = []
	for b in present:
		for deco in settings.biomes[b].decorations:
			jobs.append([deco, b])
	for deco in settings.mountain_decorations:
		jobs.append([deco, -1])
	for job in jobs:
		var deco: DecorationData = job[0]
		var biome_index: int = job[1]
		if deco == null or deco.scene == null:
			continue
		var count := int(deco.per_100m2 * area + rng.randf())
		for k in count:
			var x := origin.x + rng.randf() * chunk_size
			var z := origin.z + rng.randf() * chunk_size
			var s := sample(x, z)
			if deco.on_mountains:
				if s.y < 0.5:
					continue
			else:
				if s.y > 0.08:
					continue
				# bioma del punto (con algo de temblor para que el borde entre biomas no sea recto)
				var here := map.biome[map.index(map.cell_at(x + rng.randf_range(-12.0, 12.0), z + rng.randf_range(-12.0, 12.0)))]
				if here != biome_index:
					continue
			if x * x + z * z < settings.base_radius * settings.base_radius:
				continue
			if deco.clumping > 0.0 and _n01(_clumps, x / 22.0, z / 22.0) < deco.clumping * 0.6 + rng.randf() * 0.25:
				continue
			var scale := rng.randf_range(deco.scale_min, deco.scale_max)
			var basis := Basis(Vector3.UP, rng.randf() * TAU)
			if deco.tilt_degrees > 0.0:
				basis = Basis(Vector3(rng.randf() - 0.5, 0, rng.randf() - 0.5).normalized(), deg_to_rad(rng.randf() * deco.tilt_degrees)) * basis
			var xf := Transform3D(basis.scaled(Vector3.ONE * scale), Vector3(x, s.x - 0.05, z) - origin)
			for part in _meshes_of(deco.scene):
				var mesh: Mesh = part[0]
				if not transforms.has(mesh):
					transforms[mesh] = []
				(transforms[mesh] as Array).append(xf * (part[1] as Transform3D))
				shadows[mesh] = deco.cast_shadow
			if deco.block_radius > 0.0:
				var collider := CollisionShape3D.new()
				collider.shape = _cylinder(snappedf(deco.block_radius * scale, 0.1))
				collider.position = xf.origin + Vector3(0, 1.0, 0)
				body.add_child(collider)
	for mesh: Mesh in transforms:
		var list: Array = transforms[mesh]
		var mm := MultiMesh.new()
		mm.transform_format = MultiMesh.TRANSFORM_3D
		mm.mesh = mesh
		mm.instance_count = list.size()
		for i in list.size():
			mm.set_instance_transform(i, list[i])
		var mmi := MultiMeshInstance3D.new()
		mmi.multimesh = mm
		mmi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON if shadows[mesh] else GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		chunk.add_child(mmi)


## Las mallas de un modelo con su colocación dentro de él (se calcula una vez por modelo).
func _meshes_of(scene: PackedScene) -> Array:
	if _meshes.has(scene):
		return _meshes[scene]
	var parts: Array = []
	var root := scene.instantiate()
	for node in root.find_children("*", "MeshInstance3D", true, false):
		var mi := node as MeshInstance3D
		var xf := mi.transform
		var parent := mi.get_parent()
		while parent and parent != root:
			if parent is Node3D:
				xf = (parent as Node3D).transform * xf
			parent = parent.get_parent()
		parts.append([mi.mesh, xf])
	root.free()
	_meshes[scene] = parts
	return parts


func _cylinder(radius: float) -> CylinderShape3D:
	if not _shapes.has(radius):
		var shape := CylinderShape3D.new()
		shape.radius = radius
		shape.height = 2.0
		_shapes[radius] = shape
	return _shapes[radius]
