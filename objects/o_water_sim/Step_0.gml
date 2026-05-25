if (sim_tick mod sim_speed == 0) water_surface_id = (water_surface_id + 1) mod 2;

seeding = point_in_rectangle(
    device_mouse_x(0), device_mouse_y(0),
    room_width * 0.125, room_height * 0.125,
    room_width * 0.875, room_height * 0.875
) && mouse_check_button(mb_left);
seed_x = (device_mouse_x(0) - room_width * 0.125) / (room_width * 0.75);
seed_y = (device_mouse_y(0) - room_height * 0.125) / (room_height * 0.75);

if (keyboard_check_pressed(ord("R"))) {
    water_surfaces = [undefined, undefined];
}

sim_tick += 1;