shader_type canvas_item;
// Líquido del orbe (vida / maná): remolino que gira despacio, nivel con oleaje y reflejos del cristal.
// Pixelado a la rejilla de la UI (`pixels` = lado del rectángulo en unidades) con una rampa de 5 tonos.
#include "res://src/ui/hud/pixel_ramp.gdshaderinc"

uniform float fill : hint_range(0.0, 1.0) = 1.0;
uniform float pixels = 70.0;
uniform vec4 c0 : source_color = vec4(0.11, 0.01, 0.02, 1.0);
uniform vec4 c1 : source_color = vec4(0.29, 0.04, 0.05, 1.0);
uniform vec4 c2 : source_color = vec4(0.55, 0.08, 0.09, 1.0);
uniform vec4 c3 : source_color = vec4(0.78, 0.19, 0.12, 1.0);
uniform vec4 c4 : source_color = vec4(0.94, 0.48, 0.29, 1.0);
uniform vec4 glass_color : source_color = vec4(0.04, 0.035, 0.045, 1.0);
uniform float swirl_speed = 0.22;
/// Destello al recibir daño o gastar (lo pone el HUD y baja solo).
uniform float flash = 0.0;

void fragment() {
	vec2 cell = floor(UV * pixels);
	vec2 p = (cell + 0.5) / pixels * 2.0 - 1.0;
	float r = length(p);
	if (r > 1.0) {
		discard;
	}
	float level = 1.0 - fill * 2.0;
	float calm = step(0.015, fill) * step(fill, 0.985);
	level += (sin(p.x * 5.0 + TIME * 2.2) * 0.035 + sin(p.x * 9.0 - TIME * 1.6) * 0.018) * calm;
	vec3 col;
	if (p.y >= level) {
		float a = TIME * swirl_speed;
		vec2 q = mat2(vec2(cos(a), sin(a)), vec2(-sin(a), cos(a))) * p;
		float tw = r * 2.6;
		q = mat2(vec2(cos(tw), sin(tw)), vec2(-sin(tw), cos(tw))) * q;
		float n = fbm(q * 2.1 + vec2(TIME * 0.12, -TIME * 0.05));
		float sphere = 1.0 - r * r * 0.7;
		float v = sphere * 0.5 + (n - 0.45) * 0.9 + 0.12 - (p.y - level) * 0.12;
		v += smoothstep(0.1, 0.0, p.y - level) * 0.35 * calm;
		v += flash * 0.45;
		col = ramp5(v, cell, c0.rgb, c1.rgb, c2.rgb, c3.rgb, c4.rgb);
	} else {
		col = glass_color.rgb * (0.8 + (1.0 - r) * 0.5);
		// reflejo vertical tenue en el cristal vacío
		col += vec3(0.05) * step(abs(p.x + 0.35), 0.07) * step(-0.6, p.y);
	}
	// sombra del borde (el cristal es una esfera)
	col *= mix(1.0, 0.3, smoothstep(0.74, 1.0, r));
	// reflejos del cristal: media luna arriba a la izquierda y un punto de luz
	float crescent = step(0.8, r) * step(r, 0.9) * step(p.x + p.y * 1.2, -0.75);
	col = mix(col, vec3(1.0), crescent * 0.28);
	float spark = step(length(p - vec2(-0.4, -0.44)), 0.085);
	col = mix(col, vec3(1.0), spark * 0.75);
	COLOR = vec4(col, 1.0);
}
