if (global.current_world != world_origin)
{
    visible = false;
    exit; // impede o resto do código de rodar
}
else
{
    visible = true;
}
// Distância para o player
var _dist = point_distance(x, y, obj_player.x, obj_player.y);

// Define se pode interagir
pode_interagir = (_dist < 60);