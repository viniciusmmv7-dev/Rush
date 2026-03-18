if (keyboard_check_pressed(vk_f11))
{
    window_set_fullscreen(!window_get_fullscreen());
}
// =================
// ATIVAR COLISOES POR MUNDO
// =================

// =================
// PARALLAX
// =================

var cam = view_camera[0];
var cam_x = camera_get_view_x(cam);
var cam_y = camera_get_view_y(cam);

// WORLD 0
if (global.current_world == 0)
{
    layer_set_visible(layer_p0_1, true);
    layer_set_visible(layer_p0_2, true);
    layer_set_visible(layer_p0_3, true);
    layer_set_visible(layer_p0_4, true);

    layer_set_visible(layer_p1_1, false);
    layer_set_visible(layer_p1_2, false);
    layer_set_visible(layer_p1_3, false);
    layer_set_visible(layer_p1_4, false);

    layer_x(layer_p0_1, cam_x * parallax_1);
    layer_x(layer_p0_2, cam_x * parallax_2);
    layer_x(layer_p0_3, cam_x * parallax_3);
    layer_x(layer_p0_4, cam_x * parallax_4);
}

// WORLD 1
else
{
    layer_set_visible(layer_p0_1, false);
    layer_set_visible(layer_p0_2, false);
    layer_set_visible(layer_p0_3, false);
    layer_set_visible(layer_p0_4, false);

    layer_set_visible(layer_p1_1, true);
    layer_set_visible(layer_p1_2, true);
    layer_set_visible(layer_p1_3, true);
    layer_set_visible(layer_p1_4, true);

    layer_x(layer_p1_1, cam_x * parallax_1);
    layer_x(layer_p1_2, cam_x * parallax_2);
    layer_x(layer_p1_3, cam_x * parallax_3);
    layer_x(layer_p1_4, cam_x * parallax_4);
}

// =================
// TIMER SPEEDRUN
// =================
if (instance_exists(obj_player))
{
    if (!obj_player.is_dead)
        global.run_time += 1;
}

// =================
// CONTROLE HUD CENOURA
// =================
if (global.g_show_hud > 0)
{
    global.g_show_hud--;
    cenoura_x = lerp(cenoura_x, cenoura_x_visible, cenoura_lerp_speed);
}
else
{
    cenoura_x = lerp(cenoura_x, cenoura_x_hidden, cenoura_lerp_speed);
}



