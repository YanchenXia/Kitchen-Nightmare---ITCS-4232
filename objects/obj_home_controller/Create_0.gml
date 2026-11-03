// Initialize music volume
if (!variable_global_exists("music_volume"))
{
    global.music_volume = 0.6;
}

// Initialize selected music track
if (!variable_global_exists("music_track"))
{
    global.music_track = 0;
}

// Initialize current music handle
if (!variable_global_exists("current_music"))
{
    global.current_music = -1;
}

// Start music only if nothing is currently playing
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

// Apply music volume
audio_sound_gain(global.current_music, global.music_volume, 0);


/// SOUND EFFECT SETTINGS

// Initialize sound effect volume
if (!variable_global_exists("sfx_volume"))
{
    global.sfx_volume = 0.6;
}