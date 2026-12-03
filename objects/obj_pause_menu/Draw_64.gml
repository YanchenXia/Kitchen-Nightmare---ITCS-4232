// ==============================
// GUI POSITIONS
// ==============================

var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

var panel_w = min(panel_width, gui_w - 32);
var panel_h = min(panel_height, gui_h - 32);

var panel_x = (gui_w - panel_w) / 2;
var panel_y = (gui_h - panel_h) / 2;

var cx = gui_w / 2;


// ==============================
// DARKEN GAME BACKGROUND
// ==============================

draw_set_alpha(0.82);
draw_set_color(c_black);

draw_rectangle(
    0, 0,
    gui_w, gui_h,
    false
);

draw_set_alpha(1);


// ==============================
// MENU PANEL
// ==============================

draw_set_color(
    make_color_rgb(32, 34, 44)
);

draw_rectangle(
    panel_x,
    panel_y,
    panel_x + panel_w,
    panel_y + panel_h,
    false
);


// Panel border
draw_set_color(
    make_color_rgb(90, 90, 110)
);

draw_rectangle(
    panel_x,
    panel_y,
    panel_x + panel_w,
    panel_y + panel_h,
    true
);


// ==============================
// PAUSED TITLE
// ==============================

draw_set_color(c_white);

draw_set_halign(fa_center);
draw_set_valign(fa_top);

draw_set_font(fnt_menu);

draw_text(
    cx,
    panel_y + 25,
    "PAUSED"
);

draw_set_font(fnt_help);

draw_text(
    cx,
    panel_y + 75,
    "KITCHEN NIGHTMARE"
);


// ==============================
// PLAYER STATISTICS
// ==============================

var p = instance_find(obj_player, 0);

if (p != noone)
{
    var left_x = panel_x + 50;
    var right_x = panel_x + panel_w * 0.55;

    draw_set_halign(fa_left);
    draw_set_font(fnt_help);


    // ==========================
    // HEALTH / PROGRESS
    // ==========================

    draw_set_color(c_yellow);

    draw_text(
        left_x,
        panel_y + 125,
        "CHEF STATUS"
    );


    // Health text
    draw_set_color(c_white);

    draw_text(
        left_x,
        panel_y + 170,
        "Health: "
        + string(max(0, p.hp))
        + " / "
        + string(p.max_hp)
    );


    // Health bar
    var health_percent = clamp(
        p.hp / max(1, p.max_hp),
        0,
        1
    );

    var bar_width = panel_w * 0.38;
    var bar_height = 16;

    var health_y = panel_y + 215;

    draw_set_color(c_dkgray);

    draw_rectangle(
        left_x,
        health_y,
        left_x + bar_width,
        health_y + bar_height,
        false
    );

    draw_set_color(c_red);

    draw_rectangle(
        left_x,
        health_y,
        left_x + bar_width * health_percent,
        health_y + bar_height,
        false
    );


    // Level
    draw_set_color(c_white);

    draw_text(
        left_x,
        panel_y + 260,
        "Level: " + string(p.level)
    );


    // XP
    draw_text(
        left_x,
        panel_y + 300,
        "XP: "
        + string(p.xp)
        + " / "
        + string(p.xp_to_level)
    );


    // XP bar
    var xp_percent = clamp(
        p.xp / max(1, p.xp_to_level),
        0,
        1
    );

    var xp_y = panel_y + 345;

    draw_set_color(c_dkgray);

    draw_rectangle(
        left_x,
        xp_y,
        left_x + bar_width,
        xp_y + bar_height,
        false
    );

    draw_set_color(c_yellow);

    draw_rectangle(
        left_x,
        xp_y,
        left_x + bar_width * xp_percent,
        xp_y + bar_height,
        false
    );


    // ==========================
// WEAPON STATISTICS
// ==========================

draw_set_font(fnt_help);
draw_set_halign(fa_left);

draw_set_color(c_yellow);

draw_text(
    right_x,
    panel_y + 125,
    "WEAPONS"
);


// ==========================
// WEAPON ICON SETTINGS
// ==========================

// Maximum size for each icon
var icon_width = 80;
var icon_height = 65;

var icon_x = right_x + 40;
var text_x = right_x + 90;


// ==========================
// KNIFE ICON
// ==========================

// Scale sprite to fit icon area
// without stretching its proportions
var knife_scale = min(
    icon_width / sprite_get_width(spr_knife),
    icon_height / sprite_get_height(spr_knife)
);

var knife_icon_y = panel_y + 205;

// Account for sprite origin
draw_sprite_ext(
    spr_knife,
    0,
    icon_x + (
        sprite_get_xoffset(spr_knife)
        - sprite_get_width(spr_knife) / 2
    ) * knife_scale,
    knife_icon_y + (
        sprite_get_yoffset(spr_knife)
        - sprite_get_height(spr_knife) / 2
    ) * knife_scale,
    knife_scale,
    knife_scale,
    0,
    c_white,
    1
);


// ==========================
// KNIFE STATS
// ==========================

draw_set_color(c_white);

draw_text(
    text_x,
    panel_y + 165,
    "Knife"
);

draw_text(
    text_x,
    panel_y + 200,
    "Damage: " + string(p.knife_damage)
);


// Convert attack delay to attacks/second
var knife_speed = room_speed / max(
    1,
    p.attack_delay
);

draw_text_transformed(
    text_x,
    panel_y + 235,
    "Speed: "
    + string_format(knife_speed, 1, 2)
    + "/sec",
    0.8,
    0.8,
    0
);


// ==========================
// FRYING PAN ICON
// ==========================

var pan_scale_icon = min(
    icon_width / sprite_get_width(spr_frying_pan),
    icon_height / sprite_get_height(spr_frying_pan)
);

var pan_icon_y = panel_y + 325;

// Gray out icon when locked
var pan_icon_color = c_white;

if (!p.pan_unlocked)
{
    pan_icon_color = c_gray;
}

draw_sprite_ext(
    spr_frying_pan,
    0,
    icon_x + (
        sprite_get_xoffset(spr_frying_pan)
        - sprite_get_width(spr_frying_pan) / 2
    ) * pan_scale_icon,
    pan_icon_y + (
        sprite_get_yoffset(spr_frying_pan)
        - sprite_get_height(spr_frying_pan) / 2
    ) * pan_scale_icon,
    pan_scale_icon,
    pan_scale_icon,
    0,
    pan_icon_color,
    1
);


	// ==========================
	// FRYING PAN STATS
	// ==========================

	draw_set_color(c_white);

	draw_text(
	    text_x,
	    panel_y + 275,
	    "Frying Pan"
	);

	if (p.pan_unlocked)
	{
	    draw_text(
	        text_x,
	        panel_y + 310,
	        "Damage: " + string(p.pan_damage)
	    );
	}
	else
	{
	    draw_set_color(c_gray);

	    draw_text(
	        text_x,
	        panel_y + 310,
	        "Locked"
	    );
	}
}


