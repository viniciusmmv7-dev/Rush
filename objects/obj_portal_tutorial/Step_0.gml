var _p = instance_place(x, y, obj_player);

if (_p != noone)
{
    if (keyboard_check_pressed(ord("Q")))
    {
        with (_p)
        {
            is_transitioning = true;
            next_room = rm_tutorial;

            sprite_index = spr_player_troca;
            image_index = 0;
            image_speed = 1;
        }
    }
}