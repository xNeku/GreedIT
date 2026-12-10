shader_type canvas_item;
// Tubo de la experiencia: líquido morado que sube desde abajo, con burbujas, corriente y reflejo del cristal.
// Pixelado a la rejilla de la UI (`size` en unidades).
#include "res://src/ui/hud/pixel_ramp.gdshaderinc"

uniform float fill : hint_range(0.0, 1.0) = 0.5;
uniform vec2 size = vec2(10.0, 240.0);
uniform vec4 c0 : source_color = vec4(0.07, 0.02, 0.12, 1.0);
uniform vec4 c1 : source_color = vec4(0.18, 0.05, 0.29, 1.0);
uniform vec4 c2 : source_color = vec4(0.35, 0.11, 0.53, 1.0);
uniform vec4 c3 : source_color = vec4(0.56, 0.25, 0.78, 1.0);
uniform vec4 c4 : source_color = vec4(0.83, 0.6, 0.95, 1.0);
uniform vec4 glass_color : source_color = vec4(0.035, 0.03, 0.045, 1.0);
uniform float bubbles = 7.0;
uniform float flash = 0.0;

void fragment() {
	vec2 cell = floor(UV * size);
	vec2 uv = (cell + 0.5) / size;
	float h = 1.0 - uv.y; // 0 abajo, 1 arriba
	vec3 col = glass_color.rgb;
	float surface = fill + sin(TIME * 2.0 + cell.x * 0.9) * (0.6 / size.y);
	if (h <= surface) {
		float n = fbm(vec2(cell.x / 3.0 + TIME * 0.2, cell.y / 9.0 + TIME * 0.6));
		float side = abs(uv.x - 0.5) * 2.0;
		float v = 0.5 + (n - 0.5) * 0.7 - side * side * 0.35 + flash * 0.5;
		v += smoothstep(3.0 / size.y, 0.0, surface - h) * 0.4;
		// burbujas que suben
		for (float i = 0.0; i < 12.0; i += 1.0) {
			if (i >= bubbles) {
				break;
			}
			float bx = floor(hash12(vec2(i, 3.1)) * (size.x - 2.0)) + 1.0;
			float speed = 0.04 + hash12(vec2(i, 7.7)) * 0.05;
			float by = fract(hash12(vec2(i, 1.3)) + TIME * speed) * surface;
			float byc = floor((1.0 - by) * size.y);
			float d = abs(cell.x - bx) + abs(cell.y - byc);
			if (d < 0.5) {
				v += 0.5;
			} else if (d < 1.5 && hash12(vec2(i, 5.0)) > 0.5) {
				v += 0.25;
			}
		}
		col = ramp5(v, cell, c0.rgb, c1.rgb, c2.rgb, c3.rgb, c4.rgb);
	}
	// reflejo del cristal a la izquierda
	if (cell.x == 1.0) {
		col = mix(col, vec3(1.0), 0.18);
	}
	COLOR = vec4(col, 1.0);
}
