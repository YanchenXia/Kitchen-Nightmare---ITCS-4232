if (global.game_won)
{
    // Dark transparent veil
    draw_set_color(c_black);
    draw_set_alpha(0.7);

    draw_rectangle(
        0, 0,
        display_get_gui_width(),
        display_get_gui_height(),
        false
    );

    // Winning text
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_font(fnt_setting);

    draw_text(
        display_get_gui_width() / 2,
        display_get_gui_height() / 2,
        "YOU WIN!"
    );

    // Reset drawing settings
    draw_set_color(c_white);
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}