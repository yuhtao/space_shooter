//alterando a posição de X e Y do viewport com base no valor de treme

if treme > 0.1
{

	var _x = random_range(-treme, treme)
	var _y = random_range(-treme, treme)
	
	//alterando a posição x do viewport
	view_set_xport(view_current, _x)	
	
	//alterando a posição y do viewport
	view_set_yport(view_current, _y)	
	
}
//cheguei perto de 0, zero a variavel e reseto a view
else
{
	treme = 0
	view_set_xport(view_current,0)
	view_set_yport(view_current,0)

}
treme = lerp(treme, 0, 0.1)