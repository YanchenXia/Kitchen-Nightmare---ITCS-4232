other.hp -= damage;

// Flash enemy
other.hit_flash_timer = 5;

// Knock enemy away from pan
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
	// ==============================
	// HIT EFFECT
	// ==============================

	instance_create_depth(
	    other.x,
	    other.y,
	    other.depth - 2,
	    obj_hitfx
	);

    
    var sfx = audio_play_sound(snd_pan_hit_enemy, 1, false);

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