var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

var cx = gui_w / 2;


// ==============================
// BACKGROUND OVERLAY
// ==============================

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


// ==============================
// TITLE
// ==============================

draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_font(fnt_menu);

draw_text(
    cx,
    90,
    "LEVEL UP!"
);

draw_set_font(fnt_help);

draw_text(
    cx,
    140,
    "Choose an upgrade"
);


// ==============================
// CARD POSITIONS
// ==============================

var total_width =
    (card_width * 3)
    + (card_gap * 2);

var start_x =
    (gui_w - total_width) / 2;

var card_top = 220;
var card_bottom =
    card_top + card_height;


var card1_left = start_x;
var card1_right =
    card1_left + card_width;

var card2_left =
    card1_right + card_gap;

var card2_right =
    card2_left + card_width;

var card3_left =
    card2_right + card_gap;

var card3_right =
    card3_left + card_width;


// ==============================
// CARD BACKGROUNDS
// ==============================

// Card 1
if (hovered_card == 1)
{
    draw_set_color(c_gray);
}
else
{
    draw_set_color(c_dkgray);
}

draw_rectangle(
    card1_left,
    card_top,
    card1_right,
    card_bottom,
    false
);


// Card 2
if (hovered_card == 2)
{
    draw_set_color(c_gray);
}
else
{
    draw_set_color(c_dkgray);
}

draw_rectangle(
    card2_left,
    card_top,
    card2_right,
    card_bottom,
    false
);


// Card 3
if (hovered_card == 3)
{
    draw_set_color(c_gray);
}
else
{
    draw_set_color(c_dkgray);
}

draw_rectangle(
    card3_left,
    card_top,
    card3_right,
    card_bottom,
    false
);


// ==============================
// CARD CENTERS
// ==============================

var card1_x =
    (card1_left + card1_right) / 2;

var card2_x =
    (card2_left + card2_right) / 2;

var card3_x =
    (card3_left + card3_right) / 2;


// ==============================
// WEAPON ICONS
// ==============================

// Knife icon
var knife_icon_scale = 1.8;

draw_sprite_ext(
    spr_knife,
    0,
    card1_x,
    card_top + 70,
    knife_icon_scale,
    knife_icon_scale,
    0,
    c_white,
    1
);


// Frying pan icon
var pan_icon_scale = 1.8;

draw_sprite_ext(
    spr_frying_pan,
    0,
    card2_x,
    card_top + 70,
    pan_icon_scale,
    pan_icon_scale,
    0,
    c_white,
    1
);


// Knife icon again for attack speed
draw_sprite_ext(
    spr_knife,
    0,
    card3_x,
    card_top + 70,
    knife_icon_scale,
    knife_icon_scale,
    0,
    c_white,
    1
);


// ==============================
// CARD 1 TEXT
// ==============================

draw_set_color(c_white);

// Title
draw_set_font(fnt_help);

draw_text(
    card1_x,
    card_top + 145,
    "Sharper Knives"
);

// Description
draw_text_transformed(
    card1_x,
    card_top + 195,
    "+1 Knife Damage",
    0.7,
    0.7,
    0
);

// Number
draw_text(
    card1_x,
    card_top + 260,
    "[1]"
);


// ==============================
// CARD 2 TEXT
// ==============================

draw_set_font(fnt_help);

if (choice_2 == UP_UNLOCK_PAN)
{
    // Title
    draw_text(
        card2_x,
        card_top + 145,
        "Frying Pan"
    );

    // Description
    draw_text_transformed(
        card2_x,
        card_top + 195,
        "Unlock Weapon",
        0.8,
        0.8,
        0
    );
}
else
{
    // Title
    draw_text(
        card2_x,
        card_top + 145,
        "Heavy Pan"
    );

    // Description
    draw_text_transformed(
        card2_x,
        card_top + 195,
        "+1 Pan Damage",
        0.8,
        0.8,
        0
    );
}

// Number
draw_text(
    card2_x,
    card_top + 260,
    "[2]"
);


// ==============================
// CARD 3 TEXT
// ==============================

draw_set_font(fnt_help);

// Title
draw_text(
    card3_x,
    card_top + 145,
    "Quick Hands"
);

// Description
draw_text_transformed(
    card3_x,
    card_top + 195,
    "Faster Knife Attacks",
    0.65,
    0.65,
    0
);

// Number
draw_text(
    card3_x,
    card_top + 260,
    "[3]"
);


// ==============================
// RESET DRAW SETTINGS
// ==============================

draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_set_color(c_white);
draw_set_alpha(1);