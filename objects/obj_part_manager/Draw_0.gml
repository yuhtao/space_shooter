//gerenciando as particulas 

if instance_exists(obj_part_tiro)
{
    //ativo o blendmode antes
    gpu_set_blendmode(bm_add)
    
    with (obj_part_tiro) 
{
        //me desenhando por cima para fazer efeitos
        draw_sprite_ext(sprite_index, image_index,x, y, image_xscale * 1.2, image_yscale * 1.2,image_angle,c_purple, 0.5 )
}
    //reseto depois dele fazer todas
    gpu_set_blendmode(bm_normal)
}