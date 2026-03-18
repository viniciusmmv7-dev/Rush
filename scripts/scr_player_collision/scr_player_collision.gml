function scr_player_collision()
{
    // ================= COLISOR =================
    var _layer0 = layer_tilemap_get_id("Tiles_World0");
    var _layer1 = layer_tilemap_get_id("Tiles_World1");

    if (global.current_world == 0)
    {
        colisor = [obj_solid_w0, obj_breakable, _layer0];
    }
    else
    {
        colisor = [obj_solid_w1, obj_breakable, _layer1];
    }

    // ================= CHECAR CHÃO =================
    var was_on_ground = place_meeting(x, y + 1, colisor);

    // ================= PINBALL =================
    if (global.current_world == 1 && pinball_mode)
    {
        // Se a barra acabar, desativa pinball
        if (run_bar <= 0)
        {
            pinball_mode = false;
            velh *= 0.5;
            velv *= 0.5;
        }

        var bounce = 1;

        // Gravidade leve
        velv = min(velv + 0.5, max_velv);

        // Bloquear horizontal se estiver carregando pulo
        if (charging) velh = 0;

        // COLISÃO HORIZONTAL
        if (place_meeting(x + velh, y, colisor))
        {
            velh = -velh * bounce;

            hit_shake = 6;
            if (instance_exists(obj_cam)) with(obj_cam) shake_intensity = 8;

            run_bar = max(run_bar - 10, 0);
            hit_target_x = 1.4;
            hit_target_y = 0.7;
            hit_timer = 6;
        }
        else x += velh;

        // COLISÃO VERTICAL
        if (place_meeting(x, y + velv, colisor))
        {
            velv = -velv * bounce;

            hit_shake = 6;
            if (instance_exists(obj_cam)) with(obj_cam) shake_intensity = 8;

            run_bar = max(run_bar - 10, 0);
            hit_target_x = 1.4;
            hit_target_y = 0.7;
            hit_timer = 6;
        }
        else y += velv;

        chao = place_meeting(x, y + 1, colisor);
        return;
    }

    // ================= MODO NORMAL =================
    if (charging) velh = 0;

    if (!was_on_ground)
        velv = min(velv + grav, max_velv);
    else if (velv > 0)
        velv = 0;

    // COLISÃO HORIZONTAL PIXEL-A-PIXEL
    var move_x = round(velh);
    for (var i = 0; i < abs(move_x); i++)
    {
        var step = sign(move_x);
        if (!place_meeting(x + step, y, colisor))
            x += step;
        else
        {
            velh = 0;
            break;
        }
    }

    // COLISÃO VERTICAL PIXEL-A-PIXEL
    var move_y = round(velv);
    for (var i = 0; i < abs(move_y); i++)
    {
        var step = sign(move_y);
        if (!place_meeting(x, y + step, colisor))
            y += step;
        else
        {
            velv = 0;
            break;
        }
    }

    // Atualiza chão
    chao = place_meeting(x, y + 1, colisor);

    // Efeito de aterrissagem
    if (!was_on_ground && chao)
    {
        hit_target_x = 1.3;
        hit_target_y = 0.7;
        hit_timer = 10;
    }
}