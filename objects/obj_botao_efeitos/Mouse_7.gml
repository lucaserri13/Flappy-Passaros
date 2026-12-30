audio_play_sound(snd_pickup, 1, 0, 0.3, 0, random_range(0.8, 1.2));

if (!tela_cheia)
{
global.efeitos_ativos = !global.efeitos_ativos
 muda_efeitos()
}
else{
if window_get_fullscreen() window_set_fullscreen(false)
else window_set_fullscreen(true)
}