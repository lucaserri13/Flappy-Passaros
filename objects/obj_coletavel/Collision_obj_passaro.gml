if global.perdeu exit;

audio_play_sound(snd_pickup, 1, 0, 1, 0, random_range(0.4, 0.6))

instance_destroy(self);