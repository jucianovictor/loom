shader_type canvas_item;
render_mode unshaded;

// Espaço vazio do tabuleiro: retângulo arredondado com contorno tracejado e um
// preenchimento quase transparente.

uniform vec2 rect_size = vec2(190.0, 244.0);
uniform vec4 line_color : source_color = vec4(1.0, 1.0, 1.0, 0.5);
uniform vec4 fill_color : source_color = vec4(1.0, 1.0, 1.0, 0.07);
uniform float corner_radius : hint_range(0.0, 64.0) = 18.0;
uniform float line_width : hint_range(1.0, 12.0) = 3.0;
uniform float dash_length : hint_range(2.0, 60.0) = 14.0;
uniform float gap_length : hint_range(2.0, 60.0) = 10.0;

float rounded_box(vec2 point, vec2 half_size, float radius) {
	vec2 q = abs(point) - half_size + radius;
	return length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - radius;
}

void fragment() {
	vec2 centered = UV * rect_size - rect_size * 0.5;
	vec2 half_size = rect_size * 0.5;

	float body = rounded_box(centered, half_size, corner_radius);
	float body_cover = 1.0 - smoothstep(-0.6, 0.6, body);

	float half_line = line_width * 0.5;
	float path = rounded_box(centered, half_size - vec2(half_line), max(corner_radius - half_line, 1.0));
	float line = 1.0 - smoothstep(half_line - 0.6, half_line + 0.6, abs(path));

	bool horizontal_edge = abs(centered.y) / half_size.y > abs(centered.x) / half_size.x;
	float along = horizontal_edge ? centered.x : centered.y;
	float period = dash_length + gap_length;
	float dash = 1.0 - smoothstep(dash_length - 0.6, dash_length + 0.6, mod(along + period * 100.0, period));

	float stroke = line * dash * line_color.a;
	float fill = fill_color.a * body_cover;
	float alpha = stroke + fill * (1.0 - stroke);
	vec3 color = (line_color.rgb * stroke + fill_color.rgb * fill * (1.0 - stroke)) / max(alpha, 0.0001);
	COLOR = vec4(color, alpha);
}
