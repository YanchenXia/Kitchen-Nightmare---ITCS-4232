if (!variable_global_exists("music_volume"))
{
    global.music_volume = 0.6;
}

if (!variable_global_exists("music_track"))
{
    global.music_track = 0;
}

if (!variable_global_exists("current_music"))
{
    global.current_music = -1;
}

if (!variable_global_exists("music_muted"))
{
    global.music_muted = false;
}

if (!variable_global_exists("sfx_muted"))
{
    global.sfx_muted = false;
}

if (!variable_global_exists("sfx_volume"))
{
    global.sfx_volume = 0.8;
}

if (global.current_music == -1 || !audio_is_playing(global.current_music))
{
    if (global.music_track == 0)
    {
        global.current_music = audio_play_sound(snd_music_menu, 1, true);
    }
    else
    {
        global.current_music = audio_play_sound(snd_music_2, 1, true);
    }
}

if (global.current_music != -1)
{
    var music_gain = global.music_volume;

    if (global.music_muted)
    {
        music_gain = 0;
    }

    audio_sound_gain(global.current_music, music_gain, 0);
}