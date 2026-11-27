//função para criar minhas particulas

function cria_particulas(_vida_min = 30, _vida_max = 60, _x = 0, _y = 0, _velh = 0, _velv = 0, _cor = c_white)
{
    //verificando se eu não existo, se não existo vou me criar
    if !instance_exists(obj_part_manager) instance_create_depth(0, 0, 0, obj_part_manager)
        
    
    with (obj_part_manager) {
    	//definindo quantas irei criar
        var _qtd = irandom_range(10, 50)
        //variavel para garantir que sempre terá valor em velh e velv 
        //deixando em valor absoluto (sem sinal então sempre positivo)
        var _vel = abs(_velh) + abs(_velv)
        //pegando a direção
        var _dir = point_direction(0, 0, _velh, _velv)
        
        repeat (_qtd) {
            //definindo a direção da particula

            
            //criando as particulas
        	var _part = instance_create_layer(_x, _y , "particulas", obj_part_tiro)
            //variando o tamanho
            var _tam = random_range(0.2, 0.5)
            
            //variando a direção das particulas (tem q ser dentro do repeat)
            var _parti_dir = _dir + random_range(-30, 30)
            var _vida = random_range(_vida_min, _vida_max)
             
            //calculando o valor correto de velv e velh
            _part.velh_start = lengthdir_x(_vel,_parti_dir)
            _part.velv_start = lengthdir_y(_vel, _parti_dir)
            _part.image_xscale = _tam
            _part.image_yscale = _tam
            _part.image_angle = _parti_dir
            _part.vida_max = _vida
            _part.vida_atual = _vida
            _part.cor_original = _cor
            _part.sprite_index = choose(spr_triangulo, spr_linha, spr_seila)
        }
    }
}
