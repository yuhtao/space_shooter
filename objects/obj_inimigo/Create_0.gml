//variaveis do inimigo
randomise()

criado_por_sequencia = in_sequence

cd_tiro_inimigo = irandom_range(60,180)

pode_atirar = cd_tiro_inimigo

disparo_inimigo = function()
{
    if pode_atirar <= 0
{
       	audio_play_sound(snd_disparo1b, 0, 0, 1, 0, 0.55)
       	var _tiro_inimigo =instance_create_layer(x,y,"disparos",obj_disparo_inimigo1)
        _tiro_inimigo.velv = 4
	//aplico o tempo de recarga do tiro assim o mob irá esperar esse tempo zerar 
	//para poder atirar de novo
        pode_atirar = cd_tiro_inimigo
    }


}


//criando a chance de drop o buff
dropar = function(){
	var _gacha = random(100)
	if _gacha > 95
	{
		instance_create_layer(x, y, layer, obj_power_up)	
	}
}


//criei uma função pra cuidar disso globalmente então n preciso mais disso

//inimigo_morre = function(_cor = c_white,_angulo = 0)
//{
//	instance_destroy()
//	var _explosao_inimigo = instance_create_layer(x , y,"inimigos",obj_boom_inimigo)
//	_explosao_inimigo.image_blend = _cor
//	_explosao_inimigo.image_angle = _angulo
	
//}