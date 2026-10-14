draw_set_font(fnt_setting)
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_white)
draw_text(x, y, "Music Volume: " + string(round(global.music_volume * 100)) + "%");