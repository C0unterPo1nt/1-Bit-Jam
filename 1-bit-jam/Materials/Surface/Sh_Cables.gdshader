shader_type spatial;

uniform sampler2D noise;

uniform bool rotate90 = false;

uniform float scale = 200.0;
uniform float intensity = 0.3;
uniform float cutoff = 0.6;

uniform float scale_2 = 10.0;
uniform float zap_width = 1.0;
uniform float zap_speed = 1.0;


uniform float shift_intensity = 0.025;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	SPECULAR = 0.0;
	// sample the noise tex to find how much to offset [-1,1]
	float shift = texture(noise, UV).x * 2.0 - 1.0;
	
	float x_coord;
	if (!rotate90) {
		x_coord = UV.x;
	} else {
		x_coord = UV.y;
	}
	
	// get an oscillator to get vertical lines
	// but modulate it a bit using the noise
	float color = (sin((x_coord + shift*shift_intensity)  * scale) + intensity) / 2.0;
	
	// threshold it
	if (color > cutoff) {
		color = 1.0;
	} else {
		color = 0.0;
	}
	
	float y_coord;
	if (!rotate90) {
		y_coord = UV.y;
	} else {
		y_coord = UV.x;
	}
	
	float zap_width_thresh = 1.0 - 0.0001 * zap_width;

	// make a horizontal line that periodically, quickly runs the length
	float zap = (sin((y_coord + shift*shift_intensity)* scale_2 + TIME*3.2*zap_speed)) / 2.0 + 0.5;
	
	// threshold it
	zap = zap > zap_width_thresh ? zap = 1.0 : zap = 0.0;
	
	zap += (sin((y_coord + shift*shift_intensity)* scale_2 + TIME*5.0*zap_speed)) / 2.0 + 0.5;
	// threshold it
	zap = zap > zap_width_thresh ? zap = 1.0 : zap = 0.0;
	
	zap += (sin((y_coord + shift*shift_intensity)* scale_2 - TIME*3.0*zap_speed)) / 2.0 + 0.5;
	// threshold it
	zap = zap > zap_width_thresh ? zap = 1.0 : zap = 0.0;
	
	zap += (sin((y_coord + shift*shift_intensity)* scale_2 - TIME*5.5*zap_speed)) / 2.0 + 0.5;
	// threshold it
	zap = zap > zap_width_thresh ? zap = 1.0 : zap = 0.0;
	
	ALBEDO = vec3(color+zap);
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
