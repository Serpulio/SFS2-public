shader_type sky;
group_uniforms General;
uniform vec3 sky_color : source_color = vec3(0.003, 0.004, 0.015);
uniform float brightness : hint_range(0.0, 10.0, 0.05) = 1.0;
uniform float exposure : hint_range(0.1, 5.0, 0.05) = 1.0;
group_uniforms Distribution;
uniform float star_density : hint_range(5.0, 250.0, 1.0) = 100.0;
uniform float star_threshold : hint_range(0.0, 0.99, 0.01) = 0.65;
uniform float star_size : hint_range(0.001, 0.15, 0.001) = 0.025;
uniform float star_size_randomness : hint_range(0.0, 1.0, 0.01) = 0.8;
uniform float star_brightness_randomness : hint_range(0.0, 1.0, 0.01) = 0.8;
group_uniforms Colors;
uniform vec3 star_color : source_color = vec3(0.8, 0.85, 1.0);
uniform vec3 blue_star_color : source_color = vec3(0.3, 0.5, 1.0);
uniform vec3 red_star_color : source_color = vec3(1.0, 0.35, 0.25);
uniform float colored_star_amount : hint_range(0.0, 1.0, 0.01) = 0.4;
uniform float color_variation : hint_range(0.0, 1.0, 0.01) = 0.8;
group_uniforms Clusters;
uniform float cluster_strength : hint_range(0.0, 1.0, 0.01) = 0.7;
uniform float cluster_scale : hint_range(0.1, 10.0, 0.1) = 2.0;
uniform float cluster_contrast : hint_range(0.1, 3.0, 0.1) = 1.5;
group_uniforms Motion;
uniform float movement_speed : hint_range(0.0, 2.0, 0.01) = 0.03;
uniform vec3 movement_direction = vec3(0.0, 1.0, 0.0);
uniform float twinkle_speed : hint_range(0.0, 10.0, 0.1) = 1.5;
uniform float twinkle_amount : hint_range(0.0, 1.0, 0.01) = 0.12;
group_uniforms Shooting_Stars;
uniform bool enable_shooting_stars = true;
uniform int shooting_star_count : hint_range(1, 24, 1) = 8;
uniform float shooting_frequency : hint_range(0.15, 5.0, 0.05) = 1.1;
uniform float shooting_speed : hint_range(0.4, 8.0, 0.05) = 2.4;
uniform float trail_length : hint_range(0.04, 0.7, 0.01) = 0.32;
uniform float trail_thickness : hint_range(0.001, 0.025, 0.0005) = 0.0065;
uniform float trail_taper : hint_range(0.0, 1.0, 0.01) = 0.85;
uniform float head_size_mult : hint_range(0.5, 3.0, 0.05) = 1.4;
uniform float shooting_brightness : hint_range(0.5, 25.0, 0.1) = 7.5;
uniform vec3 shooting_color : source_color = vec3(0.92, 0.96, 1.0);
uniform float fall_angle : hint_range(0.0, 1.0, 0.01) = 0.72;
uniform float shooting_randomness : hint_range(0.0, 1.0, 0.01) = 0.75;
uniform float path_spread : hint_range(0.0, 1.5, 0.05) = 0.9;
float hash21(vec2 p) {
	p = fract(p * vec2(123.34, 456.21));
	p += dot(p, p + 45.32);
	return fract(p.x * p.y);
}
float hash31(vec3 p) {
	p = fract(p * 0.1031);
	p += dot(p, p.yzx + 33.33);
	return fract((p.x + p.y) * p.z);
}
vec3 hash33(vec3 p) {
	p = fract(p * vec3(0.1031, 0.1030, 0.0973));
	p += dot(p, p.yxz + 33.33);
	return fract((p.xxy + p.yxx) * p.zyx);
}
float noise2(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	float a = hash21(i);
	float b = hash21(i + vec2(1.0, 0.0));
	float c = hash21(i + vec2(0.0, 1.0));
	float d = hash21(i + vec2(1.0, 1.0));
	return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}
