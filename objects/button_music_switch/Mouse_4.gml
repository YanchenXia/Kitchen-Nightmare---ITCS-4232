y = ystart + 4

if (!variable_global_exists("music_track"))
{
    global.music_track = 0;
}

audio_stop_sound(snd_music_menu);
audio_stop_sound(snd_music_2);

if (global.music_track == 0)
{
    global.music_track = 1;
    global.current_music = audio_play_sound(snd_music_2, 1, true);
}
else
{
    global.music_track = 0;
    global.current_music = audio_play_sound(snd_music_menu, 1, true);
}

audio_sound_gain(global.current_music, global.music_volume, 0);