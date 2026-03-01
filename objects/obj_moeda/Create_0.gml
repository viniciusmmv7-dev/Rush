// Flutuação
base_y = y;

collected = false;

// ID único
my_id = string(room) + "_" + string(x) + "_" + string(y);

// Criar mapa global se não existir
if (!variable_global_exists("g_coletadas_moeda"))
{
    global.g_coletadas_moeda = ds_map_create();
}

// Se já foi coletada antes
if (ds_map_exists(global.g_coletadas_moeda, my_id))
{
    instance_destroy();
}