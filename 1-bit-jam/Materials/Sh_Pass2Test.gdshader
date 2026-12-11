shader_type spatial;
render_mode unshaded, fog_disabled;
uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;

void vertex() {
    POSITION = vec4(VERTEX.xy, 1.0, 1.0);
}

void fragment() {
    vec4 current_color = textureLod(screen_texture, SCREEN_UV, 0.0);
    ALBEDO = current_color.rgb * vec3(10.0, 0.0, 0.0);
    ALPHA = 1.0;
}