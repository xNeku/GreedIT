shader_type spatial;
// Anillo de luz en el suelo bajo un objeto raro (en un plano de 1x1 m que se escala).
render_mode unshaded, blend_mix, cull_disabled, depth_draw_never, shadows_disabled, fog_disabled;

uniform vec4 color : source_color = vec4(1.0);
uniform float intensity = 1.0;

void fragment() {
	vec2 p = UV * 2.0 - 1.0;
	float r = length(p);
	float ring = 1.0 - smoothstep(0.0, 0.12, abs(r - 0.8));
	float inside = (1.0 - smoothstep(0.0, 0.85, r)) * 0.35;
	float a = (ring + inside) * step(r, 1.0) * (0.8 + 0.2 * sin(TIME * 4.0));
	ALBEDO = color.rgb;
	ALPHA = clamp(a * intensity * 0.85, 0.0, 1.0);
}
