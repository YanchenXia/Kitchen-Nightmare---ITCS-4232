// ==============================
// OPEN PAUSE MENU
// ==============================

if (keyboard_check_pressed(vk_escape))
{
    show_debug_message("ESCAPE PRESSED");

    if (
        !global.game_paused
        && !global.game_over
        && !global.boss_defeated
        && !instance_exists(obj_pause_menu)
    )
    {
        global.game_paused = true;

        var menu = instance_create_depth(
            0,
            0,
            -1000,
            obj_pause_menu
        );

        show_debug_message(
            "PAUSE MENU CREATED: " + string(menu)
        );

        exit;
    }
}

// Stop game timer while paused or game over
if (global.game_paused || global.game_over)
{
    exit;
}


// ==============================
// RUN TIMER
// ==============================

if (!global.run_complete)
{
    run_time += 1 / room_speed;

    // End the run exactly at the limit
    if (run_time >= run_length)
    {
        run_time = run_length;
        global.run_complete = true;
    }
}


// ==============================
// DIFFICULTY PROGRESSION
// ==============================

if (run_time < 30)
{
    global.difficulty_level = 1;
}
else if (run_time < 60)
{
    global.difficulty_level = 2;
}
else if (run_time < 90)
{
    global.difficulty_level = 3;
}
else if (run_time < 120)
{
    global.difficulty_level = 4;
}
else if (run_time < 150)
{
    global.difficulty_level = 5;
}
else if (run_time < 180)
{
    global.difficulty_level = 6;
}
else if (run_time < 210)
{
    global.difficulty_level = 7;
}
else if (run_time < 240)
{
    global.difficulty_level = 8;
}
else if (run_time < 270)
{
    global.difficulty_level = 9;
}
else
{
    global.difficulty_level = 10;
}


// ==============================
// SPAWN BOSS
// ==============================

if (global.run_complete && !global.boss_spawned)
{
    global.boss_spawned = true;

    var cam = view_camera[0];

    var cam_x = camera_get_view_x(cam);
    var cam_y = camera_get_view_y(cam);
    var cam_w = camera_get_view_width(cam);

    // Spawn above the visible camera
    var boss_x = cam_x + (cam_w / 2);
    var boss_y = cam_y - 120;

    instance_create_depth(
        boss_x,
        boss_y,
        -100,
        obj_fridge
    );
}