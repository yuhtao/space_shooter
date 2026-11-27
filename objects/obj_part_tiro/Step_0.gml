if global.hitstop exit
    

//diminuindo minha vida 
vida_atual--

var _val = vida_atual/vida_max

//fazer a particula ficar transparente de acordo com o tempo restante de vida
image_alpha = _val

//diminuindo a velocidade
velh = _val * velh_start
velv = _val * velv_start

var _nova_cor = merge_colour(c_white, cor_original,_val)

image_blend = _nova_cor

if vida_atual <=0 instance_destroy() 


x += velh
y += velv