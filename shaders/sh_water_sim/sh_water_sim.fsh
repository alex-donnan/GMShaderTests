//
// Water simulation based on previous frame
//
varying vec2 v_uv;

uniform vec2 size;

#define tau 6.28318530717
#define texel vec2(1. / size.x, 1. / size.y)

vec4 bilinear_interp(vec2 uv) {
    vec4 col_00 = texture2D( gm_BaseTexture, v_uv );
    vec4 col_01 = texture2D( gm_BaseTexture, v_uv + vec2(texel.x, 0.) );
    vec4 col_10 = texture2D( gm_BaseTexture, v_uv + vec2(0., texel.y) );
    vec4 col_11 = texture2D( gm_BaseTexture, v_uv + texel );
    
    vec2 texel_space = fract(uv * size);
    return mix(
        mix(col_00, col_01, texel_space.x),
        mix(col_10, col_11, texel_space.x),
        texel_space.y
    );
}

void main()
{
    vec4 p_cell = texture2D( gm_BaseTexture, v_uv );
    
    float height = p_cell.x;
    float velocity = 0.;
    for (float i = 0.; i < tau; i += tau / 4.) {
        vec2 n_dir = vec2(cos(i), sin(i));
        vec2 offset = clamp(v_uv + n_dir * texel, 0., 0.999);
        vec4 np_cell = texture2D(gm_BaseTexture, offset);
        
        if (np_cell.x > p_cell.x) {
            
        }
    }
    
    gl_FragColor = vec4(height, 0., 0., 1.);
}
