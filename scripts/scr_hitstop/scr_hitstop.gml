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

function pega_backgrounds()
{
    //pegando todas as layers da room
    var _layers = layer_get_all()
    //armazenando o tamanho do array em uma variavel
    var _numlayers = array_length(_layers)
    //nota, arrays vão do indice 0 até o ultimo, nesse caso vai de 0 até 11 e seu tamanho é 12
    
    //array com as layers com minhas backgrounds
    var _bgs =[]
    
    for (var i =0; i < _numlayers; i++){
        //mostrando o nome da minha camada
        //var _nome = layer_get_name(_layers[1])
        //show_message(_nome)
        
        //guardando o layer atual
        var _atual = _layers[i]
        //guardando o id das layers para saber se é background ou n, se for vai da -1
        var _teste = layer_background_get_id(_atual)
        //se teste der -1 então não é camada de background
        if _teste != -1{
            //pegando nome da camada
            var _nome = layer_get_name(_atual)
            array_push(_bgs,_nome)
           
        }
    }
    //o return encerra a função, nada que vem depois dele vai rodar 
    //e ele tambem devolve um valor 
    //devolvendo a lista de backgrounds
    return _bgs
}

function para_backgrounds(_lista_com_backgrounds)
{
    //pegue o tamanho do array
    
    //use um laço for para rodar pelo array 
    
    //trave a velocidade de todas as layers
}





