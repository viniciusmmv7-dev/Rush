var nova_musica = -1;

switch (room)
{
    case rm_menu:
        nova_musica = S_menu;
    break;
    
    case rm_inicial:
        nova_musica = S_inicial;
    break;
    
    case rm_f1:
    case rm_f2:
    case rm_f3:
    case rm_f4:
    case rm_f5:
        nova_musica = S_fases;
    break;
}

// Só troca se for diferente
if (current_music != nova_musica)
{
    if (music_id != noone)
    {
        audio_stop_sound(music_id);
    }
    
    current_music = nova_musica;
    
    if (nova_musica != -1)
    {
        music_id = audio_play_sound(nova_musica, 1, true);
    }
}