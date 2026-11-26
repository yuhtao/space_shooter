global.debug = false

function destruido(_cor = c_white, _angulo = 0, layer, _obj) 
{
	instance_destroy()
	var _explosao = instance_create_layer(x , y, layer,_obj)
	_explosao.image_blend = _cor
	_explosao.image_angle = _angulo
	
}

function treme_tela(intensidade = 30)
{
	//se a instancia existir
	if instance_exists(obj_screenshake)
	{
		with(obj_screenshake)
		{
		//meu codigo vai rodar dentro do objeto
			if intensidade > treme
				treme = intensidade
		
		}
		//obj_screenshake.treme = intensidade
	}
	
}

global.destino = 0

function destino() {
	room_goto(global.destino)
}