global.hitstop = false

//função para ativar o hitstop

function ativar_histop(_tempo = 30)
{
    //checando se existe no momento um hitstop no jogo
    var _existo = instance_exists(obj_hitstop)
    
    //se não exito vai existir (vou criar)
    if !_existo instance_create_depth(0, 0, 0, obj_hitstop )
    
    global.hitstop = true
    obj_hitstop.timer_hitstop = _tempo
}


//função para detectar os backgrounds da room atual

function checa_background()
{
    
}