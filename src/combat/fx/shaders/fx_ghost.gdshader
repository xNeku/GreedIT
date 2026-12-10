shader_type spatial;
// Fantasma (estela de la esquiva, carreras, teletransportes): silueta de un color con el borde más claro y fundido
// con tramado. `fade` lo pone GhostTrail3D (1 = recién hecho, 0 = desaparecido).
render_mode unshaded, cull_back, depth_draw_opaque, shadows_disabled, fog_disabled;

#include "res://src/combat/fx/shaders/fx_common.gdshaderinc"

uniform vec4 color : source_color = vec4(0.35, 0.75, 1.0, 1.0);
uniform vec4 rim_color : source_color = vec4(0.85, 1.0, 1.0, 1.0);
uniform float fade : hint_range(0.0, 1.0) = 1.0;
/** Cuánto borde claro (0 = nada). */
uniform float rim : hint_range(0.0, 1.0) = 0.45;

void fragment() {
	if (fade * 0.85 < fx_bayer(FRAGCOORD.xy)) {
		discard;
	}
	float edge = 1.0 - abs(dot(NORMAL, VIEW));
	ALBEDO = edge > 1.0 - rim ? rim_color.rgb : color.rgb;
}
