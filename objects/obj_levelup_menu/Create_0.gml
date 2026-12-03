var p = instance_find(obj_player, 0);


// ==============================
// UPGRADE IDs
// ==============================

UP_KNIFE_DAMAGE = 0;
UP_KNIFE_SPEED = 1;
UP_UNLOCK_PAN = 2;
UP_PAN_DAMAGE = 3;
UP_HEAL = 4;


// ==============================
// CREATE UPGRADE OPTIONS
// ==============================

// Sharper Knives is always available
var options = [
    UP_KNIFE_DAMAGE
];


// Quick Hands is only available
// if knife speed isn't maxed out
if (p != noone && p.attack_delay > 8)
{
    array_push(options, UP_KNIFE_SPEED);
}


// Pan changes from unlock to damage upgrade
if (p != noone && p.pan_unlocked)
{
    array_push(options, UP_PAN_DAMAGE);
}
else
{
    array_push(options, UP_UNLOCK_PAN);
}


// Michelin Star only if player is hurt
if (p != noone && p.hp < p.max_hp)
{
    array_push(options, UP_HEAL);
}


// ==============================
// RANDOMIZE OPTIONS
// ==============================

for (var i = array_length(options) - 1; i > 0; i--)
{
    var j = irandom(i);

    var temp = options[i];
    options[i] = options[j];
    options[j] = temp;
}


// ==============================
// ASSIGN CARDS
// ==============================

// Never display more than three
card_count = min(3, array_length(options));

choice_1 = -1;
choice_2 = -1;
choice_3 = -1;

if (card_count >= 1)
{
    choice_1 = options[0];
}

if (card_count >= 2)
{
    choice_2 = options[1];
}

if (card_count >= 3)
{
    choice_3 = options[2];
}


// ==============================
// CARD SETTINGS
// ==============================

card_width = 340;
card_height = 320;
card_gap = 20;

hovered_card = 0;