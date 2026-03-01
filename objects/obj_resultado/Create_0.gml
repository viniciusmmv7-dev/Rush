// Tempo salvo
final_time = global.final_time;

// Converter tempo
total_seconds = final_time div room_speed;
minutes = total_seconds div 60;
seconds = total_seconds mod 60;
milliseconds = (final_time mod room_speed) * (1000 div room_speed);

min_str = string_format(minutes, 2, 0);
sec_str = string_format(seconds, 2, 0);
ms_str  = string_format(milliseconds div 10, 2, 0);


timer_text = min_str + ":" + sec_str + ":" + ms_str;

// Outros dados
final_deaths = global.final_deaths;
final_coletaveis = global.final_coletaveis;
max_coletaveis = 12;
final_moedas = global.final_moedas;
max_moedas = 60;