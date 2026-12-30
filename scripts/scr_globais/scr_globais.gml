// Função que faz o jogador perder.
function perdeu(){
	// Perdendo
	global.perdeu = true;
	
	// Definindo o destino para ser o menu
	global.destino = rm_inicio;
	
	if (global.pontos > global.pontos_record)
	global.pontos_record = global.pontos;
	
	var _arara = choose(snd_arara,snd_arara1)
	var _coruja = choose(snd_coruja,snd_coruja1)
	var _carcara = choose(snd_carcara,snd_carcara1)
	
	if (global.passaro == spr_arara)
	audio_play_sound(_arara, 1, 0, 1, 0, random_range(0.9, 1.1));
	else if (global.passaro == spr_coruja)
	audio_play_sound(_coruja, 1, 0, 1, 0, random_range(0.9, 1.1));
	else if (global.passaro == spr_carcara)
	audio_play_sound(_carcara, 1, 0, 1, 0, random_range(0.9, 1.1));
	
	// Fazendo tudo parar
	with(all)
	{
		hspeed = 0;
	}
	
	// Subindo
	vspeed = -6;
	
	// Indo para trás
	hspeed = -3;
	
	// Caindo
	gravity = 0.5;
	
	// Fazendo o alarme de reiniciar
	alarm[0] = (game_get_speed(gamespeed_fps))
	
	// Tirando a velocidade do background
	layer_hspeed("bg_arvores", 0);
	layer_hspeed("bg_arvore_reflexo", 0);
	layer_hspeed("bg_agua_reflexo", 0);
	layer_sequence_create("transicao", 0, 0, sq_fadeout);
}
	
function mudar_sala(){
	if not (global.saindo)
	room_goto(global.destino);
	else game_end()
	global.transicao = true;
}
	
function termina_transicao(){
	global.transicao = false
}
	
function muda_efeitos(){
	layer_enable_fx("folhas", global.efeitos_ativos)
layer_enable_fx("efeito", global.efeitos_ativos)
layer_enable_fx("coletavel", global.efeitos_ativos)
layer_enable_fx("passaros", global.efeitos_ativos)
}
// Iniciando variáveis globais
#region variáveis globais

	//randomizando o jogo
	randomise();
	
	//variável para iniciar o jogo
	global.iniciou = false;

	//variável para saber se o jogador perdeu
	global.perdeu = false;
	
	//variável para guardar os pontos do player
	global.pontos = 0;
	
	//variável do level
	global.level = 1;
	
	// Array é uma variável que pode ter vários valores
	global.lista_pontos = [100, 250, 500, 800, 1200, 1800, 2500, 3500, 5000]
	
	// Velocidade dos obstáculos
	global.velocidade = 0;
	
	// Tempo de spawn dos inimigos
	global.tempo = 0;
	
	// Coletáveis
	global.coletaveis = 0;
	
	// Pitch
	global.pitch = 0.6;
	
	// Destino
	global.destino = rm_inicio;
	
	// Saindo do jogo
	global.saindo = false;
	
	// Transição
	global.transicao = false;
	
	// Passaro atual
	global.passaro = spr_arara
	
	// Desbloqueados
	global.carcara = false;
	global.coruja = false;
	
	// Efeitos
	global.efeitos_ativos = true;
	
	// Record
	global.pontos_record = 0;
	
#endregion
