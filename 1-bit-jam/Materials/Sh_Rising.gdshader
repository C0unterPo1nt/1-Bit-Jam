shader_type spatial;
render_mode unshaded;

uniform sampler2D noise_texture : source_color, filter_nearest, repeat_enable;

uniform float scale = 5.0;
uniform float rate = 1.0;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	// Called for every pixel the material is visible on.
	SPECULAR = 0.0;
	vec3 noise_sample = texture(noise_texture, (UV + vec2(0.0,TIME/10.0 * rate))/scale).xyz;
	ALBEDO = ceil(noise_sample);
	ALPHA = noise_sample.x * 2.0 - (0.5-UV.y) * 5.0;
}

//void light() {
	// Called for every pixel for every light affecting the material.
	// Uncomment to replace the default light processing function with this one.
//}
