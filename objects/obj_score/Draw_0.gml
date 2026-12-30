#region formato

draw_set_halign(1)
draw_set_valign(1)
draw_set_colour(c_white)
draw_set_font(fnt_font)

#endregion

var _ponto = round(global.pontos_record)
draw_text_transformed(x, y, "Melhor Pontuação:\n" + string(_ponto), 1.3, 1.3, 0);

#region reset formato

draw_set_halign(-1)
draw_set_valign(-1)
draw_set_colour(-1)
draw_set_font(-1)

#endregion