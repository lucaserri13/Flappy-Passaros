// Só ocorre se eu ainda não perdi
if (global.perdeu) exit;

// Destruindo coletável
instance_destroy(other);

// Dando ponto de coletável
global.coletaveis++;

// Som do coletável
audio_play_sound(snd_pickup, 1, 0, 1, 0, random_range(0.9, 1.1));