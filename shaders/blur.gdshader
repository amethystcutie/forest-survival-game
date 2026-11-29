shader_type canvas_item;

uniform sampler2D filter;
uniform sampler2D filter2;
uniform float transition : hint_range(0.0, 1.0) = 0.0;
uniform float intensity : hint_range(0.0, 1.0) = 0.2;
uniform float blur : hint_range(0.0, 10.0) = 1.5;
uniform float opacity : hint_range(0.0, 1.0) = 1.0;
uniform sampler2D screen_tex : hint_screen_texture, filter_linear_mipmap;

void fragment() {
	COLOR = mix(texture(screen_tex, SCREEN_UV, blur), 
	mix(texture(filter, UV), texture(filter2, UV), transition), intensity);
	COLOR.a = opacity;
}
