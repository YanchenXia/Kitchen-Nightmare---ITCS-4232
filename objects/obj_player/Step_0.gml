if (global.game_paused) 
{
    exit;
}

if (global.game_over)
{
    exit;
}

// Get movement input
var move_x = keyboard_check(ord("D")) - keyboard_check(ord("A"));
var move_y = keyboard_check(ord("S")) - keyboard_check(ord("W"));

// Prevent diagonal movement from being faster
if (move_x != 0 || move_y != 0)
{
    var move_length = point_distance(0, 0, move_x, move_y);

    move_x /= move_length;
    move_y /= move_length;
}

// ==============================
// MOVE WITH OBSTACLE COLLISION
// ==============================

var move_amount_x = move_x * move_speed;
var move_amount_y = move_y * move_speed;


// Horizontal movement
if (!place_meeting(
    x + move_amount_x,
    y,
    obj_kitchen_obstacle
))
{
    x += move_amount_x;
}


// Vertical movement
if (!place_meeting(
    x,
    y + move_amount_y,
    obj_kitchen_obstacle
))
{
    y += move_amount_y;
}

if (move_x != 0 || move_y != 0)
{
    if (sprite_index != spr_walkingchef)
    {
        sprite_index = spr_walkingchef;
        image_index = 0;
    }
}
else
{
    if (sprite_index != spr_chef)
    {
        sprite_index = spr_chef;
        image_index = 0;
    }
}

// Track facing direction
if (move_x > 0)
{
    facing = 1;
}
else if (move_x < 0)
{
    facing = -1;
}

// Keep player inside room
x = clamp(x, 16, room_width - 16);
y = clamp(y, 16, room_height - 16);

// ==============================
// AUTO KNIFE ATTACK
// ==============================

attack_timer--;

if (attack_timer <= 0)
{
    if (instance_exists(obj_enemy))
    {
        var target = instance_nearest(x, y, obj_enemy);

        if (target != noone)
        {
            var target_distance = point_distance(
                x, y,
                target.x, target.y
            );

            if (target_distance <= attack_range)
            {
                var attack_dir = point_direction(
                    x, y,
                    target.x, target.y
                );

                // Knife attack
                var spawn_distance = 40;

                var spawn_x = x + lengthdir_x(
                    spawn_distance,
                    attack_dir
                );

                var spawn_y = y + lengthdir_y(
                    spawn_distance,
                    attack_dir
                );

                var knife = instance_create_depth(
                    spawn_x,
                    spawn_y,
                    depth - 1,
                    obj_knife
                );

                knife.direction = attack_dir;
                knife.image_angle = attack_dir;
                knife.speed = 8;
                knife.damage = knife_damage;

                attack_timer = attack_delay;
            }
        }
    }
}

// ==============================
// FRYING PAN ATTACK
// ==============================

if (pan_unlocked)
{
    pan_timer--;

    if (pan_timer <= 0)
    {
        var check_left;
        var check_right;

        // Detection area depends on facing direction
        if (facing == 1)
        {
            // Facing right
            check_left = x;
            check_right = x + pan_range;
        }
        else
        {
            // Facing left
            check_left = x - pan_range;
            check_right = x;
        }

        // Look for ANY enemy in front of player
        var pan_target = collision_rectangle(
            check_left,
            y - pan_half_height,
            check_right,
            y + pan_half_height,
            obj_enemy,
            false,
            true
        );

        // Only swing if something is actually there
        if (pan_target != noone)
        {
            var effect_x = x + (pan_offset * facing);
            var effect_y = y;

            var pan = instance_create_depth(
                effect_x,
                effect_y,
                depth - 2,
                obj_attack_fx
            );

            pan.image_xscale = pan_scale * facing;
            pan.image_yscale = pan_scale;

            pan.damage = pan_damage;

            // Swing SFX only happens when an enemy triggered it
           var sfx = audio_play_sound(snd_pan_hit, 1, false);

           if (global.sfx_muted)
             {
                audio_sound_gain(sfx, 0, 0);
             }
          else
            {
               audio_sound_gain(sfx, global.sfx_volume, 0);
             }

            pan_timer = pan_attack_delay;
        }
    }
}

// ==============================
// LEVEL UP
// ==============================

if (xp >= xp_to_level && !global.game_paused)
{
    xp -= xp_to_level;
    level += 1;
    xp_to_level += 3;

    global.game_paused = true;

    instance_create_layer(0, 0, "Instances", obj_levelup_menu);
}

// ==============================
// HURT / INVINCIBILITY TIMER
// ==============================

if (hurt_timer > 0)
{
    hurt_timer--;
    image_blend = c_red;
}
else
{
    image_blend = c_white;
}

// ==============================
// PLAYER DEATH
// ==============================

if (hp <= 0)
{
    instance_destroy();
}