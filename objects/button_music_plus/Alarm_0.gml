// Inherit the parent event
event_inherited();

obj_settings_music.music_volume += 0.1;
obj_settings_music.music_volume = min(0, obj_settings_music_volume);