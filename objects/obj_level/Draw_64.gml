// Alinhando o texto
draw_set_valign(fa_middle);
draw_set_halign(fa_left);

// Aplicando fonte
draw_set_font(fnt_font);

#region Pontos

	// Arredondando os pontos
	var _arredondar = round(global.pontos);

	// Desentando o texto
	draw_text(14, 21, "pontuação: " + string(_arredondar));
	
	draw_sprite_stretched(spr_icon_coletavel, 0, 14, 45, 48, 32);
	draw_text(64, 61, ": " + string(global.coletaveis));

#endregion

// Alinhando o level
draw_set_halign(fa_middle);

#region Level

	// Desenhando o level
	var _meiodatela =  window_get_width() / 2;
	if window_get_fullscreen() _meiodatela = room_width/2 + 250
	
	if (global.pontos < 5000)
	draw_sprite_ext(spr_numeros, global.level, _meiodatela, 30, 2, 2, 0, c_white, 1);
	else draw_sprite_ext(spr_numeros, 0, _meiodatela, 30, 2, 2, 0, c_white, 1);

	// Desenhando a quantidade de pontos necessário para subir de level
	var _level = global.level - 1;
	_arredondar = round(global.lista_pontos[_level] - global.pontos);
	if (global.pontos < 5000)
	draw_text(_meiodatela, 60, string(_arredondar));
		else draw_text(_meiodatela, 60, "inf");

#endregion

// Resetando alinhamento
draw_set_valign(-1);
draw_set_halign(-1);

// Resetando a fonte
draw_set_font(-1);