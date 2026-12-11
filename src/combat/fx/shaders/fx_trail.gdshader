shader_type spatial;
// Estela de un arma (WeaponTrail3D): UV.x = edad (0 nuevo, 1 viejo), UV.y = 0 en la base y 1 en la punta.
// COLOR = color del arma (alfa = fuerza). Borde de la punta caliente, cuerpo por bandas y cola deshilachada.
render_mode unshaded, cull_disabled, depth_draw_never, shadows_disabled, blend_mix, fog_disabled;

#include "res://src/combat/fx/shaders/fx_common.gdshaderinc"

uniform vec4 hot_color : source_color = vec4(1.0, 1.0, 0.95, 1.0);
uniform float energy : hint_range(0.0, 4.0) = 1.0;
/** Grosor del filo caliente de la punta (parte de la estela). */
uniform float edge : hint_range(0.0, 0.5) = 0.16;
/** Estela dibujada (p. ej. la de rayo, R12): un dibujo en 5 grises estirado a lo largo de la estela (la derecha
 * = la hoja, lo nuevo; la izquierda = la cola). El gris elige el tono de una rampa sacada del color del arma. */
uniform bool use_sprite = false;
uniform sampler2D sprite : filter_nearest, repeat_disable;
/** Fotogramas en vertical del dibujo (se cambia de uno a otro cada `sprite_swap` s; 1 = uno solo). */
uniform int sprite_rows = 1;
uniform float sprite_swap = 0.06;
/** Parte de la estela (desde la punta) que ocupa el dibujo. */
uniform float sprite_band : hint_range(0.05, 1.0) = 0.5;

vec3 trail_ramp(vec3 base, int level) {
	if (level <= 1) return base * 0.3;
	if (level == 2) return base * 0.6;
	if (level == 3) return base;
	if (level == 4) return mix(base, vec3(1.0), 0.5);
	return mix(base, vec3(1.0), 0.88);
}

void fragment() {
	float age = UV.x;
	float h = UV.y;
	// cola deshilachada en tiras a lo largo del filo; la parte de la base es más corta (forma de media luna)
	float strands = fx_hash(vec2(floor(h * 10.0), 3.0)) * 0.35;
	float reach = mix(0.35, 1.0, h) - strands;
	float f = 1.0 - age / max(reach, 0.05);
	float a = clamp(f * 3.0, 0.0, 1.0) * COLOR.a;
	bool body = f > 0.0 && a >= fx_bayer(FRAGCOORD.xy);
	vec3 c = COLOR.rgb * (f > 0.5 ? 1.0 : 0.72);
	if (h > 1.0 - edge && f > 0.35) {
		c = hot_color.rgb;
	}
	if (use_sprite) {
		// el rayo va pegado al filo (franja `sprite_band` de la punta) y deja la estela de color debajo
		c = COLOR.rgb * (f > 0.5 ? 0.72 : 0.5);
		float band = (1.0 - h) / max(sprite_band, 0.01);
		if (band <= 1.0 && age < 1.0) {
			float row = mod(floor(TIME / max(sprite_swap, 0.01)), float(max(sprite_rows, 1)));
			vec4 tex = texture(sprite, vec2(1.0 - age, (row + band) / float(max(sprite_rows, 1))));
			if (tex.a > 0.5 && clamp((1.0 - age) * 4.0, 0.0, 1.0) * COLOR.a >= fx_bayer(FRAGCOORD.xy)) {
				c = trail_ramp(COLOR.rgb, int(clamp(round(tex.r * 5.0), 1.0, 5.0)));
				body = true;
			}
		}
	}
	if (!body) {
		discard;
	}
	ALBEDO = c * energy;
	ALPHA = 1.0;
}
