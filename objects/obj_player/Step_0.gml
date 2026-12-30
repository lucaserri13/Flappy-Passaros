//Nada roda caso eu tenha perdido
if (global.perdeu)
{
	// Girando caso ele não esteja em cima da tela
	if (y > 0)
	image_angle += 15;
		else y-= 2;
	
	var _musica1 = audio_sound_get_pitch(snd_music01)
	var _musica2 = audio_sound_get_pitch(snd_music02)
	var _lerp1 = lerp(_musica1, 0, 0.025)
	var _lerp2 = lerp(_musica2, 0, 0.025)
	audio_sound_pitch(snd_music01, _lerp1)
	audio_sound_pitch(snd_music02, _lerp2)
		
	exit;
}

#region Voando

	// Você só começa a voar quando a imagem mostrar você batendo as asas
	if (image_index > 0.99 and image_index < 1.01)
	{
		// Voando para cima contra a gravidade.
		vspeed = -voo;
		
		var _asa = choose(snd_bateasa,snd_bateasa1)
		audio_play_sound(_asa, 1, 0, 1, 0, random_range(0.9, 1.1));

		// Criando a gravidade do player
		gravity = grav;
	}
	
#endregion

//Tudo adiante não será lido caso o jogo não tenha iniciado (não tem gravidade)
if (gravity = 0) exit;

#region Animação de Voo/Angulo

	//Velocidade da animação
	var _angspeed = 6;
	
	//Tamanho do ângulo
	var _angsize = 20;
	
	//Fazendo o player cair caso não esteja voando
	if (vspeed <= 0)
	{	
		//Definindo um limite para o ângulo
			if (image_angle < _angsize)
			image_angle+= (_angspeed * 1.5);
	}
		//Fazendo o player subir caso esteja voando
		else
		{	
			//Definindo um limite para o ângulo
			if (image_angle > -_angsize)
			image_angle-= _angspeed;

		}

#endregion
