shader_type spatial;
render_mode specular_disabled;
// Suelo pixel art del mundo generado: el mismo dibujo que el laboratorio de suelos
// (https://claude.ai/artifact/CfXXEhpv7dnYhTYm6WzKnr), calculado aquí texel a texel (24 texels por metro).
//
// Cada texel elige una CAPA (0 fondo, 1 mancha 2, 2 mancha 1, 3 camino) con las máscaras grandes que calcula el
// WorldStreamer por trozo (textura `ctrl_a`, una muestra cada 0,5 m) más ruido fino para morder y puntear los bordes.
// El dibujo de la capa (patrón de 128x128 que se repite) da un índice 0..4 y la paleta de la variante lo pinta.
// Las variantes de cada bioma (subzonas que se mezclan) están en `ctrl_b`. Todo lo que se puede ajustar está en los
// recursos GroundVariant (src/world/gen/normal/), no aquí.

#include "res://assets/materials/world_light.gdshaderinc"

const int MAX_VARIANTS = 24;

// Patrones: columnas = capa (fondo, mancha 2, mancha 1, camino), filas = variante; 128x128 cada uno.
uniform sampler2D patterns : filter_nearest;
// Paletas (sRGB): 8 columnas (tonos de oscuro a claro), 5 filas por variante (fondo, mancha 2, mancha 1, camino, sueltos).
uniform sampler2D palettes : filter_nearest;
// Por variante: x = borde mordido, y = borde punteado, z = borde del camino (m), w = juntas rellenas del camino.
uniform vec4 v_edge[MAX_VARIANTS];
// Por variante: x = relieve de las manchas, y = relleno de las juntas (0 nada, 1 mancha 1, 2 fondo claro),
// z = sueltos (0 nada, 1 hojas, 2 piedras), w = cantidad de sueltos.
uniform vec4 v_misc[MAX_VARIANTS];
// Por variante: altura de cada capa para el relieve falso (franja oscura delante y canto claro detrás).
uniform vec4 v_height[MAX_VARIANTS];
// Por variante: x = variación de tono, y = capa que cubre las montañas, z = tonos de los sueltos.
uniform vec4 v_more[MAX_VARIANTS];

// Del trozo: máscaras (r = mancha 1, g = mancha 2, b = variación, a = camino; >0 = dentro) y variante de cada muestra.
uniform sampler2D ctrl_a : filter_linear, repeat_disable;
uniform sampler2D ctrl_b : filter_nearest, repeat_disable;
// Posición en el mundo (x, z) de la primera muestra, distancia entre muestras (m) y muestras por lado.
uniform vec2 ctrl_origin;
uniform float ctrl_step = 0.5;
uniform float ctrl_size = 69.0;

// Texels por metro.
uniform float density = 24.0;
// Por encima de esta altura (m) el suelo es de montaña (se cubre con la capa de la variante).
uniform float cover_height = 0.35;
// Más empinado que esto (componente vertical de la normal) se pinta como ladera.
uniform float slope_threshold = 0.72;

varying vec3 world_position;
varying vec3 world_normal;

const float BAYER[16] = float[](0.0, 8.0, 2.0, 10.0, 12.0, 4.0, 14.0, 6.0, 3.0, 11.0, 1.0, 9.0, 15.0, 7.0, 13.0, 5.0);

uint hash_u(ivec2 p, uint s) {
	uint h = (uint(p.x) * 374761393u) ^ (uint(p.y) * 668265263u) ^ (s * 1442695041u);
	h = (h ^ (h >> 13u)) * 1274126177u;
	return h ^ (h >> 16u);
}

float hash01(ivec2 p, uint s) {
	return float(hash_u(p, s) >> 8u) / 16777216.0;
}

float vnoise(vec2 p, uint s) {
	vec2 fl = floor(p);
	ivec2 i = ivec2(fl);
	vec2 f = p - fl;
	vec2 u = f * f * (3.0 - 2.0 * f);
	float a = hash01(i, s);
	float b = hash01(i + ivec2(1, 0), s);
	float c = hash01(i + ivec2(0, 1), s);
	float d = hash01(i + ivec2(1, 1), s);
	return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
}

