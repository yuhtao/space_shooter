//diminuir o tempo do atirar o tempo todo pra poder da um cd entre os disparos
pode_atirar--
//se o tempo do pode atirar for menor ou igual a zero
if pode_atirar <= 0
{
	//chamo o metodo dele para atirar
	disparo_inimigo()
	
	//aplico o tempo de recarga do tiro assim o mob irá esperar esse tempo zerar 
	//para poder atirar de novo
	pode_atirar = cd_tiro_inimigo
}

//se não estou em sequencia e fui criado em sequencia me destruo
//traduzindo, fui criado por uma sequencia e ela acabou então me destruo
if !in_sequence and criado_por_sequencia
{
	instance_destroy()
}

	