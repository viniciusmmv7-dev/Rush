broken = false;

break_block = function()
{
    if (broken) return;

    broken = true;

    sprite_index = spr_bld;
    image_index = 0;
    image_speed = 1;

    solid = false;

    // Tremor da câmera
    if (instance_exists(obj_cam))
    {
        with (obj_cam)
        {
            shake_intensity = 25; // pode ajustar
        }
    }
};

broken = false;

sprite_index = spr_bld;
image_index = 0;
image_speed = 0; // ← ISSO TRAVA NO FRAME 0