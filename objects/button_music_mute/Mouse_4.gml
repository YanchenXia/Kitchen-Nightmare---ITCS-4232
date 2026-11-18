y = ystart + 4

if (global.music_volume > 0)
{
    // Save current volume
    global.previous_music_volume = global.music_volume;

    // Mute music
    global.music_volume = 0;
}
else
{
    // Restore previous volume
    if (!variable_global_exists("previous_music_volume"))
    {
        global.previous_music_volume = 0.8;
    }

    global.music_volume = global.previous_music_volume;
}

// Apply volume to whichever track is playing
if (global.current_music != -1)
{
    audio_sound_gain(
        global.current_music,
        global.music_volume,
        0
    );
}