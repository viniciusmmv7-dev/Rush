
// ===============================
// LOOK AHEAD
// ===============================
var look_ahead = 0;

if (instance_exists(target))
{
    look_ahead = target.velh * 8;
}

// ===============================
// TAMANHOS
// ===============================
var cam_w = view_w;
var cam_h = view_h;

// ===============================
// POSIÇÃO ATUAL
// ===============================
var cam_x = camera_get_view_x(cam);
var cam_y = camera_get_view_y(cam);

// ===============================
// POSIÇÃO BASE
// ===============================
if (mode == "player" && instance_exists(target))
{
    var target_x = (target.x + look_ahead) - cam_w * 0.5;
    var target_y = target.y - cam_h * 0.7;

    cam_x = lerp(cam_x, target_x, drag_speed);
    cam_y = lerp(cam_y, target_y, drag_speed);
}

// ===============================
// LIMITAR DENTRO DA ROOM
// ===============================
cam_x = clamp(cam_x, 0, room_width  - cam_w);
cam_y = clamp(cam_y, 0, room_height - cam_h);

// ===============================
// SHAKE
// ===============================
var shake_x = 0;
var shake_y = 0;

if (shake_intensity > 0)
{
    shake_x = random_range(-shake_intensity, shake_intensity);
    shake_y = random_range(-shake_intensity, shake_intensity);

    shake_intensity *= shake_decay;

    if (shake_intensity < 0.2)
        shake_intensity = 0;
}

// ===============================
// APLICAR CAMERA (UMA VEZ SÓ)
// ===============================
camera_set_view_pos(
    cam,
    cam_x + shake_x,
    cam_y + shake_y
);