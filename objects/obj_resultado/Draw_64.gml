draw_set_font(fnt_hud);
draw_set_color(c_white);

var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

var center_x = gui_w * 0.5;
var start_y = gui_h * 0.3;
var space = 60;

// TÍTULO
draw_set_halign(fa_center);
draw_text(center_x, start_y - 80, "RESULTADO");

// TEMPO
draw_text(center_x, start_y, "TEMPO");
draw_text(center_x, start_y + 30, timer_text);

// MORTES
draw_text(center_x, start_y + space, "MORTES");
draw_text(center_x, start_y + space + 30, string(final_deaths));

// COLETÁVEIS
draw_text(center_x, start_y + space * 2, "COLETÁVEIS");
draw_text(center_x, start_y + space * 2 + 30,
    string(final_coletaveis) + " / " + string(max_coletaveis));
	// MOEDAS
draw_text(center_x, start_y + space * 3, "MOEDAS");
draw_text(center_x, start_y + space * 3 + 30,
    string(final_moedas) + " / " + string(max_moedas));