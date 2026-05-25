show_debug_overlay(false);
gpu_set_tex_filter(false);
gpu_set_cullmode(cull_noculling);

water_surfaces = [ undefined, undefined ];
water_surface_id = 0;

water_surface_width = 128;
water_surface_height = 128;

seeding = false;
seed_x = 0;
seed_y = 0;
seed_radius = 4;

sim_speed = 1;
sim_tick = 0;