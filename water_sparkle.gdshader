shader_type canvas_item;

void fragment() {
    vec4 color = texture(TEXTURE, UV);

    // Moving position
    float x = UV.x * 300.0 + UV.y * 25.0 - TIME * 2.0;

    // Create small repeating glints
    float glint = fract(x);

    // Very thin glint
    glint = step(0.90, glint);

    // Make glints appear only in certain rows
    float row = fract(UV.y * 50.0);
    glint *= step(0.999, row);

    // Bright white sparkle
    color.rgb += vec3(glint * 0.8);

    COLOR = color;
}