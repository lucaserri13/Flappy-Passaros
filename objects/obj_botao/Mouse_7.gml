if (global.transicao = true) exit;

global.transicao = true;

if not (texto == "SAIR") global.destino = destino
else global.saindo = true;

layer_sequence_create("transicao", 0, 0, sq_fadeout);

