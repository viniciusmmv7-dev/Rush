var _w = display_get_gui_width();
var _h = display_get_gui_height();

var _x = box_margin;
var _y = _h - box_height - box_margin;
var _box_w = _w - box_margin * 2;
var _box_h = box_height;

// Fundo preto
draw_set_alpha(0.85);
draw_set_color(c_black);
draw_rectangle(_x, _y, _x + _box_w, _y + _box_h, false);
draw_set_alpha(1);

// Retrato
draw_sprite(portrait_sprite, 0, _x + 16, _y + 16);

// Texto
draw_set_color(c_white);
draw_set_font(fnt_hud);

// Texto
draw_set_color(c_white);
draw_set_font(fnt_hud);

var texto_x = _x + 290;
var texto_y = _y + 60;

// largura exata até a borda da caixa
var largura_texto = (_x + _box_w) - texto_x - 20;

// espaçamento entre linhas
var espacamento = string_height("A") + 4;

draw_text_ext(
    texto_x,
    texto_y,
    texto_visivel,
    espacamento,
    largura_texto
);
draw_set_font(-1);
