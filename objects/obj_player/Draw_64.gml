draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_text(
    20,
    20,
    "Level: " + string(level)
);

draw_text(
    20,
    80,
    "XP: " + string(xp) + " / " + string(xp_to_level)
);