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
        room_restart();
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
    image_speed = 0.2;

    exit;
}
// ================= INPUT =================
var key_left  = keyboard_check(vk_left)  || keyboard_check(ord("A"));
var key_right = keyboard_check(vk_right) || keyboard_check(ord("D"));

var key_jump_press   = keyboard_check_pressed(vk_space);
var key_jump_hold    = keyboard_check(vk_space);
var key_jump_release = keyboard_check_released(vk_space);
var key_run = keyboard_check(vk_shift) || keyboard_check(ord("K"));
var override_anim = false;


// ================= PULO =================
if (global.current_world == 0)
{
    // ===== PULO NORMAL =====
    if (key_jump_press && chao && coyote_timer > 0)
    {
        velv = -jump_force;
		 velv = -jump_force;
          coyote_timer = 0; // evita pulo duplo
		   audio_play_sound(S_jump, 1, false);
		// Stretch ao sair do chão
hit_target_x = 0.85;
hit_target_y = 1.25;
hit_timer = 8;
    }
}
else
{
    // ===== PULO CARREGADO =====
    
    // Começa a carregar
    if (key_jump_press && chao)
    {
        charging = true;
        charge_time = 0;
        velh *= 0.5; // opcional: leve freio ao carregar
    }

  // Enquanto segura
if (charging && keyboard_check(vk_space))
{
    charge_time++;
    charge_time = clamp(charge_time, 0, charge_max);

sprite_index = spr_player_jumpchar;
image_speed = 1;
override_anim = true;
}

    // Soltou → executa pulo
   if (charging && keyboard_check_released(vk_space))
{
    var t = charge_time / charge_max;
    var jump_power = lerp(charge_min_jump, charge_max_jump, t);

    velv = -jump_power;
	 audio_play_sound(S_jump2, 1, false);
// Stretch ao sair do chão
hit_target_x = 0.85;
hit_target_y = 1.25;
hit_timer = 8;
    charging = false;
    charge_time = 0;

sprite_index = spr_player_cup;
image_index = 0;
image_speed = 1;
override_anim = true;
}


}
// ================= TROCA DE MUNDO =================
if (switch_cooldown > 0)
    switch_cooldown--;

if (keyboard_check_pressed(ord("E")) && can_switch && switch_cooldown <= 0)
{
    global.current_world = 1 - global.current_world;

    switch_cooldown = 15;
    scr_glitch_effect();

    scr_update_world_visual();
}

// ================= CHECAR CHÃO =================
chao = place_meeting(x, y + 1, colisor);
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
// ================= DIREÇÃO =================
if (key_left)  facing = -1;
if (key_right) facing =  1;

// ================= MOVIMENTO HORIZONTAL =================
if (!(global.current_world == 1 && charging))
{
    var accel;
    var max_speed;

   // ================= MOVIMENTO HORIZONTAL =================
var accel;
var max_speed;

if (global.current_world == 0 && key_run)
{
    // Run só no World 0
    accel = run_accel;
    max_speed = run_speed;
}
else
{
    // World 1 sempre usa velocidade normal
    accel = normal_accel;
    max_speed = normal_speed;
}

    if (key_left)
        velh -= accel;

    if (key_right)
        velh += accel;

    if (!key_left && !key_right)
        velh *= 0.8;

    velh = clamp(velh, -max_speed, max_speed);
}
else
{
    // trava movimento enquanto carrega
    velh = 0;
}
if (global.current_world == 0)
{
    colisor = [obj_solid_w0, obj_breakable, _layer];
}
else
{
    colisor = [obj_solid_w1, obj_breakable, _layer2];
}
// ================= COLISAO =================

// Aplica gravidade apenas se estiver caindo
if (!chao)
{
    if (velv < max_velv)
        velv += grav;
}
else
{
    // Só zera se estiver caindo
    if (velv > 0)
        velv = 0;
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
// ================= CABEÇA =================
if (global.current_world == 1) // 🔥 só funciona no Mundo 1
{
    if (!head_stuck && velv < 0)
    {
        if (place_meeting(x, y - 1, colisor))
        {
            velv = 0;
            head_stuck = true;
            head_stuck_timer = 30;
        }
    }
}

// ================= PRESO NO TETO =================
if (head_stuck)
{
    velv = 0;
    velh = 0;

    head_stuck_timer--;

    sprite_index = spr_player_cup;
    image_index = 0;
    image_speed = 1;
    override_anim = true;

    if (head_stuck_timer <= 0)
    {
        head_stuck = false;
        velv = 2;
    }
}
else
{
    // ================= GRAVIDADE =================
    if (!chao)
    {
        if (velv < max_velv)
            velv += grav;
    }
}

var was_on_ground = chao;
move_and_collide(velh, 0 ,colisor, 4);
move_and_collide(0, velv, colisor, 12);
// Atualiza chão depois de mover
chao = place_meeting(x, y + 1, colisor);

// Detecta aterrissagem
if (!was_on_ground && chao)
{
    hit_target_x = 1.3;
    hit_target_y = 0.7;
    hit_timer = 10;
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

// Flip horizontal
image_xscale = facing;
// ===============================
// ANIMAÇÕES
// ===============================

image_xscale = facing;

if (!override_anim && !is_dead)
{
    if (!chao)
    {
        if (velv < 0)
        {
            sprite_index = spr_jumpup;   // Subindo
        }
        else
        {
            sprite_index = spr_jump;     // Caindo
        }
    }
    else
    {
        if (abs(velh) < 0.1)
        {
            sprite_index = spr_player_idle;
        }
        else
{
    var speed_ratio;

    if (global.current_world == 0 && key_run)
    {
        sprite_index = spr_run2;
        speed_ratio = abs(velh) / run_speed;
    }
    else
    {
        sprite_index = spr_run;
        speed_ratio = abs(velh) / normal_speed;
    }

   var target_speed = clamp(speed_ratio, 0.1, 1);
image_speed = lerp(image_speed, target_speed, 0.2);
}
	}
}

