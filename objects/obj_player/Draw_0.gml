if (glitch_timer > 0)
{
    var intensity = glitch_timer / glitch_duration;

    var draw_x = x + random_range(-3,3) * intensity;
    var draw_y = y + random_range(-3,3) * intensity;

    draw_sprite_ext(
        sprite_index,
        image_index,
        draw_x,
        draw_y,
        image_xscale * hit_scale_x,
        hit_scale_y,
        image_angle,
        merge_color(c_white, c_aqua, random(1) * intensity),
        1
    );
}
else
{
    draw_sprite_ext(
        sprite_index,
        image_index,
        x,
        y,
        image_xscale * hit_scale_x,
        hit_scale_y,
        0,
        c_white,
        1
    );
}

