if (hp <= 0)
{
	var sfx = audio_play_sound(snd_death, 1, false);

    if (global.sfx_muted)
      {
         audio_sound_gain(sfx, 0, 0);
      }
    else
      {
         audio_sound_gain(sfx, global.sfx_volume, 0);
      }
    global.game_over = true;
    instance_destroy();
}