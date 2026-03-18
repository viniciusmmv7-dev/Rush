if (instance_exists(owner))
{
    x = owner.x + owner.facing * 10;
    y = owner.y - 6;

    image_xscale = owner.facing;
}
else
{
    instance_destroy();
}