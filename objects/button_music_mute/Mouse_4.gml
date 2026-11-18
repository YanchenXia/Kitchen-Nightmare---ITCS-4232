y = ystart + 4

global.music_muted = !global.music_muted;

if (global.current_music != -1)
{
    if (global.music_muted)
    {
        audio_sound_gain(global.current_music, 0, 0);
    }
    else
    {
        audio_sound_gain(
            global.current_music,
            global.music_volume,
            0
        );
    }
}