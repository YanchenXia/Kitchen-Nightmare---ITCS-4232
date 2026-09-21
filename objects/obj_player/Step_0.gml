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
            var knife = instance_create_depth(
                x,
                y,
                depth - 1,
                obj_knife
            );

            knife.direction = point_direction(
                x,
                y,
                target.x,
                target.y
            );
			
			knife.image_angle = knife.direction;
            knife.speed = 8;
        }
    }

    attack_timer = attack_delay;
}