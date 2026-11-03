other.hp -= damage;

// Flash enemy
other.hit_flash_timer = 5;

// Knock enemy away from knife
var hit_dir = point_direction(x, y, other.x, other.y);

other.x += lengthdir_x(20, hit_dir);
other.y += lengthdir_y(20, hit_dir);


if (other.hp <= 0)
{
    instance_create_depth(
        other.x,
        other.y,
        0,
        obj_recipe
    );

    audio_play_sound(snd_knife_stab, 1, false);
    instance_destroy(other);
	
}

instance_destroy();