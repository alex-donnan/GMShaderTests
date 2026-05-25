if (fade_position < 1) {
    fade_position += fade_speed;
    if (fade_position >= 1) alarm_set(0, room_speed);
}
fade_surface_id = (fade_surface_id + 1) mod 2;

// debuggables
fade_speed = 1 / (fade_speed_mult * room_speed);