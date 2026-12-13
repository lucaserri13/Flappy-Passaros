// Só posso voar caso eu não tenha perdido
if (global.perdeu) exit;

#region Iniciando obstáculos

// Iniciando a geração de obstáculos caso o player inicie o jogo
// Iniciando velocidade do background
if not (global.iniciou)
{
	obj_level.alarm[0] = game_get_speed(gamespeed_fps)/2;
	obj_level.alarm[1] = game_get_speed(gamespeed_fps)*2;
	obj_level.alarm[2] = game_get_speed(gamespeed_fps)*5;
	layer_hspeed("bg_arvores", -1);
	layer_hspeed("bg_arvore_reflexo", -1);
	layer_hspeed("bg_agua_reflexo", 0.5);
	global.iniciou = true;
}

#endregion

// Tocando a animação do player.
// A animação irá parar no evento "Animation End"
image_speed = 1;
	