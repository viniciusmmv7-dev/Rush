persistent = true;
if (!variable_global_exists("g_moedas"))
    global.g_moedas = 0;
global.current_world = 0;
// Layers Parallax
layer_bg_parallax0 = layer_get_id("BG_World0_Parallax");
layer_bg_parallax1 = layer_get_id("BG_World1_Parallax");

parallax0_x = 0.5;
parallax0_y = 0;

parallax1_x = 0.5;
parallax1_y = 0;

// Screen shake
shake_intensity = 0;
shake_decay = 0.85;

// Globais protegidas
if (!variable_global_exists("death_count"))
    global.death_count = 0;

if (!variable_global_exists("run_time"))
    global.run_time = 0;

if (!variable_global_exists("current_phase"))
    global.current_phase = "f";

// =================
// HUD CENOURA
// =================
if (!variable_global_exists("g_coletaveis"))
    global.g_coletaveis = 0;

if (!variable_global_exists("g_show_hud"))
    global.g_show_hud = 0;

// Posição animação
cenoura_x_hidden = -200;
cenoura_x_visible = 25;
cenoura_y = 120;

cenoura_x = cenoura_x_hidden;
cenoura_lerp_speed = 0.15;
window_set_fullscreen(true);


global.final_time = global.run_time;
global.final_deaths = global.death_count;
global.final_coletaveis = global.g_coletaveis;
if (!variable_global_exists("g_total_coletaveis"))
    global.g_total_coletaveis = 10; // coloque o total da fase
	
music_id = noone;
current_music = -1;




