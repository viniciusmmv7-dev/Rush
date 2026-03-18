var _layer = layer_tilemap_get_id("Tiles_World0");
var _layer2 = layer_tilemap_get_id("Tiles_World1");
// ================= MORTE =================
if (is_dead)
{
    velh = 0;
    velv = 0;

    // 🔥 TOCA O SOM UMA VEZ
    if (!dead_sound_played)
    {
        audio_play_sound(S_dead, 1, false);
        dead_sound_played = true;
    }

    // Troca sprite
    if (sprite_index != spr_player_dead)
    {
        sprite_index = spr_player_dead;
        image_index = 0;
        image_speed = 1;
    }

    if (image_index >= image_number - 1)
    {
        image_speed = 0;
    }

    death_timer--;

    if (death_timer <= 0)
    {
       if (global.checkpoint_x != -1)
{
    x = global.checkpoint_x;
    y = global.checkpoint_y;

    velh = 0;
    velv = 0;

    hp = max_hp;
    is_dead = false;
}
else
{
    room_restart();
}
    }

    exit;
}
// ================= TRANSIÇÃO =================
if (is_transitioning)
{
    velh = 0;
    velv = 0;

    sprite_index = spr_player_troca;
    image_xscale = facing;
	image_speed = 2;

    if (image_index >= image_number - 3)
    {
        scr_change_room(next_room, "f");
    }

    exit;
}
// ================= DIALOGO =================
if (!em_dialogo)
{
    if (keyboard_check_pressed(ord("Q")))
    {
        var _npc = instance_place(x, y, obj_npc);
        
        if (_npc != noone)
        {
            instance_create_layer(0,0,"GUI",obj_dialogo);
            em_dialogo = true;
        }
    }
}
// ================= BLOQUEIO POR DIALOGO =================
if (em_dialogo)
{
    velh = 0;
    velv = 0;

    sprite_index = spr_player_idle;
    image_speed = 0.8;

    exit;
}

// ================= INPUT =================
key_left  = keyboard_check(vk_left)  || keyboard_check(ord("A"));
key_right = keyboard_check(vk_right) || keyboard_check(ord("D"));
key_up    = keyboard_check(vk_up)    || keyboard_check(ord("W"));
key_down  = keyboard_check(vk_down)  || keyboard_check(ord("S"));
key_attack = keyboard_check_pressed(ord("K"));

key_jump_press   = keyboard_check_pressed(vk_space);
key_jump_hold    = keyboard_check(vk_space);
key_jump_release = keyboard_check_released(vk_space);

key_run = keyboard_check(vk_shift) || keyboard_check(ord("K"));;

// ================= MOVIMENTO HORIZONTAL =================

var accel;
var max_speed;

if (global.current_world == 0 && run_bar > 0)
{
    accel = run_accel;
    
    var run_ratio = run_bar / run_bar_max;
    max_speed = lerp(run_speed_min, run_speed_max, run_ratio);
}
else
{
    accel = normal_accel;
    max_speed = normal_speed;
}

if (!(global.current_world == 1 && (charging || pinball_mode)))
{
    if (key_left)
        velh -= accel;

    if (key_right)
        velh += accel;

    if (!key_left && !key_right)
        velh *= 0.8;

    velh = clamp(velh, -max_speed, max_speed);
}
// ================= RUN BAR =================
if (global.current_world == 0)
{
    
    // SEGURANDO BOTÃO DE CORRER
    if (key_run)
    {
        run_charging = true;
        
        run_bar += run_charge_rate;
        run_bar = clamp(run_bar, 0, run_bar_max);
    }
    else
    {
        run_charging = false;
        
        run_bar -= run_decay;
        run_bar = max(run_bar, 0);
    }
    
}
// ================= LARGADA (spr_run3) =================
if (global.current_world == 0)
{
    // Checa se está carregando o run, parado e no chão
    if (run_charging && !key_left && !key_right && chao)
    {
        if (sprite_index != spr_player_run3) // só seta se ainda não estiver
        {
            sprite_index = spr_player_run3;
            image_speed = 0.8;
            override_anim = true; // bloqueia scr_player_animation temporariamente
        }
    }
    else
    {
        // Quando largada termina, libera animação normal
        override_anim = false;
    }
}

