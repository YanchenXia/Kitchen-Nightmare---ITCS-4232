if (global.game_over || global.run_complete)
{
    var cx = display_get_gui_width() / 2;
    var cy = display_get_gui_height() / 2;

    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_font(fnt_setting);

    draw_text(cx, cy + 150, "-->  MAIN MENU");
}