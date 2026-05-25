//
// Particle fade effect by sampling directional surface
//
varying vec2 v_uv;

uniform sampler2D direction_tex;
uniform float fade_check, fade_dist;

void main()
{
    if (v_uv.y < fade_check) {
        vec4 dir = texture2D(direction_tex, vec2(v_uv.x, fade_check - v_uv.y));
        vec4 color = texture2D(gm_BaseTexture, v_uv + normalize(dir.xy) * fade_dist * dir.z);
       
        gl_FragColor = vec4(mix(color.xyz, vec3(1.), 0.1), color.a);
        
        if (dot(dir.xy, vec2(0., 1.)) > 1. - fade_dist) gl_FragColor.a *= 0.1;
    } else {
        gl_FragColor = texture2D( gm_BaseTexture, v_uv );
    }
}
