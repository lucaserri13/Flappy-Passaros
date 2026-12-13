/// @description Dando pontos

//Se eu perdi ou se o jogo ainda não iniciou eu não ganho pontos
if (global.perdeu or global.iniciou = false) exit;

#region Musica

	// Se não estiver tocando música
	if not (audio_is_playing(snd_music01) or audio_is_playing(snd_music02))
	{
		// Variável para música e offset
		var _musica = choose(snd_music01, snd_music02);
		var _offset = 0;
		
		// Aplicando offset
		if (_musica = snd_music01) _offset = 0.63
		else _offset = 1.40
		
		// Definindo pitch
		
		
		// Tocando música
		audio_play_sound(_musica, 1, 0, 1, _offset);
		

	}
	
#endregion

// Dando pontos pro jogador
global.pontos += 0.1;

// Ganhando level se eu fizer a quantidade de pontos necessários
if (global.level < 9)
{
	var _pontos_necessarios = global.lista_pontos[global.level - 1] 
	if (global.pontos >= _pontos_necessarios)
	{
		global.level++;
		global.tempo += 0.5
		global.pitch += 0.1;
		audio_sound_pitch(snd_music01, global.pitch);
		audio_sound_pitch(snd_music02, global.pitch);
		global.velocidade++;
		audio_play_sound(snd_levelup, 1, 0)
	}
}

// Animando o background caso o jogo não perdeu
layer_hspeed("bg_arvores", -1 - global.velocidade);
layer_hspeed("bg_arvore_reflexo", -1 - global.velocidade);
layer_hspeed("bg_agua_reflexo", -0.5 - global.velocidade);