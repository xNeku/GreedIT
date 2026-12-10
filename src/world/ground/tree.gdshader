shader_type spatial;
render_mode specular_disabled;
// Árboles y cactus por código (TreeBuilder): mallas low poly de caras planas pintadas con dibujos pixel art
// proyectados desde el mundo, con la misma densidad que el suelo (como en el laboratorio de suelos).
//   UV.x del vértice = dibujo (0 corteza, 1 hojas, 2 agujas, 3 costillas de cactus) / 4
//   UV.y del vértice = 0 usa la rampa de la madera, 1 la del follaje
//   INSTANCE_CUSTOM (MultiMesh) = fila de la paleta de la madera, del follaje (/255) y si lleva nieve encima.

#include "res://assets/materials/world_light.gdshaderinc"

// Los cuatro dibujos en una tira de 512x128 (tools/gen_ground.py).
uniform sampler2D patterns : filter_nearest;
// Paletas (sRGB): 8 columnas (5 tonos + nieve), una fila por rampa.
uniform sampler2D palettes : filter_nearest;
uniform float density = 24.0;

varying vec3 world_position;
varying vec3 world_normal;
varying vec3 tree_rows;
varying vec2 part;

float h21(vec2 p) {
	return fract(sin(dot(mod(p, 1024.0), vec2(127.1, 311.7))) * 43758.5453);
}

void vertex() {
	world_position = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	world_normal = (MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz;
	tree_rows = INSTANCE_CUSTOM.rgb;
	part = UV;
}

void fragment() {
	if (occludes_player(world_position, INV_VIEW_MATRIX)) {
		discard;
	}
	vec3 n = normalize(world_normal);
	vec3 a = abs(n);
	vec2 sc = (a.y > a.x && a.y > a.z) ? world_position.xz : (a.x > a.z ? world_position.zy : world_position.xy);
	ivec2 st = ivec2(floor(sc * density));
	int kind = int(part.x * 4.0 + 0.5);
	float v = texelFetch(patterns, ivec2(kind * 128 + (st.x & 127), (-st.y) & 127), 0).r;
	int id = clamp(int(floor(v * 255.0 / 50.0 + 0.5)) - 1, 0, 4);
	float snow = kind == 2 ? 0.67 : 0.6;
	if (tree_rows.b > 0.5 && n.y > snow + (h21(vec2(st)) - 0.5) * 0.25) {
		id = 5;
	}
	int row = int((part.y > 0.5 ? tree_rows.g : tree_rows.r) * 255.0 + 0.5);
	ALBEDO = (texelFetch(palettes, ivec2(id, row), 0).rgb) * day_gain();
	ROUGHNESS = 1.0;
}
