//colidir com player ele perde vida e eu morro
other.perdeu_vida()
//chamo metodo para se matar e criar a explosão

destruido(c_white, 45, "particulas",obj_boom_inimigo)
if destruido{
	dropar()	
}

////se escudo do player tiver ativo só mim mato
//mas acho que não preciso disso já que criei a colisão com o proprio escudo
//if other.meu_escudo
//{
//	destruido(c_gray, 45, "particulas",obj_boom_inimigo)
//}