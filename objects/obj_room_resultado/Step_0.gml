var _p = instance_place(x, y, obj_player);

if (_p != noone)
{
    if (keyboard_check_pressed(ord("Q")))
{
  
    with (obj_player)
    {
       // SALVAR RESULTADOS
global.final_time = global.run_time;
global.final_deaths = global.death_count;
global.final_coletaveis = global.g_coletaveis;
global.final_moedas = global.g_moedas;

// IR PARA RESULTADO
room_goto(rm_resultado);
    }
}
    }
	
