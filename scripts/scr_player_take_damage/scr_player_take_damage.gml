function scr_player_take_damage(_amount)
{
    if (is_dead) return;

    hp -= _amount;

    if (hp <= 0)
    {
		
        hp = 0;
        is_dead = true;
global.death_count += 1;
        velh = 0;
        velv = 0;

        sprite_index = spr_player_dead;
        image_index = 0;   // 🔥 começa do primeiro frame
        image_speed = 1;

        death_timer = death_duration;
    }

    if (instance_exists(obj_cam))
    {
        with (obj_cam)
        {
            shake_intensity = 12;
        }
    }
}