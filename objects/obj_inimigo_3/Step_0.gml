if global.hitstop == true exit
maquina_de_estados()
if estado == "carregando" and disparos == 0 {
	audio_stop_all()
	audio_play_sound(snd_inimigo3, 0, 1)
}

y+= velv
x+= velh