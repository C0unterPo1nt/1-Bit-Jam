shader_type canvas_item;
uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;

uniform sampler2D bayer_matrix : source_color, filter_nearest, repeat_enable;
uniform sampler2D noise_texture : source_color, filter_nearest, repeat_enable;
// https://github.com/Madalaski/ObraDinnTutorial
// inspired by that but heavily modified to convert to godot
// the actual dev posting about obra dinn
// https://forums.tigsource.com/index.php?topic=40832.msg1363742#msg1363742
// god i meant to use acerola dithering but that only works in 2D
// https://github.com/GarrettGunnell/AcerolaFX/blob/main/Shaders/AcerolaFX_Dither.fx

uniform vec3 color_dark = vec3(0.0,0.0,0.0);
uniform vec3 color_light = vec3(1.0,1.0,1.0);

uniform bool bayer_or_blue = true;
uniform bool cylinder_or_cube = true;
uniform float dither_int = 30.0;
uniform float noise_scale = 8.0;
uniform mat3 cam_basis;
uniform float cam_fov;
uniform float cam_aspect_ratio = 1.777; // 16:9
uniform float cam_half_angle = 0.75; // faster to compute outside of shader

// spherical uv (0 to 1 in x and y) from a normalized world direction angle
// https://stackoverflow.com/questions/19357290/convert-3d-point-on-sphere-to-uv-coordinate
vec2 uvSphereProject(vec3 d) {
    // x direction is azimuth basically
    float u = atan(d.x, -d.z) / (2.0 * PI) + 0.5; // add 0.5 so the seam is at -z instead of +z
    // y is just elevation angle
    float v = acos(clamp(d.y, -1.0, 1.0)) / PI;
    return vec2(u, v);
}

// convert a view direction to a world cube UV
// stolen from https://github.com/Madalaski/ObraDinnTutorial/blob/main/Assets/ObraDinn/Dither.shader#L80
vec2 cubeProject(vec3 dir) {
    mat3 rot_dir_matrix = mat3(vec3(0.9473740, -0.1985178,  0.2511438),
                            vec3(0.2511438,  0.9473740, -0.1985178),
                            vec3(-0.1985178,  0.2511438,  0.9473740));
    
    vec3 new_dir = rot_dir_matrix * dir;
    vec2 uv_coords;
    if ((abs(dir.x) > abs(dir.y)) && (abs(dir.x) > abs(dir.z))) 
    {
        uv_coords = dir.yz; // X axis
    }
    else if ((abs(dir.z) > abs(dir.x)) && (abs(dir.z) > abs(dir.y))) 
    {
        uv_coords = dir.xy; // Z axis
    }
    else 
    {
        uv_coords = dir.xz; // Y axis
    }
    return uv_coords;
}

void vertex() {
    // Called for every vertex the material is visible on.
}

void fragment() {
    // Called for every pixel the material is visible on.
    
    // pixelate the screen in screen space
    ivec2 size = textureSize(screen_texture,0);
    int subdivisions = int(exp2(dither_int));
    ivec2 size_sub = size / subdivisions;
    vec2 new_uv = SCREEN_UV * vec2(size_sub);
    vec2 new_uv_scaled = vec2(ivec2(new_uv)) / vec2(size_sub);
    
    // get view angle of this screen pixel specifically
    // UV is [0, 1], want [-1, 1] for easier math
    vec2 norm_screenspace_coord = SCREEN_UV * 2.0 - 1.0;
    // flip because UV y is down 
    norm_screenspace_coord.y = -norm_screenspace_coord.y;

    // the camera view forward is -Z, up is Y, right is X
    // the basis is a 3x3 matrix that describes that rotation from world space
    // https://docs.godotengine.org/en/stable/tutorials/3d/using_transforms.html#introducing-transforms
    
    // we want the angle of this specific pixel
    // so need to multiply the camera by a small amount off center
    vec3 pixel_offset_dir = normalize(
        vec3(
            // in x direction, the angle is more than the y by the aspect ratio
            norm_screenspace_coord.x * cam_aspect_ratio * cam_half_angle,
            // in y direction its just the angle
            norm_screenspace_coord.y * cam_half_angle,
            // always 
            -1.0
        )
    );

    // multiply the camera vector by the pixel offset angle to get
    // an angle in world space for the current pixel on the screen
    vec3 world_dir = normalize(cam_basis * pixel_offset_dir);
    
    // get the UV on the sphere for the current screen pixel
	vec2 sphere_uv;
	if (cylinder_or_cube) {
		sphere_uv = uvSphereProject(world_dir);
	}
    else {
		// have to scale the cube differently than the sphere
		sphere_uv = cubeProject(world_dir) / vec2(4.0,2.0);
	}
    
    // now that we have the 0-1 UVs around the sphere
    // lets mod them to get repeating bayer texture
    vec2 mod_sphere_uv = mod(sphere_uv* vec2(2.0 * dither_int, dither_int), 1);
    
    // pixelate the world in sphere space
    int sphere_subdivisions = 128;
    ivec2 sphere_size_sub = ivec2(sphere_subdivisions*2, sphere_subdivisions);
    vec2 new_sphere_uv = sphere_uv * vec2(sphere_size_sub);
    vec2 sphere_new_uv_scaled = vec2(ivec2(new_sphere_uv)) / vec2(sphere_size_sub);
    
    // test to make sure sphere UV is ok
    //COLOR.r = mod_sphere_uv.x;
    //COLOR.g = mod_sphere_uv.y;
    //COLOR.b = 0.0;
    
    // samplke bayer matrix
    // sample noise matrix
    float threshold = bayer_or_blue ? texture(bayer_matrix, mod_sphere_uv).r : texture(noise_texture, mod_sphere_uv / noise_scale ).r;
    //COLOR.r = threshold;
	
	vec3 col = texture(screen_texture, SCREEN_UV).rgb;
    
    // 1-bit dither by how bright each pixel is
    // https://stackoverflow.com/questions/596216/formula-to-determine-perceived-brightness-of-rgb-color
    // please can we not get into this https://www.youtube.com/watch?v=fv-wlo8yVhk
    float luma = dot(col, vec3(0.299, 0.587, 0.114)); // the secret luminance formula
    
    float luma_adj = (luma - 0.0001) * 1.001; // make black and white absolute
    
    // thresh by the luminance against the bayer matrix
    float dithered = step(threshold, luma_adj);
	
	// do color replacement for palette swaps
	vec3 color_out;
	if (dithered < 0.5) {
		color_out = color_dark;
	} else {
		color_out = color_light;
	}
	
    COLOR = vec4(color_out, 1.0);
    
    // test for looking at scene
    //COLOR.rgb = texture(screen_texture, SCREEN_UV).rgb;
}

//void light() {
//    // Called for every pixel for every light affecting the CanvasItem.
//    // Uncomment to replace the default light processing function with this one.
//}
