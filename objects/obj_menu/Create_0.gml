// array com as opções do menu

menu =["Jogar", "Tutorial", "Sair"]

atual = 0

margem = 30

menu_jogo = function()
{
		//subindo e descendo no menu
	if keyboard_check_pressed(vk_up)
	{
		//se atual for maior que 0 então posso subtrair 1 (vai subir no menu)
		//e toca som
		if atual > 0 
		{
			atual -= 1
			audio_play_sound(snd_peguei, 0, 0, 0.5, 0, 2)
			margem = 0
		}
	}

	if keyboard_check_pressed(vk_down)
	{
		//se atual for menor que 2 então posso somar +1 (pode descer no menu)
		//e toca o som
		if atual < 2 
		{
			atual +=1	
			audio_play_sound(snd_peguei, 0, 0, 0.5, 0, 2)
			margem = 0
		}
	}

	//posso limitar com clamp tbm
	//atual é igual a clamp, variavel que vou "clampar", valor minimo e valor máximo
	//atual = clamp(atual, 0, array_length(menu)-1)
	
	
	//menu só irá funcionar ao apertar enter
	if keyboard_check_pressed(vk_enter)
	{
		opcao_menu()
	}
}

opcao_menu = function()
{
	switch(atual){
		//jogar
		case 0:
			layer_sequence_create("transicao", 0, 0, sq_expandindo)
			global.destino = mp_jogo
			instance_destroy()
		
		break
		
		//tutorial
		case 1:
			layer_sequence_create("transicao", 0, 0, sq_expandindo)
			global.destino = mp_tutorial
			instance_destroy()
			
		break
		
		//sair
		case 2:
			game_end()
		break
	}
}

menu_gui = function()
{
		//armazenando a altura da gui
	var _ygui_meio = display_get_gui_height()/3
	//alinhando horizontalmente (centro)
	draw_set_valign(1)

	//FONTE
	draw_set_font(fnt_menu)

	//pegando altura da maior letra para fazer espaço
	var _altura = string_height("I")



	//usando o laço de repetição FOR
	//esse laço de repetição usa um indice, uma condição e uma ação
	//meu indice começa no valor de 0
	//minha condição é enquanto o indice for menor que o length do array
	//ao repetir ele vai aumentar o valor em 1

	for (var i = 0 ; i < array_length(menu) ; i++)
	{
		//variavel da cor do texto
		var _cor = c_white
	
		//variavel para da um espaço lateral ao item atual do menu
		var _lateral = 0
		//avisando que a opção atual vai ficar na cor vermelha 
		//checando se a opção atual é igual a i
		if atual == i{
			_cor = c_fuchsia
			_lateral = margem
		}
	
		draw_set_colour(_cor)
		draw_text(20 + _lateral, _ygui_meio + i * 50, menu[i])
		//quando i for 0 vai pular 0 pixels
		//quando i for 1, (1 x 50 = 50) vai pular 50
		//quando i for 2, (2 x 50 = 100) vai pular 100
		//fazendo assim o espaço a cada repetição
	
		//resetando a cor
		draw_set_colour(-1)
	}


	margem =lerp(margem, 30, 0.1)


	//repeat(3)
	//{	
	//	draw_text(20, _ygui_meio, menu[_indice])
	//	_indice += 1
	//	_ygui_meio += 25
	//}

	//resetando

	draw_set_font(-1)
	draw_set_valign(-1)
}