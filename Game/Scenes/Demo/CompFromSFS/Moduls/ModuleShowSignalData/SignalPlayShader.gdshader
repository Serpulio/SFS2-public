/*
This is from SIgnal From Space 1
All rights reserved Serpulio
*/
shader_type canvas_item;
uniform float cutoff : hint_range(0.0, 1.0) = 0.0;
uniform float time;
const float FRACTAL_SPEED = 0.6;
const float ABERRATION_AMOUNT = 0.006;
uniform bool fractal_bw = false;
float hash(vec2 p) {
		return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453123);
}
vec3 fractal(vec2 uv) {
	vec2 z = uv * 2.0 - 1.0;
	float t = TIME * FRACTAL_SPEED;
		float accum =10.0;
		for (int i = 0; i < 7; i++) {
				float d = dot(z, z);
				z = abs(z) / max(d, 0.001) - 0.6;
				z += vec2(
						sin(t * 1.3 + float(i) * 2.0),
						cos(t * 1.7 + float(i) * 1.5)
				) * 0.2;
				accum += exp(-length(z) * 2.0);
		}
		vec3 col = vec3(
				sin(accum * 6.0 + t),
				sin(accum * 4.0 + t + 2.0),
				sin(accum * 8.0 + t + 4.0)
		);
		return col * 0.5 + 0.5;
}
void fragment() {
		vec2 uv = UV;
		float glitch_band = step(0.85, hash(vec2(floor(uv.y * 40.0), floor(time * 10.0))));
		float cutoff_glitched = cutoff + glitch_band * 0.03;
		float edge = smoothstep(cutoff_glitched - 0.01, cutoff_glitched, uv.y);
		float tear = step(0.9, hash(vec2(floor(uv.y * 60.0), floor(time * 6.0))));
		float x_shift = tear * 0.05;
		vec2 glitch_uv = uv;
		glitch_uv.x += x_shift;
		float shift = 0.003 + edge * 0.01;
		vec4 tex_r = texture(TEXTURE, glitch_uv + vec2(shift, 0.0));
		vec4 tex_g = texture(TEXTURE, glitch_uv);
		vec4 tex_b = texture(TEXTURE, glitch_uv - vec2(shift, 0.0));
		vec3 tex_col = vec3(tex_r.r, tex_g.g, tex_b.b);
		float stripes = step(0.7, sin(uv.y * 120.0 + time * 10.0));
		float break_mask = step(0.2, hash(vec2(floor(uv.y * 100.0), floor(time * 20.0))));
		vec3 img = tex_col;
		img *= break_mask;
		img += edge * 2.0;
		img *= mix(1.0, stripes, 0.2);
		vec2 f_uv = uv;
		f_uv.x += sin(f_uv.y * 10.0 + time * 2.0) * 0.1;
		f_uv.y += cos(f_uv.x * 8.0 + time * 1.5) * 0.1;
		vec3 f = fractal(f_uv);
		float pulse = sin(time * 5.0 + uv.y * 20.0) * 0.5 + 0.5;
		f *= mix(0.5, 1.5, pulse);
	if (fractal_bw) {
		float gray = dot(f, vec3(0.299, 0.587, 0.114)); // норм luminance
		f = vec3(gray);
	}
		float fade = smoothstep(
				cutoff_glitched - 0.04,
				cutoff_glitched + 0.3, 
				uv.y
		);
		vec3 final_col = mix(img, f, fade);
		COLOR = vec4(final_col, 1.0);
}
