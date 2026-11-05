if (global.game_over || global.run_complete)
{
    var cx = display_get_gui_width() / 2;
    var cy = display_get_gui_height() / 2;

    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);

    if (point_in_rectangle(
        mx, my,
        cx - 100, cy + 50,
        cx + 100, cy + 110
    ))
    {
        global.game_over = false;
        global.run_complete = false;
        global.boss_spawned = false;
        global.boss_defeated = false;

        room_restart();
    }
}