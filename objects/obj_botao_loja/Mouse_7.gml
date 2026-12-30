if (item == spr_coruja)
{
	if (global.coruja == false)
	{
		if (global.coletaveis >= preco)
		{
			global.coletaveis = global.coletaveis - preco;
		
			global.coruja = true;

			global.passaro = item;
			
			audio_play_sound(snd_levelup, 1, 0, 0.3, 0, random_range(0.8, 1.2));
		}
	}
		else {
			audio_play_sound(snd_levelup, 1, 0, 0.3, 0, random_range(0.8, 1.2));
			global.passaro = item;
		}
}

if (item == spr_carcara)
{
	if (global.carcara == false)
	{
		if (global.coletaveis >= preco)
		{
			global.coletaveis = global.coletaveis - preco;
		
			global.carcara = true;

			global.passaro = item;
			
			audio_play_sound(snd_levelup, 1, 0, 0.3, 0, random_range(0.8, 1.2));
		}
	}
		else {
			audio_play_sound(snd_levelup, 1, 0, 0.3, 0, random_range(0.8, 1.2));
			global.passaro = item;
		}
}

else if (item == spr_arara) {
	audio_play_sound(snd_levelup, 1, 0, 0.3, 0, random_range(0.8, 1.2));
	global.passaro = item
}
