// Don't spawn enemies while the level-up menu is open
if (global.game_paused)
{
    exit;
}


// Count down spawn timer
spawn_timer--;


// Spawn enemy
if (spawn_timer <= 0)
{
    // Only spawn if we're below the enemy limit
    if (instance_number(obj_enemy) < max_enemies)
    {
        var spawn_x;
        var spawn_y;

        // Pick one of the four sides of the room
        var side = irandom(3);

        switch (side)
        {
            // TOP
            case 0:
                spawn_x = random(room_width);
                spawn_y = -30;
            break;


            // BOTTOM
            case 1:
                spawn_x = random(room_width);
                spawn_y = room_height + 30;
            break;


            // LEFT
            case 2:
                spawn_x = -30;
                spawn_y = random(room_height);
            break;


            // RIGHT
            case 3:
                spawn_x = room_width + 30;
                spawn_y = random(room_height);
            break;
        }


        instance_create_depth(
            spawn_x,
            spawn_y,
            0,
            obj_enemy
        );
    }


    // Reset timer
    spawn_timer = spawn_delay;
}