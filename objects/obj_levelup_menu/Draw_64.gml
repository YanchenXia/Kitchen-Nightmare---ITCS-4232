var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

var cx = gui_w / 2;


// ==============================
// BACKGROUND OVERLAY
// ==============================

draw_set_alpha(0.85);
draw_set_color(c_black);

draw_rectangle(
    0, 0,
    gui_w, gui_h,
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
    (card_width * 3) + (card_gap * 2);

var start_x =
    (gui_w - total_width) / 2;

var card_top = 220;
var card_bottom = card_top + card_height;


// Card 1
var card1_left = start_x;
var card1_right = card1_left + card_width;

// Card 2
var card2_left = card1_right + card_gap;
var card2_right = card2_left + card_width;

// Card 3
var card3_left = card2_right + card_gap;
var card3_right = card3_left + card_width;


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
// DRAW RANDOMIZED UPGRADES
// ==============================

var card_center_x = 0;
var upgrade = -1;

for (var i = 0; i < 3; i++)
{
    // --------------------------
    // GET CARD CENTER
    // --------------------------

    switch (i)
    {
        case 0:
            card_center_x = (card1_left + card1_right) / 2;
            upgrade = choice_1;
        break;

        case 1:
            card_center_x = (card2_left + card2_right) / 2;
            upgrade = choice_2;
        break;

        case 2:
            card_center_x = (card3_left + card3_right) / 2;
            upgrade = choice_3;
        break;
    }


    // --------------------------
    // WEAPON ICONS
    // --------------------------

    switch (upgrade)
    {
        case UP_KNIFE_DAMAGE:

            draw_sprite_ext(
                spr_knife,
                0,
                card_center_x,
                card_top + 70,
                1.8,
                1.8,
                0,
                c_white,
                1
            );

        break;


        case UP_KNIFE_SPEED:

            draw_sprite_ext(
                spr_knife,
                0,
                card_center_x,
                card_top + 70,
                1.8,
                1.8,
                0,
                c_white,
                1
            );

        break;


        case UP_UNLOCK_PAN:

            draw_sprite_ext(
                spr_frying_pan,
                0,
                card_center_x,
                card_top + 70,
                1.8,
                1.8,
                0,
                c_white,
                1
            );

        break;


        case UP_PAN_DAMAGE:

            draw_sprite_ext(
                spr_frying_pan,
                0,
                card_center_x,
                card_top + 70,
                1.8,
                1.8,
                0,
                c_white,
                1
            );

        break;
		
		case UP_HEAL:

		    draw_sprite_ext(
		        spr_Mstar,
		        0,
		        card_center_x,
		        card_top + 70,
		        1.0,
		        1.0,
		        0,
		        c_white,
		        1
		    );

		break;
    }


    // --------------------------
    // UPGRADE TITLES
    // --------------------------

    draw_set_font(fnt_help);
    draw_set_color(c_white);

    switch (upgrade)
    {
        case UP_KNIFE_DAMAGE:

            draw_text(
                card_center_x,
                card_top + 145,
                "Sharper Knives"
            );

        break;


        case UP_KNIFE_SPEED:

            draw_text(
                card_center_x,
                card_top + 145,
                "Quick Hands"
            );

        break;


        case UP_UNLOCK_PAN:

            draw_text(
                card_center_x,
                card_top + 145,
                "Frying Pan"
            );

        break;


        case UP_PAN_DAMAGE:

            draw_text(
                card_center_x,
                card_top + 145,
                "Heavy Pan"
            );

        break;
		
		case UP_HEAL:

		    draw_text(
		        card_center_x,
		        card_top + 145,
		        "Michelin Star"
		    );

		break;
    }


    // --------------------------
    // UPGRADE DESCRIPTIONS
    // --------------------------

    switch (upgrade)
    {
        case UP_KNIFE_DAMAGE:

            draw_text_transformed(
                card_center_x,
                card_top + 195,
                "+1 Knife Damage",
                0.7,
                0.7,
                0
            );

        break;


        case UP_KNIFE_SPEED:

            draw_text_transformed(
                card_center_x,
                card_top + 195,
                "Faster Knife Attacks",
                0.65,
                0.65,
                0
            );

        break;


        case UP_UNLOCK_PAN:

            draw_text_transformed(
                card_center_x,
                card_top + 195,
                "Unlock Weapon",
                0.8,
                0.8,
                0
            );

        break;


        case UP_PAN_DAMAGE:

            draw_text_transformed(
                card_center_x,
                card_top + 195,
                "+1 Pan Damage",
                0.8,
                0.8,
                0
            );

        break;
		
		case UP_HEAL:

		    draw_text_transformed(
		        card_center_x,
		        card_top + 195,
		        "Restore 25 HP",
		        0.8,
		        0.8,
		        0
		    );

		break;
    }


    // --------------------------
    // KEYBOARD NUMBERS
    // --------------------------

    draw_text(
        card_center_x,
        card_top + 260,
        "[" + string(i + 1) + "]"
    );
}


// ==============================
// RESET DRAW SETTINGS
// ==============================

draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_set_color(c_white);
draw_set_alpha(1);