event_inherited();


// ==============================
// BOSS STATS
// ==============================

hp = 100;
max_hp = 100;

move_speed = 0.7;


// ==============================
// BOSS STATES
// ==============================

STATE_CHASE = 0;
STATE_OPEN = 1;

state = STATE_CHASE;


// ==============================
// ATTACK SETTINGS
// ==============================

// Time until fridge opens
open_timer = 180;

// About 3 seconds at 60 FPS
open_delay = 180;


// Used so enemies only spawn once
// during each opening animation
has_spawned_food = false;


// Start with normal fridge
sprite_index = spr_fridge;
image_speed = 0;