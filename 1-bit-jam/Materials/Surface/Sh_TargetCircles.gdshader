shader_type spatial;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	SPECULAR = 0.0;
	// Called for every pixel the material is visible on.
	float recentered_x = (UV.x*2.0 - 1.0) + 0.5;
	float recentered_y = (UV.y*2.0 - 1.0) - 0.5;
	float distance_to_center = sqrt(recentered_x*recentered_x + recentered_y*recentered_y);
	float circles = sin((distance_to_center + TIME/100.0) * 100.0);
	ALBEDO = vec3(circles);
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
