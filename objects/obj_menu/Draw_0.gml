
var _meio_tela = display_get_gui_height() /2;


draw_set_font(fnt_hud);

draw_set_valign(1);



for (var i = 0; i < 2; i++)
{

       var _cor = c_white;

       var _marg = 0;
        if (i == atual)
        {
           _cor = c_red;
		   _marg = margem;
         }
          
        draw_set_color(_cor);
        draw_text(20 + _marg, _meio_tela + i * 30, menu[i]);
        draw_set_color(-1);
}

draw_set_font(-1);

draw_set_valign(0);




