shader_type canvas_item;

uniform float color_levels : hint_range(2.0, 256.0) = 8.0;
uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, filter_linear_mipmap;

void fragment() {

		vec4 color = texture(SCREEN_TEXTURE, SCREEN_UV);
		
	 color.rgb = floor(color.rgb * (color_levels - 1.0) + 0.5) / (color_levels - 1.0);
		
		COLOR = color;
}
