if (other.hurt_timer <= 0)
{
    // Damage player
    other.hp -= 10;
	
	//Take Damage
	hp -= 1;

    // Give brief invincibility
    other.hurt_timer = 30;

    //// Knock player away
    //var hit_dir = point_direction(
    //    x,
    //    y,
    //    other.x,
    //    other.y
    //);

    //other.x += lengthdir_x(50, hit_dir);
    //other.y += lengthdir_y(50, hit_dir);
	
	//x -= lengthdir_x(10, hit_dir);
    //y -= lengthdir_y(10, hit_dir);
	
	// Kill enemy if health reaches zero
    if (hp <= 0)
    {
		
		instance_create_depth(
        other.x,
        other.y,
        0,
        obj_recipe
    );
	
        instance_destroy();
		
    }
}