surface_set_target(fade_surfaces[fade_surface_id]);
draw_clear_alpha(c_black, 0.);
shader_set(sh_fade);
    texture_set_stage(
        shader_get_sampler_index(sh_fade, "direction_tex"),
        surface_get_texture(fade_direction_surface)
    );
    shader_set_uniform_f(
        shader_get_uniform(sh_fade, "fade_check"),
        fade_position
    );
    shader_set_uniform_f(
        shader_get_uniform(sh_fade, "fade_dist"),
        fade_dist / fade_height
    );

    draw_surface(fade_surfaces[(fade_surface_id+1) mod 2], 0, 0);
shader_reset();
surface_reset_target();

draw_surface_stretched(
    fade_surfaces[fade_surface_id],
    room_width / 8, room_height / 8,
    3 * room_width / 4, 3 * room_height / 4
);

draw_text(8, 8, $"{fade_width}x{fade_height}");