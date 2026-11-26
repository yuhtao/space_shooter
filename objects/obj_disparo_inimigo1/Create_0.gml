velh = 0
velv = 0
vel = 4

me_destruir = function(_cor, _angulo){

	//me destruir 
	instance_destroy()

	//ao me destruir crio uma instancia da particula
	var _disparo_inimigo = instance_create_layer(x, y + 10, "disparos", obj_particula_tiro)

	//personalizando a particula 
	_disparo_inimigo.image_blend = _cor
	_disparo_inimigo.image_angle = _angulo
}