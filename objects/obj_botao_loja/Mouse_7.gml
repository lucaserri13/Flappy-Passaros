if (item == spr_coruja)
{
	if (global.coruja == false)
	{
		if (global.coletaveis >= preco)
		{
			global.coletaveis = global.coletaveis - preco;
		
			global.coruja = true;

			global.passaro = item;
		}
	}
		else global.passaro = item;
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
		}
	}
		else global.passaro = item;
}

else if (item == spr_arara) global.passaro = item
