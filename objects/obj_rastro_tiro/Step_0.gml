if global.hitstop exit
    
//diminuindo o meu alpha a cada segundo    
image_alpha -= 0.09

//me diminuindo de tamanho a cada segundo
image_xscale -= 0.1
image_yscale -= 0.1

//limitando a escala pra n ficar negativa
image_xscale = clamp(image_xscale, 0 , 1)

//me destruindo se meu alpha for menor ou igual a zero
if image_alpha <= 0 instance_destroy()