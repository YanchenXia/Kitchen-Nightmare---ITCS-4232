y = ystart + 4

global.music_volume -= 0.1;
global.music_volume = max(0, global.music_volume);

if (global.current_music != -1)
{
    var music_gain = global.music_volume;

    if (global.music_muted)
    {
        music_gain = 0;
    }

    audio_sound_gain(global.current_music, music_gain, 0);
}