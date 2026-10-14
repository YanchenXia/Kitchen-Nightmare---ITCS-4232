if (instance_exists(obj_player))
{
    var cam_w = camera_get_view_width(cam);
    var cam_h = camera_get_view_height(cam);

    var target_x = obj_player.x - cam_w / 2;
    var target_y = obj_player.y - cam_h / 2;

    // Keep camera inside room
    target_x = clamp(
        target_x,
        0,
        room_width - cam_w
    );

    target_y = clamp(
        target_y,
        0,
        room_height - cam_h
    );

    camera_set_view_pos(
        cam,
        target_x,
        target_y
    );
}