function ativa_flash(_cor = c_white)
{
    //criando o objeto que irá piscar na tela, deph 0 quer dizer que vai criar em cima de
    //todo mundo
    var _flash = instance_create_depth(0, 0, 0, obj_damage_flash)
    
    
    //achando a proporção do tamanho da room em relação ao tamanho da sprite do flash
    var _yscale = room_height / _flash.sprite_height
    var _xscale = room_width / _flash.sprite_width
    
    //Foi divido a altura (height) da room pela altura da sprite, achei uma proporção para 
    //multiplicar o yscale da sprite
    //E assim foi feito o mesmo com a width, width da room divido pela width da sprite
    //e assim achamos a proporção da sprite pelo tamanho da room para jogar na escala 
    //da sprite
    
    _flash.image_xscale = _xscale + 1
    _flash.image_yscale = _yscale + 1
    _flash.image_blend = _cor
}