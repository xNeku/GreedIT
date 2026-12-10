shader_type spatial;
// Grieta del suelo de un golpe fuerte (quad plano, `life` lo anima su escena): cráter oscuro y grietas que salen
// en estrella, con un brillo caliente opcional dentro que se apaga antes.
render_mode unshaded, cull_disabled, depth_draw_never, shadows_disabled, blend_mix, fog_disabled;

#include "res://src/combat/fx/shaders/fx_common.gdshaderinc"

uniform vec4 crack_color : source_color = vec4(0.11, 0.08, 0.07, 1.0);
uniform vec4 rim_color : source_color = vec4(0.32, 0.25, 0.2, 1.0);
uniform vec4 glow_color : source_color = vec4(1.0, 0.6, 0.2, 1.0);
/** 0 = sin brillo dentro de las grietas. */
uniform float glow : hint_range(0.0, 1.0) = 0.0;
uniform int cracks : hint_range(3, 16) = 9;
uniform float life : hint_range(0.0, 1.0) = 0.0;
uniform float seed = 0.0;

void fragment() {
	vec2 p = UV * 2.0 - 1.0;
	float r = length(p);
	float a = atan(p.y, p.x) / 6.2831853 + 0.5;
	// grietas: rayos que se tuercen con el radio y se afinan hacia fuera
	float k = a * float(cracks) + (fx_noise(vec2(r * 5.0, seed * 7.0)) - 0.5) * 0.9 + seed;
	float id = floor(k);
	float reach = 0.45 + fx_hash(vec2(id, seed)) * 0.55;
	float line = abs(fract(k) - 0.5) * 2.0;
	float width = 0.1 * (1.0 - r / reach);
	bool crack = r < reach && line > 1.0 - width * 2.0;
	bool crater = r < 0.13 + fx_noise(p * 6.0 + seed) * 0.06;
	bool rim = !crater && !crack && r < 0.2 + fx_noise(p * 5.0 - seed) * 0.06;
	if (!(crack || crater || rim)) {
		discard;
	}
	// se va borrando de fuera hacia dentro y con trama
	float keep = 1.0 - life;
	if (keep * 1.4 - r * 0.6 < fx_bayer(FRAGCOORD.xy)) {
		discard;
	}
	vec3 c = rim ? rim_color.rgb : crack_color.rgb;
	if (glow > 0.0 && crack && life < glow * (1.0 - r) && line > 1.0 - width) {
		c = glow_color.rgb;
	}
	ALBEDO = c;
}
