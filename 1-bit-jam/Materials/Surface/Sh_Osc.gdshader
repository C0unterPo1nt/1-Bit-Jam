shader_type spatial;

uniform float scale = 200.0;
uniform float rate = 10.0;
uniform float intensity = 1.0;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	SPECULAR = 0.0;
	float color = (sin(UV.x * scale + TIME * rate) + intensity) / 2.0;
	ALBEDO = vec3(color);
	// Called for every pixel the material is visible on.
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
