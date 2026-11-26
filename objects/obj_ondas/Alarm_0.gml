//onda = choose(0,1,2)

//criando a wave inicial
layer_sequence_create("seq_inimigos", 0, 0, waves[onda])

//reiniciando o alarme da sequencia

if onda < array_length(waves) -1
{
	onda++
	alarm[0] = 420
}