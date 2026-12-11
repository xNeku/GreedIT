// Cuerpo común de magic_sprite y magic_sprite_top: dibujos de magia en 5 grises (assets/vfx/<elemento>/) que el
// juego colorea con la rampa del elemento. El gris dice el tono (#323232 = 1 ... #fafafa = 5), no la luz.
// Lo que cambia en cada efecto (fotograma, fundido, destello, revelado) son parámetros de instancia: un solo
// material vale para todas las copias. Los anima MagicSprite3D; las cintas (LightningArc3D) usan COLOR.a.

/** Rampa del elemento, de oscuro a blanco (la del rayo por defecto). */
uniform vec4 c1 : source_color = vec4(0.063, 0.129, 0.247, 1.0);
uniform vec4 c2 : source_color = vec4(0.122, 0.298, 0.525, 1.0);
uniform vec4 c3 : source_color = vec4(0.239, 0.561, 0.816, 1.0);
uniform vec4 c4 : source_color = vec4(0.561, 0.816, 0.961, 1.0);
uniform vec4 c5 : source_color = vec4(0.949, 0.984, 1.0, 1.0);
uniform sampler2D sprite : filter_nearest, repeat_enable, hint_default_transparent;
/** Rejilla de fotogramas del dibujo (en orden de lectura). */
uniform int hframes : hint_range(1, 16) = 1;
uniform int vframes : hint_range(1, 16) = 1;
/** Mira siempre a la cámara. Apagado = el quad queda como esté (calcos en el suelo). */
uniform bool billboard = true;
/** Cinta: UV.x se repite (tramos de rayo) y UV.y ya trae la fila de la variante. */
uniform bool tile_x = false;
/** Partículas (CPUParticles3D): cada una coge un dibujo al azar, gira y se apaga al final de su vida. */
uniform bool particles = false;
/** Metros que se acerca a la cámara (que no lo tape el cuerpo o el suelo; no cambia dónde se ve). */
uniform float lift = 0.0;
/** Calco que se revela por tonos (el blanco primero, el más oscuro al final) según `progress`. */
uniform bool reveal = false;
/** Lo recién revelado brilla en blanco y se enfría hasta este tono (1..5). */
uniform float reveal_rest : hint_range(1.0, 5.0) = 3.0;
/** Lo rápido que se enfría el frente revelado. */
uniform float reveal_cool : hint_range(0.5, 12.0) = 4.0;

instance uniform float frame = 0.0;
/** 1 = entero, 0 = desaparecido (se come con tramado). */
instance uniform float fade = 1.0;
/** Sube los tonos (destello del impacto). */
instance uniform float flash = 0.0;
instance uniform float progress = 1.0;

varying float v_frame;
varying float v_life;

void vertex() {
	float total = float(hframes * vframes);
	v_frame = frame;
	v_life = 0.0;
	float angle = 0.0;
	if (particles) {
		v_frame = floor(fract(float(INSTANCE_ID) * 0.6180339 + INSTANCE_CUSTOM.w * 7.31) * total);
		v_life = INSTANCE_CUSTOM.y;
		angle = INSTANCE_CUSTOM.x;
	}
	vec3 world;
	if (billboard) {
		vec3 center = MODEL_MATRIX[3].xyz;
		float sx = length(MODEL_MATRIX[0].xyz);
		float sy = length(MODEL_MATRIX[1].xyz);
		float c = cos(angle);
		float s = sin(angle);
		vec2 v = vec2(VERTEX.x * c - VERTEX.y * s, VERTEX.x * s + VERTEX.y * c);
		world = center + INV_VIEW_MATRIX[0].xyz * v.x * sx + INV_VIEW_MATRIX[1].xyz * v.y * sy;
	} else {
		world = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	}
	world += INV_VIEW_MATRIX[2].xyz * lift;
	POSITION = PROJECTION_MATRIX * VIEW_MATRIX * vec4(world, 1.0);
}

vec3 magic_ramp(float level) {
	if (level >= 4.5) {
		return c5.rgb;
	} else if (level >= 3.5) {
		return c4.rgb;
	} else if (level >= 2.5) {
		return c3.rgb;
	} else if (level >= 1.5) {
		return c2.rgb;
	}
	return c1.rgb;
}

void fragment() {
	vec2 uv;
	if (tile_x) {
		uv = vec2(fract(UV.x), UV.y);
	} else {
		float total = float(hframes * vframes);
		float f = clamp(floor(v_frame + 0.001), 0.0, total - 1.0);
		vec2 cell = vec2(mod(f, float(hframes)), floor(f / float(hframes)));
		uv = (cell + clamp(UV, vec2(0.0), vec2(0.9999))) / vec2(float(hframes), float(vframes));
	}
	vec4 texel = texture(sprite, uv);
	if (texel.a < 0.5) {
		discard;
	}
	float level = clamp(round(texel.r * 5.0), 1.0, 5.0);
	if (reveal) {
		float appear = (5.0 - level) / 4.0;
		if (progress < appear) {
			discard;
		}
		float age = clamp((progress - appear) * reveal_cool, 0.0, 1.0);
		level = mix(5.0, reveal_rest, age);
	}
	level = min(level + flash, 5.0);
	float a = fade * COLOR.a;
	if (particles) {
		a *= 1.0 - smoothstep(0.5, 1.0, v_life);
	}
	if (a < fx_bayer(FRAGCOORD.xy)) {
		discard;
	}
	ALBEDO = magic_ramp(level);
	ALPHA = 1.0;
}
