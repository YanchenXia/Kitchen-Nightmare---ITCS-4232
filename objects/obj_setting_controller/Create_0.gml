display_set_gui_size(1280, 720);

// Initialize music settings
if (!variable_global_exists("music_volume"))
{
    global.music_volume = 0.25;
}

if (!variable_global_exists("music_muted"))
{
    global.music_muted = false;
}

if (!variable_global_exists("music_track"))
{
    global.music_track = 0;
}

if (!variable_global_exists("current_music"))
{
    global.current_music = -1;
}

// Only start music if there is no active music instance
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

// Always apply the saved mute setting
var music_gain = global.music_volume;

if (global.music_muted)
{
    music_gain = 0;
}

if (global.current_music != -1)
{
    audio_sound_gain(global.current_music, music_gain, 0);
}