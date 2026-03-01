if (global.current_world != world_origin)
{
    visible = false;
    exit; // impede o resto do código de rodar
}
else
{
    visible = true;
    visible = true;
}
// Texto digitando
if (!finalizou)
{
    char_index += text_speed;
    
    var _len = string_length(texto_atual);
    
    texto_visivel = string_copy(texto_atual, 1, floor(char_index));
    
    if (char_index >= _len)
    {
        finalizou = true;
    }
}
else
{
    // ENTER vai pra próxima caixa
    if (keyboard_check_pressed(vk_enter))
    {
        dialog_index++;
        
        if (dialog_index >= array_length(dialogos))
        {
            instance_destroy();
            with (obj_player)
            {
                em_dialogo = false;
            }
        }
        else
        {
            texto_atual = dialogos[dialog_index];
            char_index = 0;
            texto_visivel = "";
            finalizou = false;
        }
    }
}