// Só ocorre se eu ainda não perdi
if (global.perdeu) exit;

audio_play_sound(snd_colisao_passaro, 1, 0, 1, 0, random_range(0.9, 1.1));

// Perdendo
perdeu();