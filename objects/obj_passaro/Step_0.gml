//Nada roda caso eu tenha perdido
if (passarocolide)
{
	// Girando
	image_angle -= 15;
	
	// Pausando animação
	image_speed = 0;

	// Indo para trás
	hspeed = 2;
	exit;
}

// Destruindo após sair da tela
if (x < -60) instance_destroy();

// Indo mais devagar caso o player perdeu
if (global.perdeu) hspeed = -2
	else
	{
		// Indo para a esquerda caso o jogo ainda não acabou
		if (global.perdeu) exit;

		var _vel = velocidade - global.velocidade
		hspeed = _vel ;
	}


