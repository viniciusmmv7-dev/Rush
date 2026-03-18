// Ativar checkpoint
if (!ativado && place_meeting(x, y, obj_player))
{
    global.checkpoint_x = x;
    global.checkpoint_y = y;

    ativado = true;

    sprite_index = spr_save;
    image_index = 0;
    image_speed = 1;
}

// Travar no último frame
if (ativado)
{
    if (image_index >= image_number - 1)
    {
        image_index = image_number - 1;
        image_speed = 0;
    }
}