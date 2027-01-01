shader_type canvas_item;
group_uniforms Animation;
uniform float speed : hint_range(0.0, 3.0) = 0.35;
uniform float morph_strength : hint_range(0.0, 1.5) = 0.85;
uniform float zoom_pulse : hint_range(0.0, 0.4) = 0.12;
uniform float rotation_speed : hint_range(-1.0, 1.0) = 0.08;
group_uniforms Fractal;
uniform int max_iterations : hint_range(32, 256) = 96;
uniform float bailout : hint_range(2.0, 16.0) = 4.0;
uniform float power : hint_range(1.5, 8.0) = 2.0;
uniform vec2 julia_offset = vec2(-0.4, 0.6);
uniform float detail : hint_range(0.5, 3.0) = 1.35;
group_uniforms Colors;
uniform vec3 color_a : source_color = vec3(0.02, 0.05, 0.18);
uniform vec3 color_b : source_color = vec3(0.15, 0.45, 0.95);
uniform vec3 color_c : source_color = vec3(0.95, 0.35, 0.75);
uniform vec3 color_d : source_color = vec3(1.0, 0.85, 0.35);
uniform float color_speed : hint_range(0.0, 3.0) = 0.6;
uniform float color_contrast : hint_range(0.5, 3.0) = 1.6;
uniform float glow_strength : hint_range(0.0, 2.5) = 1.1;

group_uniforms Distortion;
uniform float warp_strength : hint_range(0.0, 1.2) = 0.45;
uniform float warp_frequency : hint_range(0.5, 6.0) = 2.4;
uniform float vignette : hint_range(0.0, 1.5) = 0.65;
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
		
		return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}
vec3 palette(float t) {
		t = fract(t);
		vec3 a = color_a;
		vec3 b = color_b;
		vec3 c = color_c;
		vec3 d = color_d;
		float s = smoothstep(0.0, 0.33, t) - smoothstep(0.33, 0.66, t);
		float s2 = smoothstep(0.33, 0.66, t) - smoothstep(0.66, 1.0, t);
		float s3 = smoothstep(0.66, 1.0, t);
		return a * (1.0 - s - s2 - s3) + b * s + c * s2 + d * s3;
}
void fragment() {
		vec2 uv = UV - 0.5;
		uv.x *= SCREEN_PIXEL_SIZE.y / SCREEN_PIXEL_SIZE.x;
		float t = TIME * speed;
		float zoom = 1.0 + sin(t * 0.37) * zoom_pulse;
		uv /= zoom;
		float angle = t * rotation_speed;
		float cs = cos(angle);
		float sn = sin(angle);
		uv = mat2(vec2(cs, -sn), vec2(sn, cs)) * uv;
		if (warp_strength > 0.001) {
				vec2 warp = vec2(
						noise(uv * warp_frequency + t * 0.15),
						noise(uv * warp_frequency + vec2(5.2, 1.3) + t * 0.11)
				);
				uv += (warp - 0.5) * warp_strength * 0.6;
		}
		float morph = sin(t * 0.23) * cos(t * 0.17) * morph_strength;
		vec2 c = julia_offset + vec2(
				sin(t * 0.31 + morph) * 0.28,
				cos(t * 0.27 - morph * 0.7) * 0.32
		);
		vec2 z = uv * detail;
		float iter = 0.0;
		for (int i = 0; i < max_iterations; i++) {
				float r = length(z);
				if (r > bailout) break;
				float theta = atan(z.y, z.x) * power;
				float rn = pow(r, power);
				z = vec2(cos(theta), sin(theta)) * rn + c;
				iter += 1.0;
		}
		float smooth_iter = iter;
		if (iter < float(max_iterations)) {
				float log_zn = log(length(z)) / power;
				float nu = log(log_zn / log(bailout)) / log(power);
				smooth_iter = iter + 1.0 - nu;
		}
		float normalized = smooth_iter / float(max_iterations);
		normalized = pow(normalized, color_contrast);
		float color_t = normalized * 3.5 + t * color_speed + length(uv) * 0.8;
		vec3 col = palette(color_t);
		float glow = exp(-normalized * 4.5) * glow_strength;
		col += vec3(0.4, 0.7, 1.0) * glow * 0.6;
		col += vec3(1.0, 0.5, 0.8) * pow(1.0 - normalized, 8.0) * 0.35;
		float vig = 1.0 - length(UV - 0.5) * vignette;
		vig = smoothstep(0.0, 1.0, vig);
		col *= vig;
		float brightness = dot(col, vec3(0.299, 0.587, 0.114));
		col += col * brightness * 0.25;
		COLOR = vec4(col, 1.0);
}
