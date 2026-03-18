function scr_player_animation()
{
    image_xscale = facing;

    // BLOQUEIO POR MORTE
    if (is_dead)
        return;

    // ================= MUNDO 1 =================
    if (global.current_world == 1)
    {
        // Carregando pulo → animação de carga
        if (charging)
        {
            sprite_index = spr_player_jumpchar;
            image_speed = 1;
        }
        // No ar
        else if (!chao)
        {
            if (velv < 0)
                sprite_index = spr_jumpup;  // subindo
            else
                sprite_index = spr_jump;    // descendo
            image_speed = 1;
        }
        // No chão
        else
        {
            if (abs(velh) < 0.1)
                sprite_index = spr_player_idle;
            else
                sprite_index = spr_run;
            image_speed = 1;
        }

        return;
    }

    // ================= MUNDO 0 =================
    // Bloqueio por override_anim (apenas para Run3)
    if (override_anim)
        return;

    // No ar
    if (!chao)
    {
        if (velv < 0)
            sprite_index = spr_jumpup;
        else
            sprite_index = spr_jump;
        image_speed = 1;
        return;
    }

    // Idle
    if (abs(velh) < 0.1)
    {
        if (run_charging && key_run) // parado segurando run → Run3
        {
            sprite_index = spr_player_run3;
            image_speed = 0.8;
            override_anim = true;
        }
        else
        {
            sprite_index = spr_player_idle;
            image_speed = 1;
            override_anim = false;
        }
        return;
    }

    // Corrida
    if (key_run) // correndo com run
    {
        sprite_index = spr_run2;
        image_speed = 2;
    }
    else // corrida normal
    {
        sprite_index = spr_run;
        var speed_ratio = abs(velh) / normal_speed;
        var target_speed = clamp(speed_ratio, 0.1, 1);
        image_speed = lerp(image_speed, target_speed, 0.2);
    }
}