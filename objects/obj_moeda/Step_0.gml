if (!collected)
{
    y = base_y + sin(current_time * 0.005) * 4;

    if (place_meeting(x, y, obj_player))
    {
        collected = true;

        audio_play_sound(S_coletavel, 1, false);

        global.g_moedas += 1;
        global.g_show_hud = 120;

        ds_map_add(global.g_coletadas_moeda, my_id, true);

        sprite_index = Spr_moeda_Exp;
        image_index = 0;
        image_speed = 1;
    }
}
else
{
    if (image_index >= image_number - 1)
    {
        instance_destroy();
    }
}
