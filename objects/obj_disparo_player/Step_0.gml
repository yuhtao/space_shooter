if global.hitstop == true exit

//dando aceleração para o disparo
//velv vai ser o lerp do valor inicial de velv (0), valor que ele vai chegar é - vel (-10)
//com incremento de 0.1 (10%)
velv = lerp(velv, -vel,0.1)

//após o lerp, irei somar o valor lerpado de velv para y (somar numero negativo da negativo)
y += velv

//show_debug_message(velv)

//criando o meu rastro
var _rastro = instance_create_depth(x, y, depth, obj_rastro_tiro)