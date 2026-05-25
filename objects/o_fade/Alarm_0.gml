surface_free(fade_surfaces[0]);
fade_position = 0;
fade_surface_id = 0;

instance_create_depth(x, y, 0, o_fade, { sprite_num: (sprite_num + 1) mod 4 });
instance_destroy(self);