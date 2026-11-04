other.hp -= damage;

// Flash enemy
other.hit_flash_timer = 5;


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