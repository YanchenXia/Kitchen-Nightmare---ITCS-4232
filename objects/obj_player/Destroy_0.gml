if (hp <= 0)
{
	audio_play_sound(snd_death, 1, false);
    global.game_over = true;
    instance_destroy();
}