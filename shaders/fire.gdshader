shader_type spatial;
render_mode depth_draw_opaque, unshaded, shadows_disabled;

uniform sampler2D noise_tex;
uniform sampler2D gradient;
uniform float alpha : hint_range(0.0, 1.0, 0.1) = 0.3;
uniform vec2 speed = vec2(0.0, 1.0);

void vertex() {
	VERTEX += vec3(0.25, 0.1, 0.25) * texture(noise_tex, UV + TIME * speed).r * (1.0 - UV.y);
	VERTEX -= vec3(0.125, 0.05, 0.125);
}

void fragment() {
	vec2 uv = UV + TIME * speed;
	float noise = texture(noise_tex, uv).r;
	noise -= 1.0 - alpha - UV.y;
	noise = clamp(noise, 0.0, 1.0);
	ALBEDO = texture(gradient, vec2(noise, UV.y)).rgb;
	ALPHA = clamp(noise, 0.0, UV.y);
}
