var p = obj_player;

if (!instance_exists(p)) exit;

if (keyboard_check_pressed(ord("1")))
{
    with (obj_player)
    {
        knife_damage += 1;
    }

    global.game_paused = false;
    instance_destroy();
}

if (keyboard_check_pressed(ord("2")))
{
    with (obj_player)
    {
        attack_delay = max(8, attack_delay - 5);
    }

    global.game_paused = false;
    instance_destroy();
}

if (keyboard_check_pressed(ord("3")))
{
    with (obj_player)
    {
        move_speed += 0.5;
    }

    global.game_paused = false;
    instance_destroy();
}