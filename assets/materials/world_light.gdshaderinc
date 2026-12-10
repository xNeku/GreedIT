// Luz y recorte compartidos por todos los materiales del mundo (world_lit, suelo, árboles, matas).
// Luz suave (lambert) o por bandas según el ajuste global `light_bands` (0 = suave, 4 = cuatro bandas; solo la luz
// del sol/la luna, las antorchas y los hechizos siempre suaves): lo cambia el ciclo de día y noche.

global uniform float light_bands;
// 1 = de día, 0 = de noche (lo pone el ciclo de día y noche): las calibraciones de abajo solo valen de día.
global uniform float daylight;
// Dónde está el jugador local (lo pone la cámara): lo que lo tape (montañas) se recorta alrededor de él.
global uniform vec3 occlusion_point;
// Recortar este material cuando tapa al jugador. Apagado en todo: al dueño no le gusta ver al jugador atravesado
// (en cuevas se quitará el techo entero). Se queda por si hace falta en otro sitio.
uniform bool occlusion_cutout = false;
// Radio (m) del recorte alrededor del jugador, visto desde la cámara.
uniform float occlusion_radius = 4.5;
// Calibración de día: multiplica toda la luz que recibe este material (de noche se queda en 1). Usar con day_gain().
uniform float light_gain = 1.0;
// Calibración de día: multiplica además la luz del sol (más contraste entre sol y sombra; la luna no cambia).
uniform float sun_gain = 1.0;

// Lo que multiplica el color (ALBEDO) a esta hora.
float day_gain() {
	return mix(1.0, light_gain, daylight);
}

// true si este punto del mundo tapa al jugador (hay que descartarlo). inv_view = INV_VIEW_MATRIX.
bool occludes_player(vec3 world_pos, mat4 inv_view) {
	if (!occlusion_cutout) {
		return false;
	}
	// hacia la cámara (en ortográfica, la misma dirección para toda la pantalla)
	vec3 to_camera = inv_view[2].xyz;
	vec3 rel = world_pos - occlusion_point;
	float in_front = dot(rel, to_camera);
	float side = length(rel - to_camera * in_front);
	// solo de los pies hacia arriba en pantalla: por debajo, la montaña sigue tapando el vacío que hay bajo ella
	float above_feet = dot(rel, inv_view[1].xyz);
	return in_front > 1.5 && world_pos.y > occlusion_point.y + 1.0 && side < occlusion_radius && above_feet > 0.0;
}

void light() {
	float amount = clamp(dot(NORMAL, LIGHT), 0.0, 1.0) * ATTENUATION;
	// las bandas solo para el sol/la luna: antorchas y hechizos siempre con luz suave
	if (light_bands >= 1.0 && LIGHT_IS_DIRECTIONAL) {
		amount = floor(amount * light_bands + 0.5) / light_bands;
	}
	DIFFUSE_LIGHT += amount * LIGHT_COLOR / PI * (LIGHT_IS_DIRECTIONAL ? mix(1.0, sun_gain, daylight) : 1.0);
}
