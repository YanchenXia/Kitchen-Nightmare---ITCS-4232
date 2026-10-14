y = ystart + 4


if (global.music_volume > 0)
{
    global.previous_music_volume = global.music_volume;
    global.music_volume = 0;
}
else
{
    if (!variable_global_exists("previous_music_volume"))
    {
        global.previous_music_volume = 1;
    }

    global.music_volume = global.previous_music_volume;
}

audio_sound_gain(snd_music_menu, global.music_volume, 0);