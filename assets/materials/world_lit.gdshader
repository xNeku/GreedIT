shader_type spatial;
render_mode specular_disabled;
// Material de TODO el juego (lo pone el script de importación y los materiales hechos a mano).
// La luz (suave de día, por bandas de noche) y el recorte de lo que tapa al jugador están en world_light.gdshaderinc,
// que comparten el suelo, los árboles y las matas del mundo generado.

#include "res://assets/materials/world_light.gdshaderinc"

uniform vec4 albedo_color : source_color = vec4(1.0);
uniform sampler2D albedo_texture : source_color, filter_nearest_mipmap, hint_default_white;
// Multiplica por el color de cada vértice.
uniform bool use_vertex_color = false;

varying vec3 world_position;

void vertex() {
	world_position = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	if (occludes_player(world_position, INV_VIEW_MATRIX)) {
		discard;
	}
	vec4 c = texture(albedo_texture, UV) * albedo_color;
	if (use_vertex_color) {
		c *= COLOR;
	}
	ALBEDO = c.rgb;
	ALPHA = c.a;
	ALPHA_SCISSOR_THRESHOLD = 0.5;
	ROUGHNESS = 1.0;
}
