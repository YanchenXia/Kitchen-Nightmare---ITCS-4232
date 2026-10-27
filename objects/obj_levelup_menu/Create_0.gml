var p = instance_find(obj_player, 0);


// ==============================
// UPGRADE IDs
// ==============================

UP_KNIFE_DAMAGE = 0;
UP_KNIFE_SPEED = 1;
UP_UNLOCK_PAN = 2;
UP_PAN_DAMAGE = 3;


// ==============================
// CURRENT THREE OPTIONS
// ==============================

choice_1 = UP_KNIFE_DAMAGE;

// Pan changes from unlock -> upgrade
if (p != noone && !p.pan_unlocked)
{
    choice_2 = UP_UNLOCK_PAN;
}
else
{
    choice_2 = UP_PAN_DAMAGE;
}

choice_3 = UP_KNIFE_SPEED;


// ==============================
// CARD SETTINGS
// ==============================

card_width = 340;
card_height = 320;
card_gap = 20;

hovered_card = 0;