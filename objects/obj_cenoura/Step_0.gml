if (!collected)
{
    y = base_y + sin(current_time * 0.005) * 4;

    image_xscale += flip_speed * flip_dir;

    if (image_xscale >= 1)
    {
        image_xscale = 1;
        flip_dir = -1;
    }

    if (image_xscale <= -1)
    {
        image_xscale = -1;
        flip_dir = 1;
    }

    if (place_meeting(x, y, obj_player))
    {
        collected = true;

        audio_play_sound(S_coletavel, 1, false);

        global.g_coletaveis += 1;
        global.g_show_hud = 120;

        if (!ds_map_exists(global.g_coletadas, my_id))
        {
            ds_map_add(global.g_coletadas, my_id, true);
        }

        sprite_index = spr_exp;
        image_index = 0;
        image_speed = 1;

        flip_speed = 0;
    }
}
else
{
    if (image_index >= image_number - 1)
    {
        instance_destroy();
    }
}
