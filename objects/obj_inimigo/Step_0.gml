if global.hitstop == true exit
//diminuir o tempo do atirar o tempo todo pra poder da um cd entre os disparos
pode_atirar--
//se o tempo do pode atirar for menor ou igual a zero
//chamo o metodo dele para atirar
if !criado_por_sequencia{
    disparo_inimigo()
}



//se não estou em sequencia e fui criado em sequencia me destruo
//traduzindo, fui criado por uma sequencia e ela acabou então me destruo
if !in_sequence and criado_por_sequencia
{
	instance_destroy()
}

	