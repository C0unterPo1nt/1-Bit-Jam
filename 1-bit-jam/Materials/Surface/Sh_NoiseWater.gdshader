shader_type spatial;

uniform sampler3D noise;

uniform float dark = 0.0;
uniform float bright = 1.0;
uniform float speed = 0.0;
uniform vec2 scale = vec2(1.0,1.0);

void vertex() {
    // Called for every vertex the material is visible on.
}

void fragment() {
    // Called for every pixel the material is visible on.
    SPECULAR = 0.0;
    
    float color = texture(
        noise, vec3(
            UV * scale / 2.0 + 0.5, TIME*speed/360.0
            ) 
        ).x;
    float diff = bright - dark;
    float adj2 = dark + diff*color;
    ALBEDO.rgb = vec3(adj2);
}

//void light() {
//    // Called for every pixel for every light affecting the material.
//    // Uncomment to replace the default light processing function with this one.
//}
