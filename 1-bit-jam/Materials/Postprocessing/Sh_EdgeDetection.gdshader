shader_type spatial;
// https://docs.godotengine.org/en/stable/tutorials/shaders/advanced_postprocessing.html

// Prevent the quad from being affected by lighting and fog. This also improves performance.
render_mode unshaded, fog_disabled;

uniform sampler2D depth_texture : hint_depth_texture;
uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;

uniform int kernel_size = 5;

void vertex() {
    POSITION = vec4(VERTEX.xy, 1.0, 1.0);
}

void fragment() {
    float depth = texture(depth_texture, SCREEN_UV).x;
    vec3 world_normal = texture(screen_texture, SCREEN_UV).xyz;
    
    // Visualize linear depth
    //ALBEDO.rgb = vec3(fract(linear_depth));
    
    float base_depth = depth * 4.0;
    float max_depth_difference = base_depth * 0.1;
    
    float min_dot = 10.0;
	float new_dot = 10.0;
    
    for (int i = 0; i < kernel_size; ++i) {
        // for x
        for (int j = 0; j < kernel_size; ++j) {
            vec2 uvs = min(
                max(
                    SCREEN_UV + float(i) * vec2(1.0, 0.0) + float(j) * vec2(0.0,1.0),
                    vec2(0.0, 0.0)
                ),
                vec2(1.0, 1.0)
            );
            
            new_dot = dot(world_normal, texture(screen_texture, uvs).xyz);
            float sampleDepth = texture(depth_texture, uvs).r;
            
            //if (abs(sampleDepth - base_depth) > max_depth_difference) 
            //{
            //    min_dot = 0.0;
            //}
            
            // If smaller than our current value
            if (new_dot < min_dot)
            {
                // Use the new value
                min_dot = new_dot;
            }
    }
}
ALBEDO.r = world_normal.x;
ALBEDO.g = 0.0;
ALBEDO.b = 0.0;
}