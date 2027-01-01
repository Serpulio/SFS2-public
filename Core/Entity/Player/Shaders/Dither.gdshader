shader_type canvas_item;

uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, filter_linear_mipmap;
uniform float dither_size : hint_range(1.0, 10.0) = 4.0;
uniform float color_depth : hint_range(1.0, 32.0) = 8.0; 
uniform float radius : hint_range(0.0, 1.0) = 0.5;     
uniform float smoothness : hint_range(0.0, 1.0) = 0.1;  

const mat4 bayer_matrix = mat4(
		vec4( 0.0,  8.0,  2.0, 10.0),
		vec4(12.0,  4.0, 14.0,  6.0),
		vec4( 3.0, 11.0,  1.0,  9.0),
		vec4(15.0,  7.0, 13.0,  5.0)
) / 16.0;

void fragment() {

		vec4 screen_color = texture(SCREEN_TEXTURE, SCREEN_UV);

		vec2 central_uv = SCREEN_UV - vec2(0.5);
		float dist = length(central_uv);
		float mask = 1.0 - smoothstep(radius, radius + smoothness, dist);

		ivec2 dither_pos = ivec2(FRAGCOORD.xy / dither_size) % 4;
		float threshold = bayer_matrix[dither_pos.x][dither_pos.y];
		
	 vec3 dithered_color = floor(screen_color.rgb * color_depth + threshold) / color_depth;
		
		COLOR = vec4(dithered_color, screen_color.a * mask);
		
}
