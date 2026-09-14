// Inherit the parent event
event_inherited();

obj_settings_music.music_volume -= 0.1;
obj_settings_music.music_volume = max(1, obj_settings_music.music_volume);