//sistemas do jogador e suas variáveis
//métodos criamos no create mesmo
randomise()

#region variaveis
velh = 0
velv = 0
vel = 3

mostrar = true

tiro_som = choose(snd_disparo1, snd_disparo1b)

//tocar musica
//parando a música quando o player for criado assim não fica musica em cima de musica
audio_stop_all()
//criei uma variable definition pra poder tocar uma musga diferente dependendo da variavel
audio_play_sound(musica, 0, 1, 1, 0 ,0.9)

//variavel para alterar a escala da nave
escala_x = 1
escala_y = 1

//vida
hp = 3

//escudo
escudo = 5

//tempo de espera do tipo
cd_tiro = 15

//timer do tiro
tiro_timer = 0

//level do tiro
lv_disparo = 1

//variavel para saber saber se meu escudo existe
meu_escudo = noone

//tempo de invencibilidade
invencivel = 60

//timer para poder tomar dano
tempo_para_dano = 0

#endregion


#region metodos
mover_jogador = function()
{
    
    //se eu estou invencivel eu altero o valor de mostrar
    if tempo_para_dano > 0 and not meu_escudo
        mostrar = !mostrar
    //zerou o tempo então fica visivel
    else 
        mostrar = true
	//variaveis para pegar as teclas
	 var _cima, _baixo, _esq, _direita, _atirar	
	 
	 //lembrando que check vai fazer enquanto segurar a tecla, pressed apenas uma vez
	 //e released quando soltar a tecla
	 
	 //pra pegar tecla alfabetica imagino que seja esse ord 
	 //vk é virtual key
	 //mb é mouse button
	 _cima	  = keyboard_check(ord("W")) or keyboard_check(vk_up)
	 _baixo   = keyboard_check(ord("S")) or keyboard_check(vk_down)
	 _esq	  = keyboard_check(ord("A")) or keyboard_check(vk_left)
	 _direita = keyboard_check(ord("D")) or keyboard_check(vk_right)
	 _atirar  = keyboard_check(vk_space) or mouse_check_button(mb_left)
	 
	 //movimentação basicona
	 //if _cima y -= vel
	 //if _baixo y += vel
	 //if _esq x -= vel
	 //if _direita x += vel
	 
	 //fazendo a movimentação diferente
	 
	 // se eu estou apertando pra esquerda então o valor é -1 e direita é 0 logo 
	 //0 - 1 => velh = -1 logo vai para esquerda e da mesma forma para direita
	 //1 - 0 => velh = 1 logo vai para direita 
	 // multiplicando pela variavel de vel vai sempre da o valor de vel positivo ou
	 //negativo
	 var _velh = (_direita - _esq ) * vel
	 x += _velh
	 
	 //impedindo que o jogador saia da tela pela esquerda
	 if x <= sprite_width/2 
	 {
		 x = sprite_width/2
	 }
	 
	 //pela direita
	 if x >= room_width - sprite_width/2
	 {
		 x = room_width - sprite_width/2
	 }
	 
	 //pra cima e para baixo agora
	 var _velv = (_baixo - _cima ) * vel
	 y += _velv
	 
	 
	 //-----impedindo que o jogador saia da tela verticalmente com clamp------
	 //a função clamp limita o valor que foi informado pode chegar, aqui eu quero que ele
	 //não saia por cima (19) e nem por baixo (room_height -19)
	 // 19 é a altura da sprite dividido por 2 já que a origem esta no meio dela
	 // y é o valor que vai ser modificado
	 // valor minimo é o minimo que ele pode chegar
	 //valor maximo que ele pode chegar
	 
	 y = clamp(y, 19, room_height -19)

	//ao apertar o E eu ativo o metodo do escudo
	if keyboard_check_pressed(ord("E"))
	{
		ativar_escudo()
	
	}


#region disparos 


	 //diminuindo o timer do tiro
	 tiro_timer--
	  //diminuindo o tempo de invencibilidade
	  tempo_para_dano --
	 
	 //criando disparos
	 //se eu apertar atirar e o timer do tiro for 0
	 if _atirar and tiro_timer <= 0
	 
	 {
		 //ao atirar minha escala x e y vai aumentar
		 escala_x = 0.8
		 escala_y = 1.8
		 //chamando o método do tiro dependendo do level dele
		 if lv_disparo == 1
        {
			 
			 tiro_1() 
        }
		 
		 else if lv_disparo == 2{
			tiro_2()
		 }
		 
		 else if lv_disparo == 3{
			 tiro_3()
			 
		 }
		 
		 //cd do tiro
		 tiro_timer = cd_tiro
		
		 
		 
	 }
//método do tiro
tiro_1 = function()
{
	//armazenar a instancia criada dentro de uma variavel para poder mexer nela
	//depois
    var _variacaox = 5
    var _x = x + random_range(-_variacaox, _variacaox)
	audio_play_sound(tiro_som, 1, 0)
	var _tiro =instance_create_layer(_x ,y ,"disparos" ,obj_disparo_player)
	
}
tiro_2 = function()
{
    var _variacaox = 8
    var _x = x + random_range(-_variacaox, _variacaox)
	audio_play_sound(snd_multi_disp, 1, 0)
	//criando tiro power up que dispara 2 tiros
	var _tiro = instance_create_layer( _x +10 ,y-10,"disparos", obj_disparo_player)
	
	//posso usar a mesma variavel depois para adicionar outro valor nela
	_tiro = instance_create_layer(_x -10 ,y-10,"disparos", obj_disparo_player)
	
	
	
}
tiro_3 = function()
{
	//como o tiro 3 é basicamente 3 tiros e o tiro 1 dispara um tiro no meio
	// tiro 2 dispara 2 tiros laterais então posso criar um tiro 3 que faz os dois
	//ao mesmo tempo, mas voce vai ver que eu ao inves de usar o tiro 3, fiz exatamente
	//o que o tiro 3 faria, chamei esses dois métodos
	tiro_2()
	tiro_1()
	
}

//ganhando lv no tiro
upa_tiro = function()
{
	//lv do disparo irá aumentar em 1
	lv_disparo ++
	
	//limitando o lv do disparo
	lv_disparo = clamp(lv_disparo,1,3)
	
}

#endregion


}
	 
	 
//criando método com parametros para desenhar o icone da vida e escudo
desenha_icone = function(_icone,_valorx,_valory,_espaco,_vezes)
{
var _x = _valorx
repeat(_vezes)
{	
	//desenhando
	draw_sprite_ext(_icone, 0, _x, _valory, 1, 1, 0, c_white, 0.5)
	//após fazer o desenho acima, irá somar o valor na variavel ai quando repetir irá mudar 
	//o x, é igual um for
	_x += _espaco
}
}

