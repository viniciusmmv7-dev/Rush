// Inherit the parent event
event_inherited();

if (is_dead)
{
    if (sprite_index != spr_slime_dead)
    {
        sprite_index = spr_slime_dead;
        image_index = 0;
        image_speed = 1.5;
    }

    if (image_index >= image_number - 1)
    {
        instance_destroy();
    }

    exit;
}