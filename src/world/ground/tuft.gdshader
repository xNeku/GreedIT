shader_type spatial;
render_mode specular_disabled, cull_disabled;
// Matas de hierba: un cuadradito de 12x10 texels de cara a la cámara, con la luz de un suelo plano.
//   INSTANCE_CUSTOM.r = fila de la paleta (/255), .g = cuál de las tres matas (/255).

#include "res://assets/materials/world_light.gdshaderinc"

// Las tres matas en una tira de 36x10 (gris = índice de la rampa, alfa = hay mata).
uniform sampler2D tufts : filter_nearest;
// Paletas (sRGB): 8 columnas, una fila por variante.
uniform sampler2D palettes : filter_nearest;

varying flat ivec2 pick;

void vertex() {
	pick = ivec2(int(INSTANCE_CUSTOM.r * 255.0 + 0.5), int(INSTANCE_CUSTOM.g * 255.0 + 0.5));
	NORMAL = (VIEW_MATRIX * vec4(0.0, 1.0, 0.0, 0.0)).xyz;
}

void fragment() {
	ivec2 px = ivec2(clamp(floor(UV * vec2(12.0, 10.0)), vec2(0.0), vec2(11.0, 9.0)));
	vec4 t = texelFetch(tufts, ivec2(pick.y * 12 + px.x, px.y), 0);
	if (t.a < 0.5) {
		discard;
	}
	int id = clamp(int(floor(t.r * 255.0 / 50.0 + 0.5)) - 1, 0, 4);
	ALBEDO = (texelFetch(palettes, ivec2(id, pick.x), 0).rgb) * day_gain();
	ROUGHNESS = 1.0;
}
