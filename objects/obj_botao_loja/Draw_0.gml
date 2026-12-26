// se desenhando
draw_self();

#region Formatando

	// Alinhando
	draw_set_halign(fa_left);
	draw_set_valign(fa_middle);

	// Colocando fonte
	draw_set_font(fonte);

	// Colocando cor
	draw_set_colour(cor);
	
#endregion

// Desenhando texto
draw_sprite_ext(spr_icon_coletavel, 1, x - 40, y + 60, 2, 2, 0, c_white, 1)
draw_text_transformed(x + 30, y + 75, string(preco), 2, 2, 0);

draw_sprite(item, animacao, x, y)

draw_set_font(fnt_font);
draw_sprite_stretched(spr_icon_coletavel, 0, 10, 10, 28, 20);
draw_text(42, 20, ": " + string(global.coletaveis));

#region Resetando formatação

	// Resetando fonte
	draw_set_font(-1);
	
	// Resetando cor
	draw_set_colour(-1);

	// Resetando alinhamento
	draw_set_halign(-1);
	draw_set_valign(-1);

#endregion