float bayer(ivec2 t) {
	return BAYER[(t.y & 3) * 4 + (t.x & 3)] / 16.0;
}

// Índice del dibujo de una capa en un texel (-1 = junta o grieta). La fila de la imagen crece hacia -z (como en el
// laboratorio, donde la diagonal (-1,+1) de la imagen es "hacia arriba" en pantalla).
int pattern(int layer, int v, ivec2 t) {
	ivec2 c = ivec2(layer * 128 + (t.x & 127), v * 128 + ((-t.y) & 127));
	return int(floor(texelFetch(patterns, c, 0).r * 255.0 / 50.0 + 0.5)) - 1;
}

vec3 palette(int v, int layer, int idx) {
	return (texelFetch(palettes, ivec2(clamp(idx, 0, 7), v * 5 + layer), 0).rgb);
}

vec4 ctrl(vec2 wp) {
	vec2 uv = ((wp - ctrl_origin) / ctrl_step + 0.5) / ctrl_size;
	return texture(ctrl_a, uv);
}

// Variante en un punto: entre las 4 muestras de alrededor elige una al azar según lo cerca que esté (borde punteado).
int variant_at(vec2 wp, float rnd_x, float rnd_y) {
	vec2 g = (wp - ctrl_origin) / ctrl_step;
	vec2 fl = floor(g);
	vec2 f = g - fl;
	ivec2 pick = ivec2(fl) + ivec2(f.x > rnd_x ? 1 : 0, f.y > rnd_y ? 1 : 0);
	int last = int(ctrl_size) - 1;
	pick = clamp(pick, ivec2(0), ivec2(last));
	return int(texelFetch(ctrl_b, pick, 0).r * 255.0 + 0.5);
}

// Capa (L), índice del dibujo (t) y cambio de tono (sh) de un texel. high = es montaña (se cubre).
void ground_cell(ivec2 tx, int v, bool high, out int L, out int t, out int sh) {
	vec2 wp = (vec2(tx) + 0.5) / density;
	vec4 e = v_edge[v];
	float bay = (bayer(tx) - 0.47) * e.y;
	float bite = (vnoise(wp * 3.3, 51u) - 0.5) * e.x;
	vec4 c = ctrl(wp);
	L = 0;
	if (c.g + bite * 0.22 + bay * 0.09 > 0.0) {
		L = 1;
	}
	float pv = c.a + bite * 0.7 + bay * 0.3;
	if (pv > -e.z && pv <= 0.0 && hash01(tx, 61u) < 0.85) {
		L = 1;
	}
	if (c.r + bite * 0.2 + bay * 0.08 > 0.0 && pv < -0.15) {
		L = 2;
	}
	if (pv > 0.0) {
		L = 3;
	}
	if (high) {
		L = int(v_more[v].y);
	}
	t = pattern(L, v, tx);
	if (t < 0) {
		// junta o grieta: entre las piedras del camino sale musgo, nieve... o tierra
		int fill = 0;
		if (L == 3 && vnoise(wp * 1.4, 71u) < e.w * 0.85 + 0.05 * bay) {
			fill = int(v_misc[v].y);
		}
		if (fill == 1) {
			L = 2;
			t = 1;
		} else if (fill == 2) {
			L = 0;
			t = 3;
		} else {
			L = 0;
			t = 0;
		}
	}
	float var = v_more[v].x;
	float m = c.b + bay * 0.05;
	sh = var > 0.0 ? (m > 0.64 - var * 0.1 ? 1 : (m < 0.36 + var * 0.1 ? -1 : 0)) : 0;
}

