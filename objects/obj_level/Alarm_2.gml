  /// @description Criando coletáveis

// Eu só crio instâncias caso o jogador ainda não perdeu
if (global.perdeu) exit;

	// Definindo o Y aleatório do coletável
	var _coletavely = random_range(64, 288 );

	// Definindo um valor aleatório pro alarme
	var _time = random_range(6,(6 - global.tempo));

	// Criando as árvores
	instance_create_layer(704, _coletavely, "coletavel", obj_coletavel);

// Reiniciando o alarme
alarm[2] = game_get_speed(gamespeed_fps) * _time;