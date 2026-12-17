shader_type canvas_item;
render_mode unshaded;

// Halo suave em forma de retângulo arredondado, desenhado num ColorRect maior
// que a forma. A cor e a opacidade vêm do próprio nó (`color`/`modulate`), então
// um único material serve para sombra de carta, brilho de seleção, destaque de
// slot e manchas do fundo.

// Tamanho do ColorRect que usa o material, em pixels locais.
uniform vec2 rect_size = vec2(264.0, 336.0);
// Tamanho da forma de onde o halo irradia.
uniform vec2 shape_size = vec2(184.0, 256.0);
uniform float corner_radius : hint_range(0.0, 512.0) = 22.0;
// Distância, em pixels, até o halo sumir.
uniform float spread : hint_range(1.0, 600.0) = 36.0;
uniform float falloff : hint_range(0.5, 4.0) = 2.0;
uniform float intensity : hint_range(0.0, 2.0) = 1.0;
uniform float pulse_amount : hint_range(0.0, 1.0) = 0.0;
uniform float pulse_speed : hint_range(0.0, 10.0) = 2.0;

float rounded_box_sdf(vec2 point, vec2 half_size, float radius) {
	vec2 q = abs(point) - half_size + radius;
	return length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - radius;
}

void fragment() {
	vec2 point = (UV - 0.5) * rect_size;
	float dist = rounded_box_sdf(point, shape_size * 0.5, corner_radius);
	float glow = pow(1.0 - smoothstep(0.0, spread, dist), falloff);
	float pulse = 1.0 - pulse_amount * (0.5 + 0.5 * sin(TIME * pulse_speed));
	COLOR = vec4(COLOR.rgb, COLOR.a * glow * intensity * pulse);
}
