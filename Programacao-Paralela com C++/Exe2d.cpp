/*Exercício 2 — Paralelizando um for simples
Compare os resultados e explique por que a diretiva reduction é necessária.*/

/*Na versão sequencial, apenas uma parte do programa (uma thread) percorre o vetor e soma todos os valores. Já na versão paralela, esse trabalho é dividido 
entre várias threads, o que pode deixar o processo bem mais rápido.


Mas tem um detalhe importante: se todas as threads tentarem atualizar a mesma variável ao mesmo tempo, os resultados podem sair errados.
Por isso usamos a diretiva reduction, que cria uma cópia dessa variável para cada thread. Assim, cada uma faz sua própria soma 
separadamente e, no final, o programa junta tudo em um único resultado correto — igual ao da versão sequencial, só que aproveitando melhor
o poder do processador.*/