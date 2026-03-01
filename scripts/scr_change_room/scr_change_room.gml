function scr_change_room(){
/// scr_change_room(_room, _phase)

var _room  = argument0;
var _phase = argument1;

// Se a fase mudou → zera coletáveis
if (_phase != global.current_phase)
{
    global.current_phase = _phase;
    global.g_coletaveis = 0;
}

// Troca a room
room_goto(_room);
}