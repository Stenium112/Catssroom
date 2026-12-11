shader_type canvas_item;

uniform vec4 target_color : source_color;
uniform vec4 replace_color : source_color;
uniform float tolerance : hint_range(0.0, 1.0) = 0.05;

void fragment() {
	vec4 tex_color = texture(TEXTURE, UV);
	float dist = distance(tex_color.rgb, target_color.rgb);
	
	if (dist <= tolerance && tex_color.a > 0.0) {
		COLOR = vec4(replace_color.rgb, tex_color.a);
	} else {
		COLOR = tex_color;
	}
}