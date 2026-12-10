// Cuerpo común de fx_streak y fx_streak_top.

uniform float width = 0.06;
uniform vec4 hot_color : source_color = vec4(1.0, 1.0, 0.92, 1.0);
/** Parte de la cabeza que va en el color caliente. */
uniform float hot_head : hint_range(0.0, 1.0) = 0.45;
uniform float energy : hint_range(0.0, 4.0) = 1.0;
/** Tinte (se multiplica por el color de la partícula; en mallas sueltas es el color). */
uniform vec4 tint : source_color = vec4(1.0);
/** 1 = se apaga hacia la cola; 0 = igual en todo el largo (rayos). */
uniform float fade_along : hint_range(0.0, 1.0) = 1.0;
/** Ancho del centro caliente a lo ancho (0 = solo la cabeza). */
uniform float core : hint_range(0.0, 1.0) = 0.0;
/** Temblor del ancho (rayos). */
uniform float flicker : hint_range(0.0, 1.0) = 0.0;

void vertex() {
	vec3 axis = MODEL_MATRIX[1].xyz;
	float len = length(axis);
	axis /= max(len, 0.0001);
	vec3 center = MODEL_MATRIX[3].xyz;
	vec3 side = cross(axis, INV_VIEW_MATRIX[2].xyz);
	side = length(side) > 0.001 ? normalize(side) : INV_VIEW_MATRIX[0].xyz;
	float w = width * (1.0 + flicker * sin(TIME * 47.0 + VERTEX.y * 9.0));
	vec3 world = center + axis * VERTEX.y * len + side * VERTEX.x * w;
	POSITION = PROJECTION_MATRIX * VIEW_MATRIX * vec4(world, 1.0);
}

void fragment() {
	vec4 base = COLOR * tint;
	float along = UV.y; // 0 = cabeza (hacia donde vuela)
	float across = abs(UV.x * 2.0 - 1.0);
	float f = (1.0 - along * fade_along) * (1.0 - across * 0.6);
	if (f * 2.0 * base.a < fx_bayer(FRAGCOORD.xy)) {
		discard;
	}
	bool hot = along < hot_head * base.a || across < core;
	ALBEDO = (hot ? hot_color.rgb : (across > 0.7 ? base.rgb * 0.75 : base.rgb)) * energy;
	ALPHA = 1.0;
}
