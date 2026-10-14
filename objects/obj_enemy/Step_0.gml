if (global.game_paused)
{
	exit;
}

if (global.game_over)
{
    exit;
}

if (instance_exists(obj_player))
{
    var dir = point_direction(x, y, obj_player.x, obj_player.y);

    x += lengthdir_x(move_speed, dir);
    y += lengthdir_y(move_speed, dir);
}

// Hit flash
if (hit_flash_timer > 0)
{
    hit_flash_timer--;
    image_blend = c_yellow;
}
else
{
    image_blend = c_white;
}