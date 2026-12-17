shader_type canvas_item;
render_mode unshaded;

// Silhueta de uma textura: usa s? o formato (alfa) e pinta com uma cor.

uniform vec4 tint : source_color = vec4(1.0, 1.0, 1.0, 0.35);

void fragment() {
	COLOR = vec4(tint.rgb, texture(TEXTURE, UV).a * tint.a);
}
