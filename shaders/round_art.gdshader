shader_type canvas_item;
render_mode unshaded;

// Recorta uma ilustração em retângulo arredondado, para ela caber dentro da
// moldura da carta sem os cantos vazarem.

uniform vec2 rect_size = vec2(176.0, 230.0);
uniform float corner_radius : hint_range(0.0, 64.0) = 12.0;

float rounded_box(vec2 point, vec2 half_size, float radius) {
	vec2 q = abs(point) - half_size + radius;
	return length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - radius;
}

void fragment() {
	vec2 centered = UV * rect_size - rect_size * 0.5;
	float cover = 1.0 - smoothstep(-0.6, 0.6, rounded_box(centered, rect_size * 0.5, corner_radius));
	COLOR = vec4(texture(TEXTURE, UV).rgb, cover);
}
