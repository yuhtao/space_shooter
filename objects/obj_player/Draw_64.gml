//pegando a height da minha gui
var _altura = display_get_gui_height()

//desenhando na tela da gui a vida para debug
//draw_text(15, _altura - 20, "VIDA " + string(hp))

//usando o método que criei para desenhar o icone 
//hp
desenha_icone(spr_hp, 25, 30, 25, hp)
//escudo
desenha_icone(spr_escudo_icone, 24, 60, 25, escudo)


