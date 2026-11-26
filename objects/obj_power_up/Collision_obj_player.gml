//colidi com player irei me destruir
instance_destroy()
//além de me destroir irei chamar  método do player que é upar tiro
//other é um evento que fala QUEM COLIDIU COMIGO faz isso, no caso como é o player
//então o other é o player e esta acessando o método de upar o nivel do tiro
other.upa_tiro()

//criando particula de "efeito" ao player tocar em mim
var _efeito =instance_create_layer(x, y, layer, obj_particula_tiro)

//mudando a cor da particula para amarelo
_efeito.image_blend = c_yellow