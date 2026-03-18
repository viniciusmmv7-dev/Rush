// acertar inimigo
var hit = instance_place(x, y, obj_enemy_parent);

if (hit != noone)
{
    with (hit)
    {
        is_dead = true;
    }

    instance_destroy();
}

// ================= TILEMAP =================
var tile_layer;

if (global.current_world == 0)
    tile_layer = layer_tilemap_get_id("Tiles_World0");
else
    tile_layer = layer_tilemap_get_id("Tiles_World1");

var tile = tilemap_get_at_pixel(tile_layer, x, y);

if (tile != 0)
{
    // efeito de impacto
    var fx = instance_create_layer(x, y, layer, obj_fx_tiro);
    fx.sprite_index = spr_d;
    fx.image_speed = 1;

    instance_destroy();
}
