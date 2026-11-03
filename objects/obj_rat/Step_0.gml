event_inherited();

// Face toward player
if (instance_exists(obj_player))
{
    if (obj_player.x < x)
    {
        // Player is to the left
        image_xscale = -1;
    }
    else
    {
        // Player is to the right
        image_xscale = 1;
    }
}