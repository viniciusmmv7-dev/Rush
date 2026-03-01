if (keyboard_check_pressed(vk_f11))
{
    window_set_fullscreen(!window_get_fullscreen());
}
// =================
// ATIVAR COLISOES POR MUNDO
// =================
with (obj_solid_w0)
{
    active = (global.current_world == 0);
    visible = (global.current_world == 0);
}

with (obj_solid_w1)
{
    active = (global.current_world == 1);
    visible = (global.current_world == 1);
}

// =================
// PARALLAX
// =================
var cam = view_camera[0];
var cam_x = camera_get_view_x(cam);
var cam_y = camera_get_view_y(cam);

if (global.current_world == 0)
{
    layer_set_visible(layer_bg_parallax0, true);
    layer_set_visible(layer_bg_parallax1, false);

    layer_x(layer_bg_parallax0, cam_x * parallax0_x);
    layer_y(layer_bg_parallax0, cam_y * parallax0_y);
}
else
{
    layer_set_visible(layer_bg_parallax0, false);
    layer_set_visible(layer_bg_parallax1, true);

    layer_x(layer_bg_parallax1, cam_x * parallax1_x);
    layer_y(layer_bg_parallax1, cam_y * parallax1_y);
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