void vertex() {
	world_position = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	world_normal = (MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz;
}

void fragment() {
	if (occludes_player(world_position, INV_VIEW_MATRIX)) {
		discard;
	}
	vec3 n = normalize(world_normal);
	ivec2 tx = ivec2(floor(world_position.xz * density));
	vec2 wp = (vec2(tx) + 0.5) / density;
	float b0 = bayer(tx);
	// variante del texel (con el borde mordido por ruido y punteado)
	vec2 jitter = vec2(vnoise(wp * 0.9, 11u), vnoise(wp * 0.9, 12u)) - 0.5;
	int v = variant_at(wp + jitter * 1.2, fract(b0 + vnoise(wp * 2.3, 13u) * 0.6), fract(b0 * 7.0 + 0.31));
	v = clamp(v, 0, MAX_VARIANTS - 1);
	vec3 col;
	if (n.y < slope_threshold + (b0 - 0.5) * 0.1) {
		// ladera: el mismo suelo que cubre la montaña, proyectado de lado
		int cover = int(v_more[v].y);
		vec2 sc = abs(n.x) > abs(n.z) ? world_position.zy : world_position.xy;
		ivec2 st = ivec2(floor(sc * density));
		col = palette(v, cover, max(pattern(cover, v, ivec2(st.x, -st.y)), 0));
	} else {
		float dither = v_edge[v].y;
		bool high = world_position.y > cover_height + (b0 - 0.47) * dither * 0.25;
		int L;
		int t;
		int sh;
		ground_cell(tx, v, high, L, t, sh);
		int idx = t + (L == 3 ? 0 : sh);
		// relieve falso: lo alto proyecta una franja oscura hacia la cámara y tiene el canto de atrás iluminado
		float rim = v_misc[v].x;
		if (rim > 0.0) {
			int lb;
			int lf;
			int tb;
			int tf;
			int sb;
			int sf;
			ground_cell(tx + ivec2(-1, -1), v, high, lb, tb, sb);
			ground_cell(tx + ivec2(1, 1), v, high, lf, tf, sf);
			vec4 H = v_height[v];
			float h = H[L];
			if (H[lb] > h) {
				idx -= int(rim);
			} else if (H[lf] < h && h > 0.0) {
				idx += 1;
			}
		}
		col = palette(v, L, clamp(idx, 0, 4));
		// lo suelto (hojas, piedras): agrupado en manchas, una cosa como mucho por cada 3x3 texels
		vec4 misc = v_misc[v];
		if (misc.z > 0.5 && misc.w > 0.0) {
			ivec2 cell = ivec2(floor(vec2(tx) / 3.0));
			ivec2 anchor = cell * 3 + ivec2(int(hash01(cell, 92u) * 2.0), 1);
			vec2 awp = (vec2(anchor) + 0.5) / density;
			float clump = 0.2 + clamp((vnoise(awp / 4.0, 91u) * 0.6 + vnoise(awp / 2.0, 93u) * 0.4 - 0.42) * 4.0, 0.0, 0.8);
			if (hash01(cell, 94u) < misc.w * 0.108 * clump * 2.0 && !(L == 3 && hash01(cell, 95u) < 0.8)) {
				ivec2 rel = tx - anchor;
				int tones = int(v_more[v].z);
				int top = tones - 1;
				if (misc.z < 1.5) {
					// hoja: una de cinco formas de 1 a 3 texels
					int shape = int(hash01(cell, 96u) * 5.0);
					int ci = int(hash01(cell, 97u) * float(top));
					bool first = rel == ivec2(0, 0);
					bool part = first;
					if (shape == 0) {
						part = part || rel == ivec2(1, 1);
					} else if (shape == 1) {
						part = part || rel == ivec2(1, 0);
					} else if (shape == 2) {
						part = part || rel == ivec2(1, 0) || rel == ivec2(1, 1);
					} else if (shape == 4) {
						part = part || rel == ivec2(0, -1) || rel == ivec2(1, 0);
					}
					if (part) {
						col = palette(v, 4, clamp(first ? ci + 1 : ci, 0, top));
					}
				} else {
					// piedra: un texel claro, a veces uno oscuro al lado, y su sombra hacia la cámara
					if (rel == ivec2(0, 0)) {
						col = palette(v, 4, top - int(hash01(cell, 98u) * 2.0));
					} else if (rel == ivec2(1, 0) && hash01(cell, 99u) < 0.5) {
						col = palette(v, 4, 0);
					} else if (rel == ivec2(1, 1)) {
						col *= 0.36;
					}
				}
			}
		}
	}
	ALBEDO = col * day_gain();
	ROUGHNESS = 1.0;
}
