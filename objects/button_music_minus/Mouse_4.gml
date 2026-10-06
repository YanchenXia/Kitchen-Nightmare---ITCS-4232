y = ystart + 4

global.music_volume -= 0.1;
global.music_volume = max(0, global.music_volume);
audio_sound_gain(snd_music_menu, global.music_volume, 0);