vec2 voronoi3(vec3 x) {
	vec3 p = floor(x);
	vec3 f = fract(x);
	float res = 8.0;
	float id = 0.0;
	for (int k = -1; k <= 1; k++)
	for (int j = -1; j <= 1; j++)
	for (int i = -1; i <= 1; i++) {
		vec3 b = vec3(float(i), float(j), float(k));
		vec3 r = b - f + hash33(p + b);
		float d = dot(r, r);
		if (d < res) {
			res = d;
			id = dot(p + b, vec3(1.0, 57.0, 113.0));
		}
	}
	return vec2(sqrt(res), id);
}
vec3 rotate_around_axis(vec3 v, vec3 axis, float angle) {
	axis = normalize(axis);
	float s = sin(angle);
	float c = cos(angle);
	return v * c + cross(axis, v) * s + axis * dot(axis, v) * (1.0 - c);
}
vec3 process_regular_stars(vec3 dir) {
	vec3 col = vec3(0.0);
	float longitude = atan(dir.z, dir.x);
	float latitude  = asin(clamp(dir.y, -1.0, 1.0));
	vec2 uv = vec2(longitude * 0.1591549 + 0.5, latitude * 0.3183099 + 0.5);
	float cluster_noise = noise2(uv * cluster_scale * 12.0);
	float cluster_mask = mix(
		1.0,
		smoothstep(0.2, 0.8, cluster_noise) * cluster_contrast,
		cluster_strength
	);
	cluster_mask = clamp(cluster_mask, 0.0, 2.0);
	for (int layer = 0; layer < 3; layer++) {
		float layer_id = float(layer);
		float scale = star_density * (0.55 + layer_id * 0.55);
		vec2 v = voronoi3(dir * scale + layer_id * 19.7);
		float dist = v.x;
		float cell_id = v.y;
		float random_value = hash31(vec3(cell_id, layer_id, 7.3));
		float density_threshold = clamp(
			star_threshold - cluster_mask * cluster_strength * 0.18,
			0.0, 0.99
		);
		if (random_value > density_threshold) {
			float size_random = hash31(vec3(cell_id, 19.7, layer_id));
			float size = star_size * mix(
				1.0 - star_size_randomness,
				1.0 + star_size_randomness,
				size_random
			) * (1.0 - layer_id * 0.22);
			float star = 1.0 - smoothstep(size * 0.12, size, dist);
			float random_brightness = hash31(vec3(cell_id, 127.41, layer_id));
			float star_power = mix(
				1.0 - star_brightness_randomness,
				1.0 + star_brightness_randomness,
				random_brightness
			);
			float color_random = hash31(vec3(cell_id, 53.27, layer_id));
			vec3 chosen_color = star_color;
			if (color_random < colored_star_amount * 0.5) {
				chosen_color = mix(star_color, blue_star_color, color_variation);
			} else if (color_random > 1.0 - colored_star_amount * 0.5) {
				chosen_color = mix(star_color, red_star_color, color_variation);
			}
			float twinkle_phase = hash31(vec3(cell_id, 91.13, layer_id)) * 6.2831853;
			float twinkle = 1.0 - twinkle_amount * 0.5
				+ sin(TIME * twinkle_speed + twinkle_phase) * twinkle_amount * 0.5;
			col += chosen_color * star * star_power * twinkle * cluster_mask;
		}
	}
	return col * brightness * exposure;
}
float single_shooting_star(vec3 view_dir, float seed, float global_time) {
	vec3 rnd = hash33(vec3(seed * 19.1, seed * 73.3, seed * 5.7));
	vec3 start = normalize(vec3(
		(rnd.x * 2.0 - 1.0) * (0.6 + path_spread * 0.8),
		0.25 + rnd.y * 0.75,
		(rnd.z * 2.0 - 1.0) * (0.6 + path_spread * 0.8)
	));
	vec3 preferred = normalize(mix(
		vec3(rnd.x * 2.0 - 1.0, -0.15, rnd.z * 2.0 - 1.0),
		vec3((rnd.x - 0.5) * 1.6, -1.0, (rnd.z - 0.5) * 1.6),
		fall_angle
	));
	vec3 fall_dir = normalize(mix(
		preferred,
		normalize(rnd * 2.0 - 1.0),
		shooting_randomness * 0.85
	));
	fall_dir = normalize(fall_dir + (hash33(rnd + 11.3) * 2.0 - 1.0) * path_spread * 0.35);
	float lifetime = 0.65 + rnd.x * 1.1;
	float cycle = lifetime / max(shooting_frequency, 0.05);
	float local_t = mod(global_time + seed * 41.3, cycle);
	float progress = local_t / lifetime;
	if (progress > 1.0) return 0.0;
	float max_travel = 0.50 + trail_length * 1.1;
	float travel = progress * max_travel;
	vec3 head = normalize(start + fall_dir * travel);
	float trail_start = max(travel - trail_length * 0.65, 0.0);
	vec3 tail = normalize(start + fall_dir * trail_start);
	vec3 line = head - tail;
	float line_len2 = max(dot(line, line), 1e-6);
	float t_proj = clamp(dot(view_dir - tail, line) / line_len2, 0.0, 1.0);
	vec3 closest = tail + line * t_proj;
	float dist = length(cross(view_dir, closest));
	float along = t_proj;
	float taper = mix(1.0 - trail_taper, 1.0, along);
	float thick = trail_thickness * taper * (0.75 + rnd.y * 0.5);
	float head_thick = thick * mix(1.0, head_size_mult, smoothstep(0.7, 1.0, along));
	float core = 1.0 - smoothstep(0.0, head_thick, dist);
	float glow = 1.0 - smoothstep(0.0, head_thick * 2.8, dist);
	float head_boost = mix(0.25, 1.6, pow(along, 1.4));
	float fade = sin(progress * 3.14159265);
	fade *= smoothstep(0.0, 0.1, progress) * smoothstep(1.0, 0.78, progress);
	float intensity = (core * 2.4 + glow * 0.5) * head_boost * fade;
	intensity *= (0.6 + rnd.z * 0.8);
	return max(intensity, 0.0);
}
vec3 process_shooting_stars(vec3 dir) {
	if (!enable_shooting_stars || shooting_star_count <= 0) {
		return vec3(0.0);
	}
	vec3 col = vec3(0.0);
	float t = TIME * shooting_speed;
	for (int i = 0; i < 24; i++) {
		if (i >= shooting_star_count) break;
		float seed = float(i) * 19.73 + 3.1415;
		float intensity = single_shooting_star(dir, seed, t);
		col += shooting_color * intensity;
	}
	return col * shooting_brightness * exposure;
}
void sky() {
	vec3 dir = normalize(EYEDIR);
	if (movement_speed > 0.0001) {
		float angle = TIME * movement_speed * 0.04;
		dir = rotate_around_axis(dir, movement_direction, angle);
	}
	vec3 col = sky_color;
	col += process_regular_stars(dir);
	col += process_shooting_stars(dir);
	COLOR = col;
}
