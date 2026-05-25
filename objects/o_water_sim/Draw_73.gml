draw_text(8, 8, $"Simulate on frame {sim_speed}");
draw_text(8, 20, $"Size: {water_surface_width}x{water_surface_height}");

draw_rectangle(
    room_width * 0.125 - 1, room_height * 0.125 - 1,
    room_width * 0.875 + 1, room_height * 0.875 + 1,
    true
);

if (keyboard_check(ord("Q"))) gpu_set_colourwriteenable(true, false, false, true);
if (keyboard_check(ord("W"))) gpu_set_colourwriteenable(false, true, true, true);
draw_surface_stretched(
    water_surfaces[water_surface_id],
    room_width * 0.125, room_height * 0.125,
    room_width * 0.75, room_height * 0.75
);
gpu_set_colourwriteenable(true, true, true, true);