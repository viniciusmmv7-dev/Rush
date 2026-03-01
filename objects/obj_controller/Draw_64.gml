draw_set_font(fnt_hud);
draw_set_color(c_white);

// Death Counter
draw_sprite(spr_dead, 0, 40, 80);
draw_text(70, 80, string(global.death_count));

// =================
// TIMER FORMAT
// =================
var total_seconds = global.run_time div room_speed;
var minutes = total_seconds div 60;
var seconds = total_seconds mod 60;
var milliseconds = (global.run_time mod room_speed) * (1000 div room_speed);

var min_str = string_format(minutes, 2, 0);
var sec_str = string_format(seconds, 2, 0);
var ms_str  = string_format(milliseconds div 10, 2, 0);

var timer_text = min_str + ":" + sec_str + ":" + ms_str;

var gui_w = display_get_gui_width();
var text_w = string_width(timer_text);

draw_text(gui_w - text_w - 20, 80, timer_text);
// MOEDAS
draw_sprite(spr_moeda, 0, cenoura_x, cenoura_y + 40);
draw_text(cenoura_x + 35, cenoura_y + 30,
    string(global.g_moedas));




// =================
// HUD CENOURA
// =================
if (cenoura_x > -190)
{
    draw_sprite(spr_cenoura, 0, cenoura_x, cenoura_y);
    draw_text(cenoura_x + 35, cenoura_y - 10,
        string(global.g_coletaveis));
}
