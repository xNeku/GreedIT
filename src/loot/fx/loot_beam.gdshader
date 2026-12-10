shader_type spatial;
// Haz de luz de un objeto raro: más fuerte abajo, se apaga hacia arriba, con bandas que suben y late un poco.
render_mode unshaded, blend_mix, cull_disabled, depth_draw_never, shadows_disabled, fog_disabled;

uniform vec4 color : source_color = vec4(1.0);
uniform float intensity = 1.2;
// Bandas que suben por el haz (cuántas y a qué velocidad).
uniform float bands = 5.0;
uniform float band_speed = 1.2;

void fragment() {
	float up = 1.0 - UV.y; // 0 abajo, 1 arriba
	float a = pow(1.0 - up, 1.1);
	// más denso en el centro que en los bordes del cilindro
	float core = pow(abs(dot(NORMAL, VIEW)), 2.0);
	a *= mix(0.35, 1.0, core);
	a *= 0.75 + 0.25 * step(0.5, fract(up * bands - TIME * band_speed));
	a *= 0.85 + 0.15 * sin(TIME * 3.0);
	ALBEDO = mix(color.rgb, vec3(1.0), core * 0.25 * (1.0 - up));
	ALPHA = clamp(a * intensity * 0.7, 0.0, 0.9);
}
