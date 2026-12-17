shader_type canvas_item;
render_mode unshaded;

// Moldura suave: retângulo de cantos arredondados com contorno fino e uma
// borda inferior um pouco mais grossa, que dá a sensação de relevo das cartas.
// As cores e as medidas (em pixels locais) vêm dos uniformes.

uniform vec2 rect_size = vec2(190.0, 244.0);
uniform vec4 fill_color : source_color = vec4(0.99, 0.97, 1.0, 1.0);
uniform vec4 border_color : source_color = vec4(0.82, 0.77, 0.9, 1.0);
uniform vec4 ledge_color : source_color = vec4(0.7, 0.63, 0.82, 1.0);
uniform vec4 highlight_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float border_width : hint_range(0.0, 16.0) = 3.0;
uniform float ledge_width : hint_range(0.0, 16.0) = 4.0;
uniform float corner_radius : hint_range(0.0, 64.0) = 16.0;

float rounded_box(vec2 point, vec2 half_size, float radius) {
	vec2 q = abs(point) - half_size + radius;
	return length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - radius;
}

void fragment() {
	vec2 point = UV * rect_size;
	vec2 centered = point - rect_size * 0.5;

	float outer = rounded_box(centered, rect_size * 0.5, corner_radius);
	float outer_cover = 1.0 - smoothstep(-0.6, 0.6, outer);

	vec2 inner_center = vec2(rect_size.x * 0.5, (rect_size.y - ledge_width) * 0.5);
	vec2 inner_half = vec2(rect_size.x * 0.5 - border_width, (rect_size.y - ledge_width) * 0.5 - border_width);
	float inner_radius = max(corner_radius - border_width, 1.0);
	float inner = rounded_box(point - inner_center, inner_half, inner_radius);
	float inner_cover = 1.0 - smoothstep(-0.6, 0.6, inner);

	float below = smoothstep(-0.6, 0.6, point.y - (rect_size.y - border_width - ledge_width));
	vec4 edge = mix(border_color, ledge_color, below * step(0.5, ledge_width));

	float shine = (1.0 - smoothstep(border_width + 0.5, border_width + 2.5, point.y)) * inner_cover;
	vec4 face = mix(fill_color, highlight_color, shine * 0.55);

	vec4 painted = mix(edge, face, inner_cover);
	COLOR = vec4(painted.rgb, painted.a * outer_cover);
}
