// Inherit the parent event
event_inherited();

var sfx = audio_play_sound(snd_start_game, 1, false);

    if (global.sfx_muted)
      {
         audio_sound_gain(sfx, 0, 0);
      }
    else
      {
         audio_sound_gain(sfx, global.sfx_volume, 0);
      }