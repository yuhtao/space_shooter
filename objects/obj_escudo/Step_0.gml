if global.hitstop == true exit

//se o index da imagem for menor ou igual a 0 eu destruo o escudin
if image_index <= 0.5 and image_speed < 0 
{
	
	instance_destroy()
	
}

timer_escudo--

if timer_escudo <= 0 
{
    image_speed = -1
    
}