// Só ocorre se eu ainda não perdi
if (global.perdeu) exit;

// Fazendo a árvore cair
other.anguloqueda = 9;
audio_play_sound(snd_arvore, 1, 0, 1, 0, random_range(0.9, 1.1));

// Perdendo
perdeu();