// Piezas comunes de los efectos pixel art: formas calculadas (sin texturas), colores por bandas y fundido con
// tramado (como el suelo y la interfaz: nada de degradados suaves ni transparencias a medias).
// El mundo se pinta a 960x540 (PixelView), así que FRAGCOORD ya va en píxeles del arte.

// Umbral de la trama de Bayer 4x4 de este píxel (0..1).
float fx_bayer2(vec2 a) {
	a = floor(a);
	return fract(a.x / 2.0 + a.y * a.y * 0.75);
}

float fx_bayer(vec2 frag) {
	return fx_bayer2(0.5 * frag) * 0.25 + fx_bayer2(frag) + 0.03;
}

float fx_hash(vec2 p) {
	return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

float fx_noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(fx_hash(i), fx_hash(i + vec2(1.0, 0.0)), f.x),
		mix(fx_hash(i + vec2(0.0, 1.0)), fx_hash(i + vec2(1.0, 1.0)), f.x), f.y);
}

// Color por bandas: `f` (0..1) elige el tono; por encima de `hot` es el color caliente (casi blanco).
vec3 fx_ramp(float f, vec3 base, vec3 hot_color, float hot, float bands) {
	if (f >= hot) {
		return hot_color;
	}
	float t = clamp(f / max(hot, 0.001), 0.0, 1.0);
	t = (floor(t * bands) + 1.0) / bands;
	return base * mix(0.45, 1.0, t);
}

// Pone un vértice del quad mirando a la cámara (giro `angle`, escala del modelo). Para partículas sin textura.
vec4 fx_billboard(mat4 model, mat4 inv_view, mat4 view, mat4 proj, vec3 vertex, float angle) {
	vec3 center = model[3].xyz;
	float sx = length(model[0].xyz);
	float sy = length(model[1].xyz);
	float c = cos(angle);
	float s = sin(angle);
	vec2 v = vec2(vertex.x * c - vertex.y * s, vertex.x * s + vertex.y * c);
	vec3 world = center + inv_view[0].xyz * v.x * sx + inv_view[1].xyz * v.y * sy;
	return proj * view * vec4(world, 1.0);
}

// Intensidad (0..1, <= 0 fuera) de cada forma en el quad (p de -1 a 1, y hacia arriba) según su vida (0..1).
// 0 brillo, 1 estrella, 2 anillo, 3 humo, 4 gota, 5 esquirla, 6 runa, 7 tajo, 8 chispa en cruz
float fx_shape(int shape, vec2 p, float life, int rays, float thickness, float seed) {
	float r = length(p);
	float a = atan(p.y, p.x);
	if (shape == 0) {
		return 1.0 - r;
	} else if (shape == 1) {
		float ray = pow(abs(cos(a * float(rays) * 0.5)), 10.0 + life * 30.0);
		return max((0.32 - r) * 3.0, ray * (1.0 - r) * 1.15) - life * 0.35;
	} else if (shape == 2) {
		float w = max(thickness * (1.0 - life), 0.02);
		return 1.0 - abs(r - (1.0 - w)) / w;
	} else if (shape == 3) {
		float n = fx_noise(p * 2.6 + seed * 17.0) + fx_noise(p * 5.0 - seed * 9.0) * 0.5;
		return (1.0 - r) * 1.4 + (n - 0.75) * 0.9 - life * 0.9;
	} else if (shape == 4) {
		vec2 q = vec2(p.x * (1.0 + max(p.y + 0.2, 0.0) * 1.8), p.y * 0.9 + 0.25);
		return 1.0 - length(q) * 1.15;
	} else if (shape == 5) {
		return 1.0 - (abs(p.x) * 2.4 + abs(p.y));
	} else if (shape == 6) {
		float outer = 1.0 - abs(r - 0.86) / max(thickness * 0.5, 0.02);
		float ticks = step(0.55, fract(a / 6.2831853 * 12.0 + seed)) * (1.0 - abs(r - 0.62) / 0.06);
		float inner = 1.0 - abs(r - 0.42) / max(thickness * 0.3, 0.02);
		float glyph = step(0.5, fract(a / 6.2831853 * 3.0 - seed * 0.5)) * inner;
		return max(outer, max(ticks, glyph)) - life * 0.3;
	} else if (shape == 7) {
		float outer = 1.0 - r;
		float bite = length(p - vec2(0.0, -0.35 - thickness)) - (0.95 - thickness * 0.5);
		float crescent = min(outer * 3.0, bite * 4.0);
		return crescent * (0.6 + 0.4 * smoothstep(-1.0, 1.0, p.x)) - life * 0.4;
	} else if (shape == 8) {
		float cross_ = max(1.0 - abs(p.x) * 7.0 - abs(p.y), 1.0 - abs(p.y) * 7.0 - abs(p.x));
		return max(cross_, (0.25 - r) * 4.0) - life * 0.3;
	}
	return 1.0 - r;
}
