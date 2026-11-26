randomise()

vida = 20

velh = 0
velv = 0
vel = 1
dir = 0
lado_escolhido = false

disparos = 0



cor_original = image_blend

estado = "chegando"

tempo_imortal = 30

pode_apanhar = 0

carregando = 30

esperar = 10
morrer = function(_cor){
	var _pitch = random_range(0.8, 1.5)
	if vida > 1 {
		vida --
		audio_play_sound(snd_dano, 1, 0, 1, 0, _pitch)
        ativar_histop(1)
	}else
	{
		instance_destroy()
		var _part =instance_create_layer(x, y, "particulas",obj_boom_inimigo)
		_part.image_blend = _cor
		_part.image_speed = 0.8
		audio_play_sound(snd_explosao, 1, 0, , , _pitch)
		//se morri a vai tremer violentamente
		treme_tela(120)
		
	}
}

//a tal da maquina de estados

maquina_de_estados = function()
{
	//usando switch
	switch(estado)
	{
		//casos
		case "chegando":
		
		//se estou no estado de chegando então vou ganhar +1 em y até 160
			if y < 200  velv = vel
			
		//se não, mudo de estado
			else estado = "carregando"
		//ao final de todo case eu tenho que da break
		break
		
		//estado de carregar
		case "carregando":
            velv = lerp(velv, 0, 0.1)
			carregando--
			image_blend = lerp(image_blend,c_red,0.1)
			
				if carregando == 0
				{
					image_blend = cor_original
					estado = choose("atirar", "atirar2")
					//resetando o timer para quando ele voltar a carregar
					carregando = 150
				}			
		break
		
		
		//estado de atirar
		case "atirar":
		esperar--
			if esperar == 0
			{
				disparos += 1
				//encontrando a direção do player
				//meu x, meu y, x de quem quero "olhar" e y de quem quero olhar
				if instance_exists(obj_player)
				{
                    
					
					audio_play_sound(snd_disparo1, 0, 0, 1, 0, 0.55)
                    //variavel que guardará a direção que o tiro tem q ir (direção do player)
					var _dir = point_direction(x, y, obj_player.x, obj_player.y)
					//criando o tiro
					var _tiro = instance_create_layer(x, y, "disparos",obj_pei_3_a)
                    //variavel para a velocidade do tiro
                    var _vel = 3
                    //informando ao tiro qual será o velh
					_tiro.velh = lengthdir_x(_vel, _dir)
                    //informando ao tiro qual será o velv dele
					_tiro.velv = lengthdir_y(_vel, _dir)
					_tiro.direction = _dir
					//ajustando o angulo da imagem
					//como a sprite ta rotacionada para baixo (-90) pra deixar ela com
					//angulo 0 a gente soma 90
					_tiro.image_angle = _dir + 90
					
					//apos atirar se meus disparos forem menor que 5 mudo meu estado para 
					//carregando e reseto o tempo de espera
					if disparos < 5
					{
						estado = "carregando"
						esperar = 15
					}
					else
					   estado = "recuar"
                        dir = irandom(359)
				}
			}
		break
		
		case "atirar2":
		esperar-- 
            audio_play_sound(snd_disparo1, 0, 0, 1, 0, 0.55)
            //variavel com angulo inicial do primeiro tiro
			var _angulo = 230
			disparos += 1
			//fazendo repetir o codigo x vezes 
			repeat(6)
			{
                //instanciando tiro e armazenando em uma variavel
				var _tiro = instance_create_layer(x , y, "disparos",obj_pei_3_b)
                
				//pegando o valor das variaveis dele com base na direção que ele tem q ir
                //armazenando a vel
                var _vel = _tiro.vel 
                var _velh = lengthdir_x(_vel,_angulo)
                var _velv = lengthdir_y(_vel, _angulo)
                
                //passando o velh e velv do tiro para fazer o angulo
                _tiro.velh = _velh
                _tiro.velv = _velv
                
				_tiro.direction = _angulo
                //aumenta o angulo em +15 para cada tiro a cada repetição
				_angulo += 15
				
			}
			if disparos < 5
			{
				estado = "carregando"
				esperar = 30
			}
			else
                estado = "recuar"
                dir = irandom(359)
                
			
			//var _direita =	instance_create_layer(x + 15, y, "disparos",obj_pei_3_b)
			//var _meio =		instance_create_layer(x, y, "disparos",obj_pei_3_b)
			//var _esquerda = instance_create_layer(x - 15, y, "disparos",obj_pei_3_b)
			
			//_direita.vspeed = 5
			//_direita.hspeed = 1.5
			
			//_meio.vspeed = 5
			
			
			//_esquerda.vspeed = 5
			//_esquerda.hspeed = -1.5
			
			
			
		break
		
		case "recuar":
			 
			if lado_escolhido == false
			{
                
                velh = lengthdir_x(vel + 1,dir) 
                velv = lengthdir_y(vel + 1 ,dir)
                
                lado_escolhido = true
                
			}
            
            
			
            //alguma hora ele vai chegar em -100 então se destroi
			if y < -100 or y > room_height or x <-100 or x > room_width + 100
			{
				
				instance_destroy()
				
			}
		break
	}
}