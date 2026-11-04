if (global.game_paused)
{
    exit;
}

if (global.game_over)
{
    exit;
}


switch (state)
{
    // ==============================
    // CHASE PLAYER
    // ==============================
    case STATE_CHASE:
    {
        if (instance_exists(obj_player))
        {
            // Walking animation
            if (sprite_index != spr_walkingfridge)
            {
                sprite_index = spr_walkingfridge;
                image_index = 0;
                image_speed = 1;
            }


            // Move toward player
            var dir = point_direction(
                x,
                y,
                obj_player.x,
                obj_player.y
            );

            x += lengthdir_x(move_speed, dir);
            y += lengthdir_y(move_speed, dir);
        }


        // Count down until attack
        open_timer--;


        if (open_timer <= 0)
        {
            state = STATE_OPEN;

            sprite_index = spr_openfridge;
            image_index = 0;
            image_speed = 1;

            has_spawned_food = false;
        }
    }
    break;



    // ==============================
    // OPEN / SUMMON ATTACK
    // ==============================
    case STATE_OPEN:
    {
        // Do NOT move while opening


        // Spawn enemies around middle
        // of opening animation
        if (
            image_index >= 1
            && !has_spawned_food
        )
        {
            has_spawned_food = true;


            // Example: summon 3 enemies

            instance_create_depth(
                x - 60,
                y + 30,
                depth - 1,
                obj_enemy
            );

            instance_create_depth(
                x,
                y + 60,
                depth - 1,
                obj_rat
            );

            instance_create_depth(
                x + 60,
                y + 30,
                depth - 1,
                obj_potato
            );
        }


        // When opening animation finishes
        if (image_index >= image_number - 1)
        {
            state = STATE_CHASE;

            sprite_index = spr_walkingfridge;
            image_index = 0;
            image_speed = 1;

            open_timer = open_delay;
        }
    }
    break;
}