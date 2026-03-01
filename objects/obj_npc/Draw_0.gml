draw_self();

if (pode_interagir)
{
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
    
    draw_text(x, y - 80, "Q");
}