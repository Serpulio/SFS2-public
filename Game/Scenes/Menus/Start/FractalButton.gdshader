shader_type canvas_item;
uniform vec4 color_dark : source_color = vec4(0.008, 0.0, 0.012, 1.0);
uniform vec4 color_red : source_color = vec4(0.85, 0.008, 0.035, 1.0);
uniform vec4 color_hot : source_color = vec4(1.0, 0.12, 0.16, 1.0);
uniform float intensity : hint_range(0.0, 1.0) = 0.9;
uniform float distortion : hint_range(0.0, 2.0) = 0.8;
uniform float rotation_speed : hint_range(-3.0, 3.0) = 0.25;
uniform float detail : hint_range(1.0, 20.0) = 8.0;
uniform float contrast : hint_range(0.1, 4.0) = 1.7;
uniform float noise_scale : hint_range(1.0, 30.0) = 12.0;
float hash(vec2 p) {
	return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}
float noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	float a = hash(i);
	float b = hash(i + vec2(1.0, 0.0));
	float c = hash(i + vec2(0.0, 1.0));
	float d = hash(i + vec2(1.0, 1.0));
	return mix(
		mix(a, b, f.x),
		mix(c, d, f.x),
		f.y
	);
}
float fbm(vec2 p) {
	float value = 0.0;
	float amplitude = 0.5;
	for (int i = 0; i < 5; i++) {
		value += noise(p) * amplitude;
		p = p * 2.03 + vec2(13.7, 7.1);
		amplitude *= 0.5;
	}
	return value;
}
void fragment() {
	vec2 p = UV - vec2(0.5);
	p.x *= SCREEN_PIXEL_SIZE.y / SCREEN_PIXEL_SIZE.x;
	float t = TIME * rotation_speed;
	float radius = length(p);
	float angle = atan(p.y, p.x);
	float warp1 = fbm(p * noise_scale + vec2(t, -t * 0.6));
	float warp2 = fbm(p * noise_scale * 1.7 - vec2(t * 0.7, t));
	vec2 warped = p;
	warped += vec2(
		warp1 - 0.5,
		warp2 - 0.5
	) * distortion * 0.24;
	float r = length(warped);
	float a = atan(warped.y, warped.x);
	float spiral1 = sin(a * detail + r * 35.0 - t * 2.0);
	float spiral2 = sin(a * (detail * 0.55) - r * 24.0 + t * 1.4);
	float radial = sin(r * 55.0 - t * 3.0 + warp1 * 8.0);
	float organic = fbm(
		warped * noise_scale * 1.3
		+ vec2(cos(t), sin(t)) * 1.5
	);
	float pattern = spiral1 * 0.27
		+ spiral2 * 0.20
		+ radial * 0.12
		+ (organic - 0.5) * 1.5;
	pattern += (warp1 - 0.5) * distortion;
	float veins = smoothstep(
		0.05,
		0.48,
		pattern * contrast + organic * 0.3
	);
	float hot = smoothstep(
		0.35,
		0.85,
		pattern + organic * 0.4
	);
	vec3 col = mix(color_dark.rgb, color_red.rgb, veins);
	col = mix(col, color_hot.rgb, hot * 0.65);
	float vignette = 1.0 - smoothstep(0.2, 0.8, radius);
	col *= 0.55 + vignette * 0.45;
	COLOR = vec4(
		mix(color_dark.rgb, col, intensity),
		1.0
	);
}
