//me desenhando
draw_self()

//mudando a forma que o computador processa as cores para melhorar os efeitos abaixo
gpu_set_blendmode(bm_add)

//me desenhando por cima para fazer efeitos
draw_sprite_ext(sprite_index, image_index,x, y, image_xscale * 1.5, image_yscale * 1.5,image_angle,c_purple, 0.5 )


//resetando
gpu_set_blendmode(bm_normal)