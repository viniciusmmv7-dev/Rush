// Efeito de flip
base_y = y;
flip_speed = 0;
flip_dir = 1;

// Controle de destruição
collected = false;

// ID único
if (!variable_instance_exists(id, "my_id"))
{
    my_id = string(room) + "_" + string(x) + "_" + string(y);
}

// Criar mapa global
if (!variable_global_exists("g_coletadas"))
{
    global.g_coletadas = ds_map_create();
}

// Se já foi coletada antes
if (ds_map_exists(global.g_coletadas, my_id))
{
    instance_destroy();
}