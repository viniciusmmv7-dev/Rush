if (keyboard_check_pressed(vk_down))
{

        atual += 1;
		
		margem = 20;
}

 
if (keyboard_check_pressed(vk_up))
{

        atual -- ;
		
		margem = 20;
}

 
atual = clamp(atual, 0 ,1);
margem = lerp(margem, 40, .1);

if (keyboard_check_pressed(vk_enter))
{
       ativa_menu();
}


ativa_menu = function()
{
    switch(atual)
    {
        case 0: // Jogar
            layer_sequence_create("sq_transicao", room_width / 2, room_height / 2, sq_transicao1);
            global.destino = rm_inicial;
        break;

        case 1: // Sair
            game_end();
        break;
    }
}


