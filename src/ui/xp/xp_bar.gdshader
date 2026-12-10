shader_type canvas_item;
// Barra de experiencia: relleno dorado por tramos, con un brillo que la recorre y un destello al subir de nivel.

uniform float fill : hint_range(0.0, 1.0) = 0.0;
uniform float flash : hint_range(0.0, 1.0) = 0.0;
// Tramos (rayitas) en que se divide la barra.
uniform float segments = 10.0;
uniform vec4 fill_color : source_color = vec4(0.95, 0.72, 0.2, 1.0);
uniform vec4 fill_dark : source_color = vec4(0.55, 0.32, 0.06, 1.0);
uniform vec4 back_color : source_color = vec4(0.06, 0.05, 0.05, 0.85);
uniform vec4 border_color : source_color = vec4(0.42, 0.33, 0.24, 1.0);

void fragment() {
	vec4 col = back_color;
	if (UV.x < fill) {
		col = mix(fill_dark, fill_color, smoothstep(1.0, 0.25, UV.y));
		// brillo que recorre lo lleno
		float sweep = fract(TIME * 0.35);
		col.rgb += vec3(0.35) * smoothstep(0.06, 0.0, abs(UV.x / max(fill, 0.001) - sweep)) ;
	}
	// rayitas de los tramos
	float seg = fract(UV.x * segments);
	if (seg < fwidth(UV.x) * segments * 1.5 && UV.x > 0.01) {
		col.rgb *= 0.45;
	}
	col.rgb = mix(col.rgb, vec3(1.0, 0.95, 0.7), flash * 0.8);
	// marco
	vec2 edge = min(UV, 1.0 - UV);
	if (edge.y < fwidth(UV.y) * 1.5 || edge.x < fwidth(UV.x) * 1.5) {
		col = border_color;
	}
	COLOR = col;
}
