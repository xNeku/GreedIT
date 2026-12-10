shader_type spatial;
// Llama pixel art (partículas): lengua de fuego que sube, con ruido que se mueve y colores por bandas
// (blanco, amarillo, naranja, rojo y humo). INSTANCE_CUSTOM.y = vida: al envejecer se apaga hacia el rojo.
render_mode unshaded, cull_disabled, depth_draw_never, shadows_disabled, blend_mix, fog_disabled;

#include "res://src/combat/fx/shaders/fx_common.gdshaderinc"

uniform vec4 core : source_color = vec4(1.0, 0.98, 0.8, 1.0);
uniform vec4 mid : source_color = vec4(1.0, 0.78, 0.22, 1.0);
uniform vec4 outer : source_color = vec4(0.95, 0.38, 0.08, 1.0);
uniform vec4 ember : source_color = vec4(0.55, 0.1, 0.06, 1.0);
/** Cuánto se come el humo de la llama al final (0 = nada). */
uniform float smoke : hint_range(0.0, 1.0) = 0.25;
uniform vec4 smoke_color : source_color = vec4(0.16, 0.12, 0.12, 1.0);
uniform float flicker = 4.0;
uniform float energy : hint_range(0.0, 2.0) = 1.0;

varying float v_life;
varying float v_seed;

void vertex() {
	v_life = INSTANCE_CUSTOM.y;
	v_seed = fract(float(INSTANCE_ID) * 0.6180339);
	POSITION = fx_billboard(MODEL_MATRIX, INV_VIEW_MATRIX, VIEW_MATRIX, PROJECTION_MATRIX, VERTEX, 0.0);
}

void fragment() {
	vec2 p = vec2(UV.x * 2.0 - 1.0, 1.0 - UV.y * 2.0);
	float n = fx_noise(vec2(p.x * 3.0 + v_seed * 13.0, p.y * 2.5 - TIME * flicker));
	// lengua: ancha abajo, estrecha y temblorosa arriba
	vec2 q = vec2(p.x * (1.25 + max(p.y, 0.0) * 1.3) + (n - 0.5) * 0.5 * max(p.y + 0.3, 0.0), p.y * 0.85 + 0.2);
	float f = 1.0 - length(q) + (n - 0.5) * 0.45 - v_life * 0.75;
	if (f <= 0.0 || COLOR.a < fx_bayer(FRAGCOORD.xy)) {
		discard;
	}
	vec3 c = f > 0.55 ? core.rgb : f > 0.36 ? mid.rgb : f > 0.17 ? outer.rgb : ember.rgb;
	if (v_life > 1.0 - smoke && f < 0.2) {
		c = smoke_color.rgb;
	}
	ALBEDO = c * energy * COLOR.rgb;
}
