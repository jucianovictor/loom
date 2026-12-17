shader_type canvas_item;
render_mode unshaded;

// Pós-processamento lo-fi aplicado sobre o tabuleiro (fica abaixo do HUD).
// A ondulação é mascarada por `focus_radius`: no centro da tela a amostragem é
// exata (pixel a pixel), então o texto das cartas continua nítido; só as bordas
// "respiram".

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_linear;

group_uniforms vignette;
uniform vec4 vignette_color : source_color = vec4(0.72, 0.6, 0.86, 1.0);
uniform float vignette_intensity : hint_range(0.0, 1.0) = 0.4;
uniform float vignette_radius : hint_range(0.0, 1.5) = 0.62;
uniform float vignette_softness : hint_range(0.01, 1.0) = 0.6;

group_uniforms grain;
uniform float grain_amount : hint_range(0.0, 0.25) = 0.045;
// Tamanho do grão em pixels físicos.
uniform float grain_scale : hint_range(1.0, 8.0) = 2.0;
// Taxa de atualização do grão; valores baixos dão o aspecto de filme/fita.
uniform float grain_fps : hint_range(1.0, 60.0) = 12.0;

group_uniforms wobble;
// Amplitude em fração da largura da tela (0.001 ~ 1 px em 1080 px).
uniform float wobble_amplitude : hint_range(0.0, 0.006) = 0.0012;
uniform float wobble_frequency : hint_range(0.0, 40.0) = 7.0;
uniform float wobble_speed : hint_range(0.0, 4.0) = 0.5;
// Raio (0 = centro, 1 = cantos) dentro do qual não há distorção alguma.
uniform float focus_radius : hint_range(0.0, 1.0) = 0.6;

group_uniforms wash;
// Véu pastel que levanta os pretos e suaviza o contraste.
uniform vec4 wash_color : source_color = vec4(1.0, 0.94, 0.9, 1.0);
uniform float wash_amount : hint_range(0.0, 0.5) = 0.05;

float hash(vec2 p) {
	vec3 p3 = fract(vec3(p.xyx) * 0.1031);
	p3 += dot(p3, p3.yzx + 33.33);
	return fract((p3.x + p3.y) * p3.z);
}

void fragment() {
	vec2 centered = SCREEN_UV - 0.5;
	float dist = length(centered) / 0.7071;

	float edge = smoothstep(focus_radius, 1.0, dist);
	// Mantém a mesma amplitude em pixels nos dois eixos, qualquer que seja o aspecto.
	vec2 aspect = vec2(1.0, SCREEN_PIXEL_SIZE.y / SCREEN_PIXEL_SIZE.x);
	float phase = TIME * wobble_speed;
	vec2 wave = vec2(
		sin(SCREEN_UV.y * wobble_frequency + phase),
		cos(SCREEN_UV.x * wobble_frequency * 0.8 - phase * 0.9)
	);
	vec2 uv = SCREEN_UV + wave * wobble_amplitude * aspect * edge;

	vec3 color = texture(screen_texture, uv).rgb;
	color = mix(color, wash_color.rgb, wash_amount);

	float vignette = smoothstep(vignette_radius, vignette_radius + vignette_softness, dist);
	color = mix(color, vignette_color.rgb, vignette * vignette_intensity);

	float frame = floor(TIME * grain_fps);
	float noise = hash(floor(FRAGCOORD.xy / grain_scale) + frame * 17.0) - 0.5;
	color += noise * grain_amount;

	COLOR = vec4(color, 1.0);
}
