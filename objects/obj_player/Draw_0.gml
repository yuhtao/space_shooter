if mostrar{
    draw_sprite_ext(sprite_index,image_index, x, y, escala_x, escala_y, image_angle, image_blend, image_alpha)
}
//definindo fonte
draw_set_font(fnt_texto)

if global.debug{
	//escrevendo atras da nave os debugs
	draw_text(x - 32, y +25, "Nível: " + string(lv_disparo))
	draw_text(x - 32, y +55, "Usos: " + string(escudo))
}


draw_set_font(-1)
