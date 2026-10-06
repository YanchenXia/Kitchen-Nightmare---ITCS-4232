if (!variable_global_exists("music_volume"))
{
    global.music_volume = 0.8;
}

if (!audio_is_playing(snd_music_menu))
{
    audio_play_sound(snd_music_menu, 1, true);
}

audio_sound_gain(snd_music_menu, global.music_volume, 0);