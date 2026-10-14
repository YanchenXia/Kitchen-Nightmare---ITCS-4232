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


// Move player
x += move_x * move_speed;
y += move_y * move_speed;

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


// Keep player inside room
x = clamp(x, 16, room_width - 16);
y = clamp(y, 16, room_height - 16);


//auto attack
attack_timer--;

if (attack_timer <= 0)
{
    if (instance_exists(obj_enemy))
    {
        var target = instance_nearest(x, y, obj_enemy);
	if (target != noone)
	{
	    var target_distance = point_distance(
	        x,
	        y,
	        target.x,
	        target.y
	    );

	    if (target_distance <= attack_range)
	    {
	        var attack_dir = point_direction(
	            x,
	            y,
	            target.x,
	            target.y
	        );
			
			// Attack effect
			var effect_distance = 25;

			var effect_x = x + lengthdir_x(
			    effect_distance,
			    attack_dir
			);

			var effect_y = y + lengthdir_y(
			    effect_distance,
			    attack_dir
			);

			var effect = instance_create_depth(
			    effect_x,
			    effect_y,
			    depth - 2,
			    obj_attack_fx
			);

			effect.image_angle = attack_dir;
			effect.image_xscale = 0.3;
			effect.image_yscale = 0.3;

			//knife attack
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

// Level up
if (xp >= xp_to_level && !global.game_paused)
{
    xp -= xp_to_level;
    level += 1;
    xp_to_level += 3;

    global.game_paused = true;

    instance_create_layer(0, 0, "Instances", obj_levelup_menu);
}

// Hurt / invincibility timer
if (hurt_timer > 0)
{
    hurt_timer--;
    image_blend = c_red;
}
else
{
    image_blend = c_white;
}

// Player death
if (hp <= 0)
{
    instance_destroy();
}