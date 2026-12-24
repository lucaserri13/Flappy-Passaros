// se desenhando
draw_self();

#region Formatando

	// Alinhando
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);

	// Colocando fonte
	draw_set_font(fonte);

	// Colocando cor
	draw_set_colour(cor);
	
#endregion

// Desenhando texto
draw_text_transformed(x, y, texto, texto_x, texto_y, 0);

#region Resetando formatação

	// Resetando fonte
	draw_set_font(-1);
	
	// Resetando cor
	draw_set_colour(-1);

	// Resetando alinhamento
	draw_set_halign(-1);
	draw_set_valign(-1);

#endregion