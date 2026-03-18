// ================= COLISOR =================
var _layer0 = layer_tilemap_get_id("Tiles_World0");
var _layer1 = layer_tilemap_get_id("Tiles_World1");

var colisor;

if (global.current_world == 0)
{
    colisor = [obj_solid_w0, obj_breakable, _layer0];
}
else
{
    colisor = [obj_solid_w1, obj_breakable, _layer1];
}


// ================= GRAVIDADE =================
velv += grav;

for (var i = 0; i < array_length(colisor); i++)
{
    if (place_meeting(x, y + velv, colisor[i]))
    {
        while (!place_meeting(x, y + sign(velv), colisor[i]))
        {
            y += sign(velv);
        }

        velv = 0;
        break;
    }
}

y += velv;


// ================= MOVIMENTO HORIZONTAL =================

var move = dir * walk_speed;

// posição da borda do inimigo
var edge_x;

if (dir == 1)
    edge_x = bbox_right + 20;
else
    edge_x = bbox_left - 20;

// checar chão na frente
var ground_ahead = false;

for (var i = 0; i < array_length(colisor); i++)
{
    if (place_meeting(edge_x, y + 16, colisor[i]))
    {
        ground_ahead = true;
        break;
    }
}

// se não tiver chão -> virar antes de andar
if (!ground_ahead)
{
    dir *= -1;
    move = 0;
}

// checar parede
for (var i = 0; i < array_length(colisor); i++)
{
    if (place_meeting(x + move, y, colisor[i]))
    {
        dir *= -1;
        move = 0;
        break;
    }
}

x += move;
image_xscale = dir;

// ================= INTERAÇÃO COM PLAYER =================

var p = instance_place(x, y, obj_player);

if (p != noone)
{
    // PLAYER CAINDO EM CIMA (stomp)
    if (p.velv > 0 && p.y < y)
    {
        p.velv = -6;
        is_dead = true;
    }
    else
    {
        // dano no player
        with (p)
        {
            scr_player_take_damage(1);
        }
    }
}
