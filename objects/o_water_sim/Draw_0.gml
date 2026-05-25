surface_set_target(water_surfaces[water_surface_id]);

    // First the actual "sim"
    if (sim_tick mod sim_speed == 0) {
        draw_clear_alpha(c_black, 1.);
        shader_set(sh_water_sim);
            shader_set_uniform_f_array(
                shader_get_uniform(sh_water_sim, "size"),
                [ water_surface_width, water_surface_height ]
            );
        
            draw_surface(water_surfaces[(water_surface_id+1) mod 2], 0, 0);
        shader_reset();
    }
        
    // Then draw the point
    if (seeding) {
        shader_set(sh_water_draw);
            shader_set_uniform_f_array(
                shader_get_uniform(sh_water_draw, "mouse_uv"),
                [ seed_x, seed_y ]
            );
            shader_set_uniform_f(
                shader_get_uniform(sh_water_draw, "radius"),
                seed_radius / water_surface_width
            );
            
            draw_rectangle(0, 0, water_surface_width, water_surface_height, false);
        shader_reset();
    }
surface_reset_target();

