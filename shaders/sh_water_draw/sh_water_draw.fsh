//
// Simple passthrough fragment shader
//
varying vec2 v_uv;

uniform vec2 mouse_uv;
uniform float radius;

void main()
{
    vec2 diff = v_uv - mouse_uv;
    if (length(diff) > radius) discard;
    
    gl_FragColor = vec4(1., normalize(diff) * 0.5, 1.);
}