//método para perder vida

perdeu_vida = function()
{
    
    
	//se o tempo para tomar dano for maior que 0 eu encerro a função ali
	//em função return encerra a função, mas ela faz mais que isso só que aqui
	//da pra fazer isso
	//nota posterior ---> coloquei como condição para tomar dano a instancia meu_escudo
	//não existir
	if tempo_para_dano > 0 or instance_exists(meu_escudo) return
	
	
	
	//se hp for maior que 1 posso perder hp
	if hp > 1 
	{
		
		//altero o valor da variavel treme quando um disparo me acertar
		treme_tela()
		//diminui 1 de hp
		hp--
		audio_play_sound(snd_dano, 1, 0)
		//se tomei dano então o tempo para tomar dano roda
		tempo_para_dano = invencivel
        //tomei dano então vai da aquela travada
        ativa_flash()
        ativar_histop(15)
	}
	//se hp não for maior que 1 então morri, me destroi
	else
	{
		audio_play_sound(snd_explosao, 1, 0)
        ativa_flash()
		//se morri a vai tremer violentamente
		treme_tela(180)
		instance_destroy()
		var _morri = instance_create_layer(x ,y ,"player", obj_boom_player)
		_morri.image_blend = c_fuchsia
		layer_sequence_create("transicao",0,0,sq_expandindo)
		
		
		
	}
}

ativar_escudo = function()
{
	if escudo > 0 and meu_escudo == noone
	{
		escudo --
		audio_play_sound(snd_escudo_up, 0, 0,2)
		meu_escudo = instance_create_layer(x,y,"escudo",obj_escudo)
		meu_escudo.image_alpha = 0.5
	}
	
}
#endregion









