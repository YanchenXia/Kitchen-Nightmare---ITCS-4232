draw_set_font(fnt_help)

draw_set_halign(fa_center)
draw_set_valign(fa_middle)

draw_set_color(c_white)

draw_text(x, y,       "WASD - Move the Chef");
draw_text(x, y + 80,  "WEAPONS - Your weapons attack automatically.");
draw_text(x, y + 160, "XP - Defeat food enemies and collect XP.");
draw_text(x, y + 240, "LEVEL UP - Choose one of three upgrades.");
draw_text(x, y + 320, "SURVIVE - Survive the enemy waves.");
draw_text(x, y + 400, "BOSS - Defeat the final boss and save the kitchen!");

draw_set_halign(fa_left)
draw_set_valign(fa_top)