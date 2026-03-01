
draw_self();

var _player = instance_nearest(x, y, obj_player);

if (_player != noone)
{
    var _dist = point_distance(x, y, _player.x, _player.y);

    if (_dist <= interaction_distance)
    {
        draw_set_halign(fa_center);
        draw_text(x, y - 40, "Q");
    }
}
