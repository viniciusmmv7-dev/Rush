
#region CREATE EVENT

enum PlayerState
{
    NORMAL,
    RUN
}

state = PlayerState.NORMAL;

run_speed = 8;
normal_speed = 4;
run_accel = 1;
normal_accel = 0.5;

is_running = false;

facing = 1; // 1 direita | -1 esquerda

// =====================================
// ============ HIT EFFECTS ============
// =====================================

// Stretch & Squash
hit_scale_x = 1;
hit_scale_y = 1;

hit_target_x = 1;
hit_target_y = 1;

hit_timer = 0;
hit_duration = 10;

// Flash branco
hit_flash = 0;
hit_flash_speed = 0.15;

// Tremor
hit_shake = 0;
hit_shake_decay = 0.8;


// =====================================
// ============ PULO VARIÁVEL ==========
// =====================================
jump_hold_time = 0;
jump_hold_max = 7; // quantos frames pode sustentar
jumping = false;


// ================= MOVIMENTO =================
velv = 0;
velh = 0;

max_velh = 12;      // você pode ajustar depois
max_velv = 12;

grav = 0.3;
jump_force =9.5;
// ================= COLISÃO =================
var _layer = layer_tilemap_get_id("Tiles_World0");
colisor = [obj_solid_w0, _layer];

chao = false;

// ================= FUNÇÃO CHECAR CHÃO =================
checa_chao = function()
{
    chao = place_meeting(x, y + 1, obj_solid_w0);
}


can_switch = true;
switch_cooldown = 0;

glitch_timer = 0;
glitch_duration = 20;

// ===== PULO CARREGADO =====
charging = false;
charge_time = 0;
charge_max = 30;        // tempo máximo de carga
charge_min_jump = 3;    // força mínima
charge_max_jump = 30;   // força máxima
head_stuck = false;
head_stuck_timer = 0;
#endregion



// ================= VIDA =================
max_hp = 1;
hp = max_hp;

is_dead = false;
death_timer = 0;
death_duration = 60; // 1 segundo a 60fps

// CONTADOR COLETÁVEIS
if (!variable_global_exists("g_coletaveis"))
    global.g_coletaveis = 0;

if (!variable_global_exists("g_show_coletavel"))
    global.g_show_coletavel = 0;
	
	
	dead_sound_played = false;
	coyote_time_max = 70;   
    coyote_timer = 0;
	em_dialogo = false;
	is_transitioning = false;
    next_room = noone;
	



