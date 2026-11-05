// ==============================
// PLAYER MOVEMENT
// ==============================

move_speed = 4;

// 1 = facing right
// -1 = facing left
facing = 1;


// ==============================
// PLAYER HEALTH
// ==============================

hp = 100;
max_hp = 100;

hurt_timer = 0;


// ==============================
// KNIFE WEAPON
// ==============================

attack_timer = 0;
attack_delay = 45;
attack_range = 350;

knife_damage = 100;

// Keep this for future upgrades
projectile_count = 1;


// ==============================
// FRYING PAN WEAPON
// ==============================

// Player does NOT start with the pan
pan_unlocked = false;

// Pan attack stats
pan_damage = 2;

pan_timer = 0;

// Slower than knife
pan_attack_delay = 90;

// How large the swipe visual is
pan_scale = 0.3;

// How far in front of player the swipe appears
pan_offset = 35;

// How far in front the pan checks
pan_range = 120;

// How far above/below the player it checks
pan_half_height = 55;


// ==============================
// LEVEL / XP
// ==============================

xp = 0;
level = 1;
xp_to_level = 5;


// ==============================
// GLOBAL GAME STATE
// ==============================

global.game_paused = false;
global.game_over = false;
global.run_complete = false;

