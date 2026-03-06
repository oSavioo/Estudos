/*Exercício 5 — Escalonamento
Use novamente o cálculo de a[i] = x[i]^2 + y[i]^2 + z[i]^2, mas:
Explique em quais situações static e dynamic são mais adequados.
*/

/*Quando usamos schedule(static), estamos dizendo pro computador: “divide o trabalho igualmente entre as threads e deixa cada uma cuidar da sua parte do
começo ao fim”. Isso funciona super bem quando todas as tarefas demoram mais ou menos o mesmo tempo, porque ninguém vai ficar esperando ninguém. 
Agora, quando o tempo de cada tarefa varia muito, tipo algumas são rápidas e outras são demoradas  o schedule(dynamic) entra em cena.
 Ele funciona tipo uma fila: conforme uma thread termina o que está fazendo, ela pega mais trabalho pra continuar ajudando. 
 Isso ajuda a não deixar nenhuma thread parada, mas pode ter um custo um pouco maior por causa da coordenação extra. 
 Então, static é melhor quando tudo é previsível, e dynamic é melhor quando o trabalho é meio bagunçado ou desigual.*/