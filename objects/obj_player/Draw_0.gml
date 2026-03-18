var draw_x = x;
var draw_y = y;

// ================= GLITCH =================
if (glitch_timer > 0)
{
    var intensity = glitch_timer / glitch_duration;

    draw_x += random_range(-3,3) * intensity;
    draw_y += random_range(-3,3) * intensity;
}

// ================= SHAKE =================
if (hit_shake > 0)
{
    draw_x += random_range(-hit_shake, hit_shake);
    draw_y += random_range(-hit_shake, hit_shake);
}

// ================= DRAW PLAYER =================
draw_sprite_ext(
    sprite_index,
    image_index,
    draw_x,
    draw_y,
    image_xscale * hit_scale_x,
    hit_scale_y,
    0,
    c_white,
    1
);
// ================= RUN BAR DRAW =================
if (charging || run_bar > 0)
{
    var bar_w = 60;
    var bar_h = 8;

    var bx = x - bar_w/2;
    var by = y - 80;

    var ratio = run_bar / run_bar_max;

    draw_set_color(c_black);
    draw_rectangle(bx-1, by-1, bx+bar_w+1, by+bar_h+1, false);

    draw_set_color(c_gray);
    draw_rectangle(bx, by, bx+bar_w, by+bar_h, false);

    draw_set_color(c_yellow);
    draw_rectangle(bx, by, bx + bar_w*ratio, by+bar_h, false);
}