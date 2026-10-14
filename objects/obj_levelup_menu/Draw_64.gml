var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

var cx = gui_w / 2;
var cy = gui_h / 2;


// Dark overlay
draw_set_alpha(0.85);
draw_set_color(c_black);

draw_rectangle(
    0,
    0,
    gui_w,
    gui_h,
    false
);

draw_set_alpha(1);
draw_set_color(c_white);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);


// LEVEL UP title
draw_set_font(fnt_menu);

draw_text(
    cx,
    cy - 170,
    "LEVEL UP!"
);


// Subtitle
draw_set_font(fnt_help);

draw_text(
    cx,
    cy - 125,
    "Choose an upgrade"
);


// Upgrade 1
draw_set_font(fnt_setting);

draw_text(
    cx,
    cy - 65,
    "1 - Sharper Knives"
);

draw_set_font(fnt_help);

draw_text(
    cx,
    cy - 35,
    "+1 Knife Damage"
);


// Upgrade 2
draw_set_font(fnt_setting);

draw_text(
    cx,
    cy + 25,
    "2 - Quick Hands"
);

draw_set_font(fnt_help);

draw_text(
    cx,
    cy + 55,
    "Faster Attack Speed"
);


// Upgrade 3
draw_set_font(fnt_setting);

draw_text(
    cx,
    cy + 115,
    "3 - Espresso"
);

draw_set_font(fnt_help);

draw_text(
    cx,
    cy + 145,
    "+0.5 Movement Speed"
);


// Reset drawing settings
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);