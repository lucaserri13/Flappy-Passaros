if (global.transicao = true) exit;

global.transicao = true;

if not (texto == "SAIR") global.destino = destino
else global.saindo = true;

audio_play_sound(snd_pickup, 1, 0, 0.3, 0, random_range(0.8, 1));

layer_sequence_create("transicao", 0, 0, sq_fadeout);

