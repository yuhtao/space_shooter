//função para criar minhas particulas

function cria_particulas(_x = 0, _y = 0)
{
    //verificando se eu não existo, se não existo vou me criar
    if !instance_exists(obj_part_manager) instance_create_depth(0, 0, 0, obj_part_manager)
        
    
    with (obj_part_manager) {
    	//definindo quantas irei criar
        var _qtd = irandom_range(10, 50)
        
        repeat (_qtd) {
            //criando as particulas
        	var _part = instance_create_layer(_x, _y , "particulas", obj_part_tiro)
        }
    }
}
