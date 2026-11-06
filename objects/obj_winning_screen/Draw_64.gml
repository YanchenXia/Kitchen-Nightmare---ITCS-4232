if (global.boss_defeated)
{
    // Draw dark transparent veil
    draw_set_alpha(0.75);
    draw_set_color(c_black);

    draw_rectangle(
        0, 0,
        display_get_gui_width(),
        display_get_gui_height(),
        false
    );

    // Draw victory text
    draw_set_alpha(1);
    draw_set_color(c_lime);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_font(fnt_setting);

    var cx = display_get_gui_width() / 2;
    var cy = display_get_gui_height() / 2;

    draw_text(cx, cy - 100, "YOU WIN!");

    draw_set_color(c_fuchsia);
    draw_text(cx, cy - 35, "THE KITCHEN IS SAVED!");

    // Reset drawing settings
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}