// Don't advance time while paused or game over
if (global.game_paused || global.game_over)
{
    exit;
}


// ==============================
// RUN TIMER
// ==============================

run_time += 1 / room_speed;


// ==============================
// DIFFICULTY PROGRESSION
// ==============================

if (run_time < 30)
{
    global.difficulty_level = 1;
}
else if (run_time < 60)
{
    global.difficulty_level = 2;
}
else if (run_time < 90)
{
    global.difficulty_level = 3;
}
else if (run_time < 120)
{
    global.difficulty_level = 4;
}
else if (run_time < 150)
{
    global.difficulty_level = 5;
}
else if (run_time < 180)
{
    global.difficulty_level = 6;
}
else if (run_time < 210)
{
    global.difficulty_level = 7;
}
else if (run_time < 240)
{
    global.difficulty_level = 8;
}
else if (run_time < 270)
{
    global.difficulty_level = 9;
}
else if (run_time < run_length)
{
    global.difficulty_level = 10;
}
else
{
    global.run_complete = true;
}