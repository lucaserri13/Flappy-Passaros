if (global.click = true) exit;

global.click = true;
layer_sequence_create("transicao", 0, 0, sq_fadeout);
alarm[0] = game_get_speed(gamespeed_fps);

