draw_self();

var bar_width = 40;
var bar_height = 5;

var bar_x = x - (bar_width / 2);
var bar_y = bbox_bottom + 6;

var health_percent = clamp(hp / max_hp, 0, 1);


// Border
draw_set_color(c_white);
draw_rectangle(
    bar_x - 1,
    bar_y - 1,
    bar_x + bar_width + 1,
    bar_y + bar_height + 1,
    true
);


// Empty health
draw_set_color(c_black);
draw_rectangle(
    bar_x,
    bar_y,
    bar_x + bar_width,
    bar_y + bar_height,
    false
);


// Remaining health
draw_set_color(c_red);
draw_rectangle(
    bar_x,
    bar_y,
    bar_x + (bar_width * health_percent),
    bar_y + bar_height,
    false
);


draw_set_color(c_white);