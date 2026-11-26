//se o hitstop for ativo então saio desses eventos (não vai funcionar nada)
if global.hitstop == true exit

mover_jogador()

//debug do nivel do disparo
//if keyboard_check_pressed(vk_numpad1){
	//lv_disparo = 1
//}
//if keyboard_check_pressed(vk_numpad2){
	//lv_disparo = 2
//}
//if keyboard_check_pressed(vk_numpad3){
	//lv_disparo = 3
//}
//
//if keyboard_check_pressed(vk_numpad4){
	//room_restart()
//}

if keyboard_check_pressed(vk_tab)
{
	global.debug = !global.debug
}

//para debug de vida
if keyboard_check_pressed(vk_f1)
{
	perdeu_vida()
}

//se existir uma instancia "meu escudo" 
if instance_exists(meu_escudo)
{
	//x de meu escudo é igual ao meu x
	meu_escudo.x = x
	//y de meu escudo é igual ao meu y
	meu_escudo.y = y
	
	
}
//se não, então meu escudo é noone (num tem, não existe, não há)
else
{
	meu_escudo = noone	
}

//minha escala vai sempre retornar a 1 assim fazendo um efeito de expandir e contrair
escala_x = lerp(escala_x, 1, 0.5)
escala_y = lerp(escala_y, 1, 0.5)