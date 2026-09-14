// Get movement input
var move_x = keyboard_check(ord("D")) - keyboard_check(ord("A"));
var move_y = keyboard_check(ord("S")) - keyboard_check(ord("W"));


// Prevent diagonal movement from being faster
if (move_x != 0 || move_y != 0)
{
    var move_length = point_distance(0, 0, move_x, move_y);

    move_x /= move_length;
    move_y /= move_length;
}


// Move player
x += move_x * move_speed;
y += move_y * move_speed;


// Keep player inside room
x = clamp(x, 16, room_width - 16);
y = clamp(y, 16, room_height - 16);