shader_type canvas_item;
// Experiencia como un aro dorado alrededor del orbe de vida: se llena desde abajo en el sentido de las agujas.

uniform float fill : hint_range(0.0, 1.0) = 0.0;
uniform float flash : hint_range(0.0, 1.0) = 0.0;
uniform float inner = 0.86;
uniform float outer = 0.98;
uniform float segments = 20.0;
uniform vec4 fill_color : source_color = vec4(0.95, 0.72, 0.2, 1.0);
uniform vec4 back_color : source_color = vec4(0.06, 0.05, 0.05, 0.85);
uniform vec4 border_color : source_color = vec4(0.42, 0.33, 0.24, 1.0);

void fragment() {
	vec2 p = UV * 2.0 - 1.0;
	float r = length(p);
	if (r < inner || r > outer) {
		discard;
	}
	// ángulo 0 abajo, crece en el sentido de las agujas del reloj (0..1)
	float a = fract(atan(-p.x, p.y) / TAU + 1.0);
	vec4 col = back_color;
	if (a < fill) {
		col = fill_color;
		col.rgb *= 0.8 + 0.25 * (r - inner) / (outer - inner);
		float sweep = fract(TIME * 0.3);
		col.rgb += vec3(0.35) * smoothstep(0.04, 0.0, abs(a / max(fill, 0.001) - sweep));
	}
	if (fract(a * segments) < 0.06) {
		col.rgb *= 0.5;
	}
	col.rgb = mix(col.rgb, vec3(1.0, 0.95, 0.7), flash * 0.8);
	float t = (r - inner) / (outer - inner);
	if (t < 0.15 || t > 0.85) {
		col = border_color;
	}
	COLOR = col;
}
