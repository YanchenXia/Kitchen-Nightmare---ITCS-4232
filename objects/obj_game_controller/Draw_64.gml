// ==============================
// TIMER
// ==============================

if (!global.run_complete)
{
    var time_left = max(
        0,
        run_length - floor(run_time)
    );

    var minutes = floor(time_left / 60);
    var seconds = time_left mod 60;

    var time_text;

    if (seconds < 10)
    {
        time_text =
            string(minutes)
            + ":0"
            + string(seconds);
    }
    else
    {
        time_text =
            string(minutes)
            + ":"
            + string(seconds);
    }


    draw_set_font(fnt_help);
    draw_set_color(c_white);

    draw_set_halign(fa_center);
    draw_set_valign(fa_top);

    draw_text(
        display_get_gui_width() / 2,
        20,
        time_text
    );
}


// ==============================
// BOSS HEALTH BAR
// ==============================

if (instance_exists(obj_fridge))
{
    var boss = instance_find(
        obj_fridge,
        0
    );

    var gui_w = display_get_gui_width();

    var bar_width = 600;
    var bar_height = 20;

    var bar_x =
        (gui_w - bar_width) / 2;

    var bar_y = 70;

    var hp_percent = clamp(
        boss.hp / boss.max_hp,
        0,
        1
    );


    // Boss name
    draw_set_font(fnt_help);
    draw_set_color(c_white);
    draw_set_halign(fa_center);

    draw_text(
        gui_w / 2,
        bar_y - 30,
        "THE FRIDGE"
    );


    // Empty health bar
    draw_set_color(c_black);

    draw_rectangle(
        bar_x,
        bar_y,
        bar_x + bar_width,
        bar_y + bar_height,
        false
    );


    // Current boss health
    draw_set_color(c_red);

    draw_rectangle(
        bar_x,
        bar_y,
        bar_x + (bar_width * hp_percent),
        bar_y + bar_height,
        false
    );
	
	// RESET SETTINGS

    draw_set_color(c_white);
    draw_set_alpha(1);

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}



    