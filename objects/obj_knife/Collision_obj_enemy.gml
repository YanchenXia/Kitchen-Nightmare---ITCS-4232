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
	
	var sfx = audio_play_sound(snd_knife_stab, 1, false);

    if (global.sfx_muted)
      {
         audio_sound_gain(sfx, 0, 0);
      }
    else
      {
         audio_sound_gain(sfx, global.sfx_volume, 0);
      }
    instance_destroy(other);
	
}

instance_destroy();