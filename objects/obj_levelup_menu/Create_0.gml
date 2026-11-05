var p = instance_find(obj_player, 0);


// ==============================
// UPGRADE IDs
// ==============================

UP_KNIFE_DAMAGE = 0;
UP_KNIFE_SPEED = 1;
UP_UNLOCK_PAN = 2;
UP_PAN_DAMAGE = 3;


// ==============================
// CREATE UPGRADE OPTIONS
// ==============================

var options = [
    UP_KNIFE_DAMAGE,
    UP_KNIFE_SPEED,
    UP_UNLOCK_PAN
];

// Pan changes from unlock -> upgrade
if (p != noone && p.pan_unlocked)
{
    options[2] = UP_PAN_DAMAGE;
}


// ==============================
// RANDOMIZE PLACEMENT
// ==============================

// Shuffle the three options
for (var i = array_length(options) - 1; i > 0; i--)
{
    var j = irandom(i);

    var temp = options[i];
    options[i] = options[j];
    options[j] = temp;
}


// Assign randomized positions
choice_1 = options[0];
choice_2 = options[1];
choice_3 = options[2];


// ==============================
// CARD SETTINGS
// ==============================

card_width = 340;
card_height = 320;
card_gap = 20;

hovered_card = 0;