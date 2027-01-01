shader_type spatial;
render_mode cull_disabled; 
uniform sampler2D texture_albedo : source_color;
uniform float alpha_scissor_threshold : hint_range(0.0, 1.0) = 1;

uniform float sway_speed = 1.0;
uniform float sway_strength = 0.1;

void vertex() {
		float sway = sin(TIME * sway_speed + VERTEX.x + VERTEX.z) * sway_strength;
		VERTEX.x += sway * UV.y; 
}

void fragment() {
		vec4 tex = texture(texture_albedo, UV);
		ALBEDO = tex.rgb;
		ALPHA = tex.a;
		ALPHA_SCISSOR_THRESHOLD = alpha_scissor_threshold;
}
