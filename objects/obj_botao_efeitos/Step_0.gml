// Lerpando pra caraaaiiii

image_xscale = lerp(image_xscale, escala_x, 0.1)
image_yscale = lerp(image_yscale, escala_y, 0.1)

texto_x = lerp(texto_x, 2, 0.1)
texto_y = lerp(texto_y, 2, 0.1)



if (!tela_cheia)
{
if (global.efeitos_ativos)
image_index = 1;
else image_index = 0;
}
else{
if window_get_fullscreen() image_index = 1;
else image_index = 0;
}