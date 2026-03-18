function scr_update_world_visual(){
var layer0 = layer_get_id("Tiles_World0");
var layer1 = layer_get_id("Tiles_World1");

layer_set_visible(layer0, global.current_world == 0);
layer_set_visible(layer1, global.current_world == 1);

// ===== BACKGROUND =====
var bg_layer = layer_get_id("Background"); // nome da sua layer

if (global.current_world == 0)
{
    layer_background_sprite(bg_layer, BG_W0_P0);
}
else
{
    layer_background_sprite(bg_layer, fundo_1);
}
}