// ==============================
// BUTTON POSITIONS
// ==============================

var total_button_width =
    (button_width * 2) + button_gap;

var resume_left =
    (gui_w - total_button_width) / 2;

var resume_right =
    resume_left + button_width;

var quit_left =
    resume_right + button_gap;

var quit_right =
    quit_left + button_width;

var button_top =
    panel_y + panel_h - 80;

var button_bottom =
    button_top + button_height;


// ==============================
// RESUME BUTTON
// ==============================

if (hover_resume)
{
    draw_set_color(
        make_color_rgb(90, 120, 155)
    );
}
else
{
    draw_set_color(
        make_color_rgb(65, 85, 110)
    );
}

draw_rectangle(
    resume_left,
    button_top,
    resume_right,
    button_bottom,
    false
);


// ==============================
// QUIT BUTTON
// ==============================

if (hover_quit)
{
    draw_set_color(
        make_color_rgb(175, 75, 75)
    );
}
else
{
    draw_set_color(
        make_color_rgb(125, 55, 65)
    );
}

draw_rectangle(
    quit_left,
    button_top,
    quit_right,
    button_bottom,
    false
);


// ==============================
// BUTTON TEXT
// ==============================

draw_set_font(fnt_help);
draw_set_color(c_white);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);


// RESUME
var resume_text = "RESUME";

var resume_scale = min(
    0.8,
    (button_width - 20) / max(1, string_width(resume_text)),
    (button_height - 10) / max(1, string_height(resume_text))
);

draw_text_transformed(
    (resume_left + resume_right) / 2,
    (button_top + button_bottom) / 2,
    resume_text,
    resume_scale,
    resume_scale,
    0
);


// MAIN MENU
var menu_text = "MAIN MENU";

var menu_scale = min(
    0.8,
    (button_width - 20) / max(1, string_width(menu_text)),
    (button_height - 10) / max(1, string_height(menu_text))
);

draw_text_transformed(
    (quit_left + quit_right) / 2,
    (button_top + button_bottom) / 2,
    menu_text,
    menu_scale,
    menu_scale,
    0
);


// ==============================
// RESET DRAW SETTINGS
// ==============================

draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_set_color(c_white);
draw_set_alpha(1);