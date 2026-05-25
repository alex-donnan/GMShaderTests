water_surfaces[0] = surface_check(
    water_surfaces[0],
    water_surface_width, water_surface_height,
    function(_surface) {
        surface_set_target(_surface);
            draw_clear(make_color_rgb(128, 0, 0));
        surface_reset_target();
    }
);

water_surfaces[1] = surface_check(
    water_surfaces[1],
    water_surface_width, water_surface_height
);