// ================= PULO =================
if (global.current_world == 0)
{
 if (key_jump_press && chao && coyote_timer > 0)
{
    velv = -jump_force;
    coyote_timer = 0;

    audio_play_sound(S_jump, 1, false);

    // cria fumaça no pé do player
    var fx = x + irandom_range(-3,3);
    var fy = y + 6;

    instance_create_layer(fx, fy, "Instances_1", obj_fumaca_pulo);

    // Stretch ao sair do chão
    hit_target_x = 0.85;
    hit_target_y = 1.25;
    hit_timer = 8;
}
}else
{
    // ===== PINBALL CHARGE =====
    
    if (key_jump_press && chao)
    {
        charging = true;
       
    }

    if (charging && key_jump_hold)
    {
        run_bar += run_charge_rate * 2;
        run_bar = clamp(run_bar,0,run_bar_max);

        sprite_index = spr_player_jumpchar;
        image_speed = 1;
        override_anim = true;
    }

 if (charging && key_jump_release)
{
    charging = false;

    var ratio = run_bar / run_bar_max;

    pinball_speed = lerp(pinball_min,pinball_max,ratio);

var dir = facing;

// escolher direção
if (key_left)  dir = -1;
if (key_right) dir = 1;

// aplicar pinball apenas horizontal
velh = dir * pinball_speed;
velv = -pinball_speed * 0.6; // pequeno impulso para cima

    pinball_mode = true;

    sprite_index = spr_player_cup;
    image_index = 0;
    image_speed = 1;
}
}

//Tiro
if (!chao && key_attack && !shot_in_air && run_bar > 20)
{
    var enemy = instance_nearest(x, y, obj_enemy_parent);

    if (enemy != noone)
    {
        // checar se inimigo está na frente
        if ((enemy.x > x && facing == 1) || (enemy.x < x && facing == -1))
        {
            shot_in_air = true;
            run_bar -= 20;

            sprite_index = spr_player_shoot;
            image_index = 0;
            image_speed = 1;

// efeito visual do tiro
// destruir efeito ao disparar
if (instance_exists(shoot_fx))
{
    with (shoot_fx) instance_destroy();
    shoot_fx = noone;
}
            var bullet = instance_create_layer(x + facing*10, y - 4, layer, obj_projectile);

            bullet.direction = point_direction(x, y, enemy.x, enemy.y);
            bullet.speed = 15;
        }
    }
	if (shoot_fx == noone)
{
    shoot_fx = instance_create_layer(x, y, "Instances_1", obj_shoot_fx);
    shoot_fx.owner = id;
}
}

// ================= TROCA DE MUNDO =================
if (switch_cooldown > 0)
    switch_cooldown--;

if (keyboard_check_pressed(ord("E")) && can_switch && switch_cooldown <= 0)
{
    // Desativa habilidades ativas
    pinball_mode = false;
    charging = false;
    velh = 0;
    velv = 0;

    // Troca de mundo
    global.current_world = 1 - global.current_world;

    switch_cooldown = 15;
    scr_glitch_effect();
    scr_update_world_visual();
}

// ================= COLISÃO =================
scr_player_collision();

// ================= ANIMAÇÕES =================
scr_player_animation();
// ================= EFEITO PRONTO PARA ATIRAR =================
if (sprite_index == spr_jump && !shot_in_air)
{
    if (shoot_fx == noone)
    {
        shoot_fx = instance_create_layer(x, y, "Instances_1", obj_shoot_fx);
        shoot_fx.owner = id;
    }
}
else
{
    if (instance_exists(shoot_fx))
    {
        with (shoot_fx) instance_destroy();
        shoot_fx = noone;
    }
}
// ================= COYOTE TIME =================
if (chao)
{
    coyote_timer = coyote_time_max;
}
else
{
    if (coyote_timer > 0)
        coyote_timer--;
}
if (chao)
{
    shot_in_air = false;
}
// ================= DIREÇÃO =================
if (key_left)  facing = -1;
if (key_right) facing =  1;


// ================= GASTAR BARRA =================
if (global.current_world == 0)
{
    if (abs(velh) > normal_speed)
    {
        run_bar -= 0.5;
        run_bar = max(run_bar,0);
    }
}

// ================= QUEBRAR BLOCO CORRENDO =================
    var dir = sign(velh);
if (global.current_world == 0 && key_run && abs(velh) >= run_speed - 1)
{
    var dir = sign(velh);

    for (var i = 1; i <= abs(velh); i++)
    {
        var hit = instance_place(x + dir * i, y, obj_breakable);

        if (hit != noone)
        {
            with (hit)
            {
                break_block();
            }

            break; // evita quebrar vários no mesmo frame
        }
    }
}


// ===================================
// Atualizar Stretch & Squash
// ===================================
hit_scale_x = lerp(hit_scale_x, hit_target_x, 0.25);
hit_scale_y = lerp(hit_scale_y, hit_target_y, 0.25);

// Timer do efeito
if (hit_timer > 0)
{
    hit_timer--;

    // Quando acabar, volta ao normal
    if (hit_timer <= 0)
    {
        hit_target_x = 1;
        hit_target_y = 1;
    }
}

// ===================================
// Atualizar Flash Branco
// ===================================
if (hit_flash > 0)
{
    hit_flash -= hit_flash_speed;
    hit_flash = max(hit_flash, 0);
}

// ===================================
// Atualizar Tremor
// ===================================
if (hit_shake > 0)
{
    hit_shake *= hit_shake_decay;

    if (hit_shake < 0.2)
        hit_shake = 0;
}

if (glitch_timer > 0)
{
    glitch_timer--;
}
