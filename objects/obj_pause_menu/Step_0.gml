// ==============================
// MENU POSITIONS
// ==============================

var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

var panel_w = min(panel_width, gui_w - 32);
var panel_h = min(panel_height, gui_h - 32);

var panel_y = (gui_h - panel_h) / 2;


// ==============================
// BUTTON POSITIONS
// ==============================

var total_button_width =
    (button_width * 2) + button_gap;

var resume_left =
    (gui_w - total_button_width) / 2;

var resume_right =
    resume_left + button_width;

var quit_left =
    resume_right + button_gap;

var quit_right =
    quit_left + button_width;

var button_top =
    panel_y + panel_h - 80;

var button_bottom =
    button_top + button_height;


// ==============================
// MOUSE HOVER
// ==============================

var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

hover_resume = point_in_rectangle(
    mx, my,
    resume_left,
    button_top,
    resume_right,
    button_bottom
);

hover_quit = point_in_rectangle(
    mx, my,
    quit_left,
    button_top,
    quit_right,
    button_bottom
);


// ==============================
// INPUT DELAY
// ==============================

if (open_delay > 0)
{
    open_delay--;
    exit;
}


// ==============================
// ESCAPE TO RESUME
// ==============================

if (keyboard_check_pressed(vk_escape))
{
    global.game_paused = false;
    instance_destroy();
    exit;
}


// ==============================
// BUTTON CLICKING
// ==============================

if (mouse_check_button_pressed(mb_left))
{
    // RESUME
    if (hover_resume)
    {
        global.game_paused = false;

        instance_destroy();
        exit;
    }


    // RETURN TO MAIN MENU
    if (hover_quit)
    {
        // Reset gameplay states
        global.game_paused = false;
        global.game_over = false;

        global.run_complete = false;
        global.boss_spawned = false;
        global.boss_defeated = false;

        // Go back to the first room
        room_goto(Home);

        exit;
    }
}