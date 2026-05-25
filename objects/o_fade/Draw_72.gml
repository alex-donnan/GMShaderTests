fade_surfaces[0] = surface_check(
    fade_surfaces[0],
    fade_width * 2, fade_height * 2,
    function(_surface) {
        surface_set_target(_surface);
        draw_sprite(sprite_index, 0, fade_width, fade_height * 2 - 2);
        surface_reset_target();
    }
);
fade_surfaces[1] = surface_check(
    fade_surfaces[1],
    fade_width * 2, fade_height * 2
);

fade_direction_surface = surface_check(
    fade_direction_surface,
    fade_width * 2, fade_height * 2,
    function(_surface) {
        buffer_set_surface(fade_direction_buffer, _surface, 0);
    }
);