// Pause spawning during level-up menu
if (global.game_paused)
{
    exit;
}

if (global.game_over)
{
    exit;
}

if (global.run_complete)
{
    exit;
}

// ==============================
// DIFFICULTY SETTINGS
// ==============================

switch (global.difficulty_level)
{
    case 1:
        spawn_delay = 100;
        max_enemies = 12;
    break;

    case 2:
        spawn_delay = 95;
        max_enemies = 14;
    break;

    case 3:
        spawn_delay = 90;
        max_enemies = 16;
    break;

    case 4:
        spawn_delay = 82;
        max_enemies = 18;
    break;

    case 5:
        spawn_delay = 75;
        max_enemies = 21;
    break;

    case 6:
        spawn_delay = 68;
        max_enemies = 24;
    break;

    case 7:
        spawn_delay = 60;
        max_enemies = 28;
    break;

    case 8:
        spawn_delay = 54;
        max_enemies = 32;
    break;

    case 9:
        spawn_delay = 48;
        max_enemies = 36;
    break;

    case 10:
        spawn_delay = 42;
        max_enemies = 40;
    break;
}


// Countdown
spawn_timer--;


if (spawn_timer <= 0)
{
    if (instance_number(obj_enemy) < max_enemies)
    {
        // Get current camera
        var cam = view_camera[0];

        var cam_x = camera_get_view_x(cam);
        var cam_y = camera_get_view_y(cam);

        var cam_w = camera_get_view_width(cam);
        var cam_h = camera_get_view_height(cam);

        // How far outside the screen enemies appear
        var spawn_margin = 75;

        var spawn_x;
        var spawn_y;

        // Choose screen edge
        var side = irandom(3);

        switch (side)
        {
            // TOP
            case 0:
                spawn_x = random_range(
                    cam_x,
                    cam_x + cam_w
                );

                spawn_y = cam_y - spawn_margin;
            break;


            // BOTTOM
            case 1:
                spawn_x = random_range(
                    cam_x,
                    cam_x + cam_w
                );

                spawn_y = cam_y + cam_h + spawn_margin;
            break;


            // LEFT
            case 2:
                spawn_x = cam_x - spawn_margin;

                spawn_y = random_range(
                    cam_y,
                    cam_y + cam_h
                );
            break;


            // RIGHT
            case 3:
                spawn_x = cam_x + cam_w + spawn_margin;

                spawn_y = random_range(
                    cam_y,
                    cam_y + cam_h
                );
            break;
        }


		var enemy_to_spawn = obj_enemy;

		var roll = irandom(99);

		// Late game
		if (global.difficulty_level >= 7)
		{
		    if (roll < 25)
		    {
		        enemy_to_spawn = obj_rat;
		    }
		    else if (roll < 50)
		    {
		        enemy_to_spawn = obj_potato;
		    }
		}

		// Mid game
		else if (global.difficulty_level >= 4)
		{
		    if (roll < 20)
		    {
		        enemy_to_spawn = obj_rat;
		    }
		    else if (roll < 35)
		    {
		        enemy_to_spawn = obj_potato;
		    }
		}

		// Early-mid game
		else if (global.difficulty_level >= 3)
		{
		    if (roll < 15)
		    {
		        enemy_to_spawn = obj_potato;
		    }
		}
		instance_create_depth(
		    spawn_x,
		    spawn_y,
		    0,
		    enemy_to_spawn
		);
	}

    // Randomized delay
    spawn_timer = irandom_range(
        spawn_delay - 10,
        spawn_delay + 10
    );
}