target = obj_player;

view_w = 740;
view_h = 460;

mode = "player";
drag_speed = 0.08;

gpu_set_texfilter(false);

// cria câmera
cam = camera_create_view(
    0, 0,
    view_w, view_h,
    0,
    noone,
    -1, -1, -1, -1
);

view_camera[0] = cam;
view_visible[0] = true;

// viewport ocupa tela inteira
view_set_wport(0, display_get_width());
view_set_hport(0, display_get_height());
// ===============================
// SCREEN SHAKE
// ===============================
shake_power = 0;
shake_decay = 0.85;
shake_intensity = 0;


