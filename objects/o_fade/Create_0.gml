show_debug_overlay(false);
gpu_set_tex_filter(false);

sprites = [sp_fade_1, sp_fade_2, sp_fade_3, sp_fade_4];
sprite_index = sprites[sprite_num];

fade_position = 0;
fade_speed_mult = random_range(2, 5);
fade_speed = 1 / (fade_speed_mult * room_speed);
fade_width = sprite_get_width(sprite_index);
fade_height = sprite_get_height(sprite_index);
fade_dist = 1.;

fade_surfaces = [ undefined, undefined ];
fade_surface_id = 0;

fade_direction_surface = undefined;
fade_direction_buffer = buffer_create((fade_width * 2) * (fade_height * 2) * 8, buffer_fixed, 1);
for (var yy = 0; yy < fade_height * 2; yy++) {
    for (var xx = 0; xx < fade_width * 2; xx++) {
        var dir = random_range(225, 315) + 45 * ((fade_width - xx) / fade_width);
        var y_mod =  yy / (fade_height * 2);
        buffer_write(fade_direction_buffer, buffer_f16, dcos(dir));
        buffer_write(fade_direction_buffer, buffer_f16, -dsin(dir));
        buffer_write(fade_direction_buffer, buffer_f16, y_mod + 1);
        buffer_write(fade_direction_buffer, buffer_f16, 1);
    }
}