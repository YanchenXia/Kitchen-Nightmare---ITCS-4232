draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_colour(c_white)

draw_text(640, 250, "Music Volume");
draw_text(640, 300, string(round(music_volume * 100)) + "%");