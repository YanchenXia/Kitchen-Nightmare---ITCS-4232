var time_left = max(0, ceil(run_length - run_time));

var minutes = floor(time_left / 60);
var seconds = time_left mod 60;

var time_text;

if (seconds < 10)
{
    time_text =
        string(minutes)
        + ":0"
        + string(seconds);
}
else
{
    time_text =
        string(minutes)
        + ":"
        + string(seconds);
}


draw_set_font(fnt_help);
draw_set_color(c_white);

draw_set_halign(fa_center);
draw_set_valign(fa_top);

draw_text(
    display_get_gui_width() / 2,
    20,
    time_text
);


// Reset
draw_set_halign(fa_left);
draw_set_valign(fa_top);