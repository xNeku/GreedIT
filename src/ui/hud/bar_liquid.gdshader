shader_type canvas_item;
// Relleno de las barras del HUD (estamina, combo): líquido que fluye, borde de avance brillante, rastro de lo
// recién gastado (`ghost`) y divisiones opcionales. Pixelado a la rejilla de la UI (`size` en unidades).
#include "res://src/ui/hud/pixel_ramp.gdshaderinc"

uniform float fill : hint_range(0.0, 1.0) = 1.0;
/// Lo que había hace un momento (se ve más pálido y se va vaciando).
uniform float ghost : hint_range(0.0, 1.0) = 0.0;
uniform vec2 size = vec2(200.0, 6.0);
uniform vec4 c0 : source_color = vec4(0.02, 0.09, 0.04, 1.0);
uniform vec4 c1 : source_color = vec4(0.06, 0.23, 0.08, 1.0);
uniform vec4 c2 : source_color = vec4(0.12, 0.42, 0.13, 1.0);
uniform vec4 c3 : source_color = vec4(0.26, 0.64, 0.23, 1.0);
uniform vec4 c4 : source_color = vec4(0.65, 0.86, 0.45, 1.0);
uniform vec4 empty_color : source_color = vec4(0.03, 0.028, 0.026, 1.0);
/// Divisiones (0 = ninguna).
uniform float segments = 0.0;
uniform float flow_speed = 3.0;
uniform float flash = 0.0;

void fragment() {
	vec2 cell = floor(UV * size);
	vec2 uv = (cell + 0.5) / size;
	vec3 col = empty_color.rgb * (1.0 + uv.y * 0.4);
	float n = fbm(vec2(cell.x / 6.0 - TIME * flow_speed, cell.y / 2.0 + TIME * 0.3));
	float v = 0.62 - (uv.y - 0.5) * 0.55 + (n - 0.5) * 0.5 + flash * 0.5;
	if (cell.y < 0.5) {
		v += 0.25;
	}
	if (uv.x <= fill) {
		v += step(fill * size.x - 1.0, cell.x) * 0.45;
		col = ramp5(v, cell, c0.rgb, c1.rgb, c2.rgb, c3.rgb, c4.rgb);
	} else if (uv.x <= ghost) {
		col = mix(empty_color.rgb, ramp5(0.55, cell, c0.rgb, c1.rgb, c2.rgb, c3.rgb, c4.rgb), 0.45);
	}
	if (segments > 0.5) {
		float seg_w = size.x / segments;
		if (mod(cell.x + 1.0, seg_w) < 1.0 && cell.x < size.x - 2.0) {
			col *= 0.35;
		}
	}
	COLOR = vec4(col, 1.0);
}
