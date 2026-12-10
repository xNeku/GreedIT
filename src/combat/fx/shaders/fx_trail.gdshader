shader_type spatial;
// Estela de un arma (WeaponTrail3D): UV.x = edad (0 nuevo, 1 viejo), UV.y = 0 en la base y 1 en la punta.
// COLOR = color del arma (alfa = fuerza). Borde de la punta caliente, cuerpo por bandas y cola deshilachada.
render_mode unshaded, cull_disabled, depth_draw_never, shadows_disabled, blend_mix, fog_disabled;

#include "res://src/combat/fx/shaders/fx_common.gdshaderinc"

uniform vec4 hot_color : source_color = vec4(1.0, 1.0, 0.95, 1.0);
uniform float energy : hint_range(0.0, 4.0) = 1.0;
/** Grosor del filo caliente de la punta (parte de la estela). */
uniform float edge : hint_range(0.0, 0.5) = 0.16;

void fragment() {
	float age = UV.x;
	float h = UV.y;
	// cola deshilachada en tiras a lo largo del filo; la parte de la base es más corta (forma de media luna)
	float strands = fx_hash(vec2(floor(h * 10.0), 3.0)) * 0.35;
	float reach = mix(0.35, 1.0, h) - strands;
	float f = 1.0 - age / max(reach, 0.05);
	float a = clamp(f * 3.0, 0.0, 1.0) * COLOR.a;
	if (f <= 0.0 || a < fx_bayer(FRAGCOORD.xy)) {
		discard;
	}
	vec3 c = COLOR.rgb * (f > 0.5 ? 1.0 : 0.72);
	if (h > 1.0 - edge && f > 0.35) {
		c = hot_color.rgb;
	}
	ALBEDO = c * energy;
	ALPHA = 1.0;
}
