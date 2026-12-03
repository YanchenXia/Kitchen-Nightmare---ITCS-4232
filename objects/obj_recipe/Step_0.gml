// ==============================
// XP MAGNETIZATION
// ==============================

// Don't move XP while paused or game over
if (global.game_paused || global.game_over)
{
    exit;
}


// Find player
var p = instance_find(obj_player, 0);

if (p == noone)
{
    exit;
}


// Calculate distance to player
var dist = point_distance(
    x, y,
    p.x, p.y
);


// ==============================
// CHECK MAGNET RANGE
// ==============================

if (dist <= magnet_range && dist > 0)
{
    // Direction toward player
    var dir = point_direction(
        x, y,
        p.x, p.y
    );


    // Increase speed as XP gets closer
    var attraction = 1 - (dist / magnet_range);

    var magnet_speed = lerp(
        magnet_min_speed,
        magnet_max_speed,
        attraction
    );


    // Prevent overshooting the player
    var move_distance = min(
        magnet_speed,
        dist
    );


    // Move XP toward player
    x += lengthdir_x(
        move_distance,
        dir
    );

    y += lengthdir_y(
        move_distance,
        dir
    );
}