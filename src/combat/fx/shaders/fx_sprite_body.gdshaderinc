// Cuerpo común de fx_sprite_add y fx_sprite_mix.

/** Forma: 0 brillo, 1 estrella, 2 anillo, 3 humo, 4 gota, 5 esquirla, 6 runa, 7 tajo, 8 chispa en cruz. */
uniform int shape : hint_range(0, 8) = 0;
/** Mira siempre a la cámara (si no, el quad queda como esté: plano en el suelo, p. ej.). */
uniform bool billboard = true;
/** Lee la vida y el giro de la partícula (INSTANCE_CUSTOM). Apagado: vida = `life`. */
uniform bool particles = true;
uniform float life : hint_range(0.0, 1.0) = 0.0;
/** Color del centro (por encima de `hot`). */
uniform vec4 hot_color : source_color = vec4(1.0, 1.0, 0.95, 1.0);
uniform float hot : hint_range(0.0, 1.0) = 0.6;
/** Tonos del color base (más = más escalones). */
uniform float bands : hint_range(1.0, 6.0) = 2.0;
uniform int rays : hint_range(2, 16) = 4;
uniform float thickness : hint_range(0.02, 1.0) = 0.25;
/** Multiplica el brillo (solo se nota sumando luz). */
uniform float energy : hint_range(0.0, 4.0) = 1.0;
/** Tinte (se multiplica por el color de la partícula; en mallas sueltas es el color). */
uniform vec4 tint : source_color = vec4(1.0);
/** Gira con el tiempo (runas). */
uniform float spin_speed = 0.0;
/** Dibujo en 5 grises (arte v2) en vez de la forma calculada: el gris es el tono de la rampa (blanco = centro).
 *  Apagado o sin textura = la forma de `shape` de siempre. */
uniform bool use_sprite = false;
uniform sampler2D sprite : filter_nearest, repeat_disable, hint_default_transparent;
/** Dibujos en la tira horizontal del sprite. */
uniform int sprite_frames : hint_range(1, 16) = 1;
/** Activado: los dibujos son fotogramas y avanzan con la vida. Apagado: variantes, una al azar por partícula. */
uniform bool sprite_animated = false;
/** Cuánto se oscurece (y se come por los bordes) el dibujo al final de su vida. */
uniform float sprite_fade : hint_range(0.0, 1.0) = 0.45;

varying float v_life;
varying float v_seed;
varying float v_angle;

void vertex() {
	v_life = particles ? INSTANCE_CUSTOM.y : life;
	v_seed = fract(float(INSTANCE_ID) * 0.6180339);
	v_angle = (particles ? INSTANCE_CUSTOM.x : 0.0) + TIME * spin_speed;
	if (billboard) {
		POSITION = fx_billboard(MODEL_MATRIX, INV_VIEW_MATRIX, VIEW_MATRIX, PROJECTION_MATRIX, VERTEX, v_angle);
	}
}

void fragment() {
	vec2 p = vec2(UV.x * 2.0 - 1.0, 1.0 - UV.y * 2.0);
	if (!billboard && spin_speed != 0.0) {
		float c = cos(v_angle);
		float s = sin(v_angle);
		p = vec2(p.x * c - p.y * s, p.x * s + p.y * c);
	}
	float f;
	float a;
	vec4 base = COLOR * tint;
	if (use_sprite) {
		float n = float(max(sprite_frames, 1));
		float frame = sprite_animated ? min(floor(v_life * n), n - 1.0) : floor(v_seed * n);
		vec2 suv = vec2((frame + clamp(p.x * 0.5 + 0.5, 0.0, 0.999)) / n, clamp(0.5 - p.y * 0.5, 0.0, 1.0));
		vec4 texel = texture(sprite, suv);
		f = texel.a > 0.5 ? texel.r - (sprite_animated ? 0.0 : v_life * sprite_fade) : 0.0;
		a = base.a;
	} else {
		f = fx_shape(shape, p, v_life, rays, thickness, v_seed);
		a = clamp(f * 3.0, 0.0, 1.0) * base.a;
	}
	if (f <= 0.0 || a < fx_bayer(FRAGCOORD.xy)) {
		discard;
	}
	ALBEDO = fx_ramp(f, base.rgb, hot_color.rgb, hot, bands) * energy;
	ALPHA = 1.0;
}
