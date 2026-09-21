draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_text(640, 200, "Music Volume");
draw_text(640, 250, string(round(music_volume * 100)) + "%");