var p = instance_find(obj_player, 0);

if (p == noone)
{
    exit;
}


// ==============================
// CARD POSITIONS
// ==============================

var gui_w = display_get_gui_width();

var total_width =
    (card_width * 3)
    + (card_gap * 2);

var start_x =
    (gui_w - total_width) / 2;

var card_top = 220;
var card_bottom = card_top + card_height;


// Card 1
var card1_left = start_x;
var card1_right = card1_left + card_width;


// Card 2
var card2_left =
    card1_right + card_gap;

var card2_right =
    card2_left + card_width;


// Card 3
var card3_left =
    card2_right + card_gap;

var card3_right =
    card3_left + card_width;


// ==============================
// MOUSE
// ==============================

var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

hovered_card = 0;


// Check which card mouse is over
if (point_in_rectangle(
    mx,
    my,
    card1_left,
    card_top,
    card1_right,
    card_bottom
))
{
    hovered_card = 1;
}

else if (point_in_rectangle(
    mx,
    my,
    card2_left,
    card_top,
    card2_right,
    card_bottom
))
{
    hovered_card = 2;
}

else if (point_in_rectangle(
    mx,
    my,
    card3_left,
    card_top,
    card3_right,
    card_bottom
))
{
    hovered_card = 3;
}


// ==============================
// SELECTION
// ==============================

var selected_upgrade = -1;


// Keyboard
if (keyboard_check_pressed(ord("1")))
{
    selected_upgrade = choice_1;
}

if (keyboard_check_pressed(ord("2")))
{
    selected_upgrade = choice_2;
}

if (keyboard_check_pressed(ord("3")))
{
    selected_upgrade = choice_3;
}


// Mouse
if (mouse_check_button_pressed(mb_left))
{
    switch (hovered_card)
    {
        case 1:
            selected_upgrade = choice_1;
        break;

        case 2:
            selected_upgrade = choice_2;
        break;

        case 3:
            selected_upgrade = choice_3;
        break;
    }
}


// ==============================
// APPLY UPGRADE
// ==============================

if (selected_upgrade != -1)
{
    switch (selected_upgrade)
    {
        // Sharper Knives
        case UP_KNIFE_DAMAGE:
            p.knife_damage += 1;
        break;


        // Quick Hands
        case UP_KNIFE_SPEED:
            p.attack_delay = max(
                8,
                p.attack_delay - 5
            );
        break;


        // Unlock Frying Pan
        case UP_UNLOCK_PAN:
            p.pan_unlocked = true;

            // Makes it attack immediately
            p.pan_timer = 0;
        break;


        // Heavy Pan
        case UP_PAN_DAMAGE:
            p.pan_damage += 1;
        break;
		
		// Michelin Star - Restore Health
		case UP_HEAL:
		    p.hp = min(
		        p.max_hp,
		        p.hp + 25
		    );
		break;
    }


    global.game_paused = false;

    instance_destroy();
}