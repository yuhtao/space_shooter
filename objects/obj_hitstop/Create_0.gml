//tempo para cancelar o hitstop
timer_hitstop = 0

lista_com_backgrounds = pega_backgrounds()

bgs_hspeed = []
bgs_vspeed = []

sair_histop = function()
{
    //se não tiver acontecendo hitstop eu mando a speed das imagens ser 1 e num faço mais nada
    if !global.hitstop return/*{
        with (all) {
    	image_speed = 1
    }*/
        
    
    
    //ta tendo hitstop então vai rodar o timer
    else
    timer_hitstop--
    //e tambem vai parar a animação de todo mundo
    //with mexe no codigo de quem eu especificar dentro dos parenteses
    with (all) 
    {
    	image_speed = 0
        
    }
    
    if timer_hitstop <= 0
    {
        global.hitstop = false
        //destravar as bgs
        destrava_bgs(lista_com_backgrounds, bgs_hspeed, bgs_vspeed)
        with (all) {
        	image_speed = 1
        }
        //mensagem para o eu do futuro!!!!!
        //na aula o none colocou o with all image speed = 1 aqui
        //então ali em cima tu apaga tudo e deixa só o return(inlusive as chaves, apaga elas)
        //mensagem 2
        //num adianta tem q ser assim mesmo, do outro jeito tava bugando o escudo
    }
}
