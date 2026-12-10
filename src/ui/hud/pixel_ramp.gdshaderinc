// Utilidades de los shaders de la interfaz: pixelado a la rejilla de la UI, rampa de 5 tonos con tramado
// (como el suelo y el kit de marcos) y ruido suave.

float bayer4(vec2 p) {
	int x = int(mod(p.x, 4.0));
	int y = int(mod(p.y, 4.0));
	float m[16] = float[16](0.0, 8.0, 2.0, 10.0, 12.0, 4.0, 14.0, 6.0, 3.0, 11.0, 1.0, 9.0, 15.0, 7.0, 13.0, 5.0);
	return (m[x + y * 4] + 0.5) / 16.0;
}

// v (0..1) -> uno de los 5 colores, con tramado entre tonos vecinos
vec3 ramp5(float v, vec2 cell, vec3 c0, vec3 c1, vec3 c2, vec3 c3, vec3 c4) {
	float t = clamp(v, 0.0, 1.0) * 4.0;
	float lo = floor(t);
	float idx = lo + step(bayer4(cell), t - lo);
	if (idx < 0.5) return c0;
	if (idx < 1.5) return c1;
	if (idx < 2.5) return c2;
	if (idx < 3.5) return c3;
	return c4;
}

float hash12(vec2 p) {
	vec3 p3 = fract(vec3(p.xyx) * 0.1031);
	p3 += dot(p3, p3.yzx + 33.33);
	return fract((p3.x + p3.y) * p3.z);
}

float vnoise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	float a = hash12(i);
	float b = hash12(i + vec2(1.0, 0.0));
	float c = hash12(i + vec2(0.0, 1.0));
	float d = hash12(i + vec2(1.0, 1.0));
	return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}

float fbm(vec2 p) {
	float v = 0.0;
	float a = 0.5;
	for (int i = 0; i < 4; i++) {
		v += vnoise(p) * a;
		p = p * 2.03 + vec2(1.7, 9.2);
		a *= 0.5;
	}
	return v